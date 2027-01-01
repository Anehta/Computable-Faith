"""Compile hand-labelled, local propositional readings into Lean proof obligations.
Only a grammar parser is used. No eval, file downloads, or generated postulates.
"""
from __future__ import annotations

from collections import Counter
from itertools import product
import json
from pathlib import Path
import re
import string
from corpus import ROOT, DATA, ensure, read_corpus, cite

DIR = DATA / "论证"
LEAN = ROOT / "Logos" / "Readings"
LETTERS = string.ascii_lowercase
KINDS = {"经","释","例","信","规","史"}
GLYPH = {"!":"¬","&":"∧","+":"∨",">":"→"}
LEAN_OP = {"!":"neg","&":"both","+":"either",">":"arrow"}


def parse(s, n):
    """Precedence: !, &, + (inclusive or), > (material implication). All binary ops associate right."""
    s = s.replace(" ","")
    ensure(s and all(t in LETTERS[:n]+"!&+>()" for t in s), f"Formula alphabet in {s}")
    def read(t):
        ensure(t, f"Missing operand in {s}")
        if len(t)==1 and t in LETTERS[:n]:
            return LETTERS.index(t)
        depth = 0
        positions = []
        for i, ch in enumerate(t):
            if ch=="(": depth+=1
            if ch==")": depth-=1
            ensure(depth>=0, f"Unbalanced {s}")
            if depth==0 and ch in ">&+": positions.append((ch,i))
        ensure(depth==0, f"Unbalanced {s}")
        for op in (">","+","&"):
            for ch,i in positions:
                if ch==op:
                    return (op,read(t[:i]),read(t[i+1:]))
        if t.startswith("!"):
            return ("!",read(t[1:]))
        ensure(t.startswith("(") and t.endswith(")"), f"Malformed {s}")
        return read(t[1:-1])
    return read(s)


def val(e, v):
    if isinstance(e,int): return v[e]
    x = val(e[1],v)
    if e[0]=="!": return not x
    y = val(e[2],v)
    return (x and y) if e[0]=="&" else ((x or y) if e[0]=="+" else (not x or y))


def display(e):
    if isinstance(e,int): return LETTERS[e].upper()
    if e[0]=="!": return "¬"+display(e[1])
    return "("+display(e[1])+" "+GLYPH[e[0]]+" "+display(e[2])+")"


def lean(e):
    if isinstance(e,int): return f"(.atom {e})"
    return "(."+LEAN_OP[e[0]]+" "+" ".join(lean(a) for a in e[1:])+")"


def refs(s, corpus):
    if s=="-": return []
    r=s.split(";")
    for ref in r: cite(corpus,ref)
    return r


def parse_case(blob, group, corpus):
    lines = [s.strip() for s in blob.split("\n") if s.strip()]
    ident, title, status, goal, words, compare, scope = lines[0][1:].split("|")
    ensure(re.fullmatch(r"[A-Z][A-Za-z0-9]+",ident),ident)
    ensure(status in ("P","O"),ident)
    labels=lines[1][1:].split("|")
    ensure(lines[1].startswith("=") and 1<len(labels)<=7 and all(labels),ident)
    premises=[]
    for s in lines[2:]:
        kind, sources, formula, note = s.split("|")
        refs_ = refs(sources,corpus)
        ensure(kind in KINDS and note and (kind!="经" or refs_),s)
        premises.append(dict(kind=kind,refs=refs_,expr=parse(formula,len(labels)),note=note))
    ensure(len(premises)>=1 and (status=="O" or len(premises)>=2),ident)
    ensure(any(p["refs"] for p in premises),ident)
    compare=refs(compare,corpus)
    inputs={key for p in premises for ref in p["refs"] for key,_ in cite(corpus,ref)}
    output={key for ref in compare for key,_ in cite(corpus,ref)}
    ensure(not inputs & output, f"Overlapping comparison text at {ident} {inputs & output}")
    obj = dict(id=ident, group=group, title=title, status=status, goal=parse(goal,len(labels)),
               result=words, compare=compare, scope=scope, labels=labels, premises=premises)
    exprs=[p["expr"] for p in premises]
    check=display(obj["goal"])+" ".join(display(e) for e in exprs)
    ensure(set(re.findall('[A-Z]',check))==set(LETTERS[:len(labels)].upper()),f"{ident} Unused atoms")
    ensure(len(set(exprs))==len(exprs) and obj["goal"] not in exprs,f"{ident} trivial statement")
    return obj


