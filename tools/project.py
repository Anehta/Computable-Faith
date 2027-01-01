"""Common inputs and generated outputs for the local proof library. Python 3.10+."""
from __future__ import annotations
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

import arguments
import articles
import arithmetic
import corpus
import edition
import joint
import morning
import focus
import directory
import supports
import layers
from corpus import ROOT, DATA, ensure


def digest(p: Path):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def json_text(obj):
    return json.dumps(obj, ensure_ascii=False, indent=2)+"\n"


def write_json(p, obj):
    p.write_text(json_text(obj), encoding="utf-8", newline="\n")


def read_json(p):
    return json.loads(p.read_text(encoding="utf-8-sig"))


class Inputs:
    def __init__(self):
        self.text=corpus.read_corpus()
        self.cases,self.sources=arguments.compile_cases(self.text)
        self.joint=joint.design(self.cases)
        amounts=arithmetic.Audit(self.text).design()
        self.numbers={"tokens":amounts.tokens,"checks":amounts.checks}
        self.number_text=amounts.lean()
        self.morning=morning.design(self.text)
        self.articles=articles.design(self.text,self.cases)
        self.focus=focus.design(self.text,self.cases)
        self.support=supports.profile(self.cases,self.joint)

    def files(self):
        """Every generated proof source is reproducible before asking Lean to check it."""
        for name,src in self.sources.items():
            yield arguments.LEAN/(name+".lean"), src
        yield ROOT/"Logos/Readings.lean","".join("import Logos.Readings."+n+"\n" for n in self.sources)
        yield ROOT/"Logos/Assignment.lean",joint.emit(self.cases,self.joint)
        yield ROOT/"Logos/Numbers.lean",self.number_text
        yield DATA/"经文命题.json",json_text(self.cases)
        yield DATA/"联合模型.json",json_text(self.joint)
        yield DATA/"数字核对.json",json_text(self.numbers)
        for name,content in corpus.outputs(self.text).items():
            yield DATA/name,content
        yield DATA/"最小前提.json",json_text(self.support)
        yield ROOT/"Logos/Basis.lean",supports.render(self.cases,self.joint,self.support)
        yield ROOT/"Logos/Layers.lean",layers.render(self.cases)
        yield ROOT/"Logos/Directory.lean",directory.render(self.cases,self.joint)
        yield ROOT/"Logos/Passages.lean",morning.render(self.morning)
        yield ROOT/"Logos/Citations.lean",articles.render(self.articles)
        yield ROOT/"Logos/Focus.lean",focus.render(self.focus)
        yield DATA/"精读索引.json",json_text(self.focus)
        yield edition.TARGET, edition.render()

    def counts(self):
        c=self.cases
        records=lambda rs:{k for r in rs for k,_ in corpus.cite(self.text,r)}
        parts=[p for o in c for p in o["premises"]]
        pins=records(r for p in parts for r in p["refs"])
        side=records(r for o in c for r in o["compare"])
        samples={t["ref"] for t in self.numbers["tokens"].values()}
        doctrine=[m['ref'] for r in self.articles for m in r["marks"]]
        focused=[a["ref"] for r in self.focus for a in r["marks"]]
        books={r.split()[0] for r in pins}
        chapters={r.split(":")[0] for r in pins}
        gospels={b:len([k for k in chapters if k.startswith(b+" ")]) for b in ("MAT","MRK","LUK","JHN")}
        proved=[o for o in c if o["status"]=="P"]
        testing=[o for o in proved if isinstance(o["goal"],tuple) and o["goal"][0]==">"]
        ensure(all(arguments.val(o["goal"][1],o["witness"]) for o in testing),"Unrealized condition")
        ensure(self.joint["size"]==len(self.joint["full"])==len(self.joint["removed"]),"Incomplete model")
        ensure(books==set(self.text["books"]),"A book is no longer cited")
        ensure(list(gospels.values())==[28,16,24,21],"Gospel chapter coverage changed")
        ensure(all(len(o["drops"])==len(o["premises"]) for o in proved),"Missing drop witness")
        return dict(text=self.text["audit"], sources=corpus.ARCHIVES, groups=len(self.sources),
             cases=len(c), proved=len(proved), open=len(c)-len(proved), active=len(testing),
             premises=len(parts), by_kind=dict(Counter(p["kind"] for p in parts)),
             drop_tests=sum(len(o["drops"]) for o in proved),
             premise_records=len(pins), comparison_records=len(side), numeric_records=len(samples),
             used_before_schedule=len(pins|side|samples), morning_anchors=len(self.morning),
             focus_anchors=len(focused),focus_rows=len(set(focused)),
             doctrine_refs=len(doctrine),doctrine_distinct=len(set(doctrine)),
             used_any=len(pins|side|samples|{x['ref'] for x in self.morning}|set(focused)|set(doctrine)), premise_books=len(books), premise_chapters=len(chapters),
             gospels=gospels, model_slots=self.joint["size"], aliases=len(self.joint["shares"]),
             support=supports.summary(c,self.support),
             local_atoms=sum(len(o["labels"]) for o in c), independent_answers=len(self.joint["questions"])-2,
             tokens=len(self.numbers["tokens"]), comparisons=len(self.numbers["checks"]),
             by_result=dict(Counter(o["kind"] for o in self.numbers["checks"])))

    def sync(self, generate=False):
        n=0
        for p,expected in self.files():
            if generate:
                p.parent.mkdir(parents=True,exist_ok=True)
                p.write_text(expected,encoding="utf8",newline="\n")
            ensure(p.read_text(encoding="utf-8")==expected,"Regenerate or inspect "+p.relative_to(ROOT).as_posix())
            n+=1
        ensure({p.stem for p in arguments.LEAN.glob("*.lean")}==set(self.sources),"Unexpected readings file")
        return n