def bits(v):
    return "["+", ".join("true" if b else "false" for b in v)+"]"


def solve(o):
    n=len(o["labels"])
    models=[]; incompatible=[]
    drops=[None]*len(o["premises"])
    for v in product([False,True],repeat=n):
        bad=[i for i,p in enumerate(o["premises"]) if not val(p["expr"],v)]
        yes=val(o["goal"],v)
        if not bad:
            (models if yes else incompatible).append(v)
        elif len(bad)==1 and not yes and drops[bad[0]] is None:
            drops[bad[0]]=v
    ensure(models, f"{o['id']} no joint positive witness")
    proved=o["status"]=="P"
    ensure(bool(incompatible)!=proved, f"{o['id']} status error. Counterexample {incompatible[:1]}")
    if proved: ensure(all(drops),f"{o['id']} redundant premise {drops}")
    # Prefer a witness where the condition of a conditional result actually holds.
    models.sort(key=lambda v:(val(o["goal"][1],v) if not isinstance(o["goal"],int)
                             and o["goal"][0]==">" else True, sum(v)),reverse=True)
    o["witness"]=models[0]
    o["drops"]=drops if proved else []
    o["counter"]=incompatible[0] if incompatible else None
    o["satisfying"]=len(models)+len(incompatible)
    o["supports"]=len(models)
    for p in o["premises"]:
        p["formula"]=display(p["expr"])
    o["formula"]=display(o["goal"])


def emit(o):
    k=o["id"]
    body=[f"/- {k} · {o['title']}", f"   {o['result']}"]
    for i,s in enumerate(o["labels"]): body.append("   "+LETTERS[i].upper()+" = "+s)
    for p in o["premises"]: body.append("   "+p["kind"]+" "+", ".join(p["refs"])+"  "+p["formula"]+"  "+p["note"])
    body += ["   "+o["scope"],"-/",f"def {k} : Argument := ⟨["]
    body.append(",\n".join("  "+lean(p["expr"]) for p in o["premises"]))
    body.append(f"], {lean(o['goal'])}⟩")
    if o["status"]=="P":
        body.append(f"theorem {k}_audit : Audited {k} :=")
        body.append(f"  certify {k} {bits(o['witness'])} [")
        body.append(",\n".join("    "+bits(v) for v in o["drops"])+"] (by decide)")
    else:
        body.append(f"theorem {k}_open : Open {k} :=")
        body.append(f"  certify_open {k} {bits(o['witness'])} {bits(o['counter'])} (by decide)")
    return "\n".join(body)+"\n"


def compile_cases(corpus):
    cases=[]
    src={}
    for path in sorted(DIR.glob("*.txt")):
        group, *blocks = re.split(r"(?m)(?=^@)",path.read_text(encoding="utf-8-sig"))
        group=group.strip()
        ensure(group and blocks,path)
        name=path.stem.split("_",1)[-1]
        ensure(re.fullmatch("[A-Za-z]+",name),name)
        content=["import Logos.Logic\n", "/- Generated from data/论证/"+path.name+" by tools/arguments.py. -/",
                 "namespace Logos.Readings","open Logic\n"]
        for block in blocks:
            o=parse_case(block,group,corpus)
            solve(o)
            o["module"]=name
            o["source"]="data/论证/"+path.name
            cases.append(o)
            content.append(emit(o))
        src[name]="\n".join(content)+"\nend Logos.Readings\n"
    ensure(len({o["id"] for o in cases})==len(cases),"Duplicate case")
    ensure(cases,"No arguments")
    return cases,src


def write(cases,src):
    LEAN.mkdir(exist_ok=True)
    for n,s in src.items():
        (LEAN/(n+".lean")).write_text(s,encoding="utf-8")
    (LEAN.parent/"Readings.lean").write_text("".join("import Logos.Readings."+n+"\n" for n in src),encoding="utf-8")
    (DATA/"经文命题.json").write_text(json.dumps(cases,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")


if __name__=="__main__":
    corpus=read_corpus()
    cases,src=compile_cases(corpus)
    write(cases,src)
    print("Cases",Counter(o["status"] for o in cases),"modules",len(src),"premises",sum(len(o["premises"]) for o in cases))
    seen={ref.split()[0] for o in cases for p in o["premises"] for ref in p["refs"]}
    print("Books not used as premises", sorted(set(corpus["books"])-seen))