def sources():
    return [ROOT/"Logos.lean", *sorted((ROOT/"Logos").rglob("*.lean"))]


# A convenience check only. The semantic check is in checks/Replay.lean.
STRIP = re.compile(r'/-.*?-/|--[^\n]*|"(?:[^"\\]|\\.)*"',re.S)
FORBIDDEN = re.compile(r"(?<![a-zA-Z0-9_])(?:axiom|axioms|sorry|sorryAx|admit|unsafe|partial|native_decide|extern|implemented_by|run_tac|run_cmd|opaque)(?![a-zA-Z0-9_])")
DECL = re.compile(r"^(theorem|def|inductive|structure|abbrev|noncomputable def)\s+([\w']+)")
NS = re.compile(r"^(namespace|section|end)\s+([\w.]+)")
BOUNDARY = re.compile(r"^(?:[^\s/]|/-|--)")
def library():
    idx=[]
    imports={}
    for path in sources():
        name=path.relative_to(ROOT).as_posix()
        module=name[:-5].replace("/",".")
        src=path.read_text(encoding="utf-8-sig")
        stripped=STRIP.sub(lambda m:'\n'*m[0].count("\n"),src)
        found=FORBIDDEN.search(stripped)
        ensure(found is None,f"{name} contains disallowed token {found[0] if found else ''}")
        imports[module]=re.findall(r"^import\s+([\w.]+)",stripped,re.M)
        ensure(imports[module], "Missing import at "+module)
        stk=[]
        lines=src.splitlines()
        for no,line in enumerate(stripped.splitlines(),1):
            ns=NS.match(line)
            if ns:
                kind,which=ns.groups()
                if kind!="end":
                    stk.append((kind,which))
                else:
                    ensure(stk and stk[-1][1]==which,f"Unbalanced namespace {name}:{no}")
                    stk.pop()
            m=DECL.match(line)
            if not m or m[1]!="theorem": continue
            tname=".".join([x for k,x in stk if k=="namespace"]+[m[2]])
            last=no
            while last<len(lines) and not BOUNDARY.match(lines[last]): last+=1
            code="\n".join(lines[no-1:last]).rstrip()
            ensure(":=" in code,"Theorem index did not find proof "+tname)
            family=("argument" if name.startswith("Logos/Readings/") else
                    "number" if name=="Logos/Numbers.lean" else "general")
            idx.append(dict(name=tname,module=module,path=name,line=no,kind=family,code=code))
        ensure(not stk,"Unclosed namespace in "+name)
        ensure(len(re.findall('^theorem ',stripped,re.M))==sum(x["path"]==name for x in idx),"Missing theorem in "+name)
    ensure(len(idx)==len({x["name"] for x in idx}),"Duplicate named theorem")
    seen=set()
    def walk(m):
        if m=="Std" or m in seen: return
        ensure(m in imports,"Unexpected proof import "+m)
        seen.add(m)
        for other in imports[m]:walk(other)
    walk("Logos")
    ensure(set(imports)==seen,"Unreachable module "+str(set(imports)-seen))
    known={t["name"][6:] for t in idx}
    for line in articles.CARDS.read_text(encoding="utf8").splitlines():
        if line.strip():
            no,*_,proofs=line.split("|")
            missing={"Articles.article"+no,*proofs.split()}-known
            ensure(not missing,("Study topic "+no,missing))
    for line in articles.CANON.read_text(encoding="utf8").splitlines():
        if line.strip():
            ensure(set(line.split("|")[4].split())<=known,"Missing study link: "+line)
    return idx,imports


def audit_file(idx,generate=False):
    target=ROOT/"checks/Axioms.lean"
    expected="import Logos\n\n/- Named theorems only. Kernel replay also visits generated constants. -/\n"
    expected+="".join("#print axioms "+t["name"]+"\n" for t in idx)
    if generate: target.write_text(expected,encoding="utf8",newline="\n")
    ensure(target.read_text(encoding="utf-8")==expected,"Named theorem audit is stale")
    return target


def regenerate():
    ins=Inputs()
    n=ins.sync(generate=True)
    idx,imports=library()
    audit_file(idx,generate=True)
    print(json_text(ins.counts()))
    print(n+1,"synchronized files",len(idx),"named theorems",len(imports),"modules")


if __name__=="__main__":
    import sys
    if sys.argv[1:]==["--regenerate"]:
        regenerate()
    else:
        print("Use --regenerate to replace the generated files after reviewing your inputs.")
