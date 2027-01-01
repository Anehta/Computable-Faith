"""Fresh Lean 4 verification of volume IV, including its actual dependencies.
Only Python 3.10+ and the local Lean/Lake toolchain. No network."""
from __future__ import annotations
from collections import Counter
from datetime import datetime
from hashlib import sha256
from pathlib import Path
import argparse
import json
import os
import platform
import re
import shutil
import subprocess
import tempfile
import time

import finite

ROOT = Path(__file__).resolve().parents[1]
PARENT = ROOT.parent
VER = ROOT/"verification"
MARKERS = ["lake-manifest.json", "lean-toolchain", "lakefile.toml"]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
CONTROL = [
    ("同一个编号和自身不同","(0 : Nat) ≠ 0"),
    ("把信经检验总数写成十八项","Canon.Free.items.length = 18"),
    ("直接接受二十三项就有现成路线","Canon.Menu.Paths.direct Canon.Menu.outside = 23"),
    ("把四个回指条件少算一项","Canon.Reference.four.length = 3"),
    ("两次回指自动是同一次","@Eq Bool (Canon.Reference.loss .same).former15 (Canon.Reference.loss .same).former30"),
    ("把七项路线误记为六项","Canon.Crown.seven.length = 6"),
    ("把两处自述当成一段","Canon.SelfReport.five.length = 4"),
    ("将全部五项使命规则记成四项","Canon.Court.further.length = 4"),
    ("把完整个人路线看成六项","Canon.Court.seven.length = 6"),
    ("对原第20项已包含终审的场景仍要求再加五条才够双称号","Canon.Links.least false = 5"),
    ("误把主权与称号的代价抵消","Canon.Links.least true = Canon.Links.least false"),
    ("少算了一种组合","(Canon.Links.rows true).length = 11"),
    ("错把分案审理看成只有一个可用的权柄方案","(Canon.Links.rows false).length = 1"),
    ("把删去严格先后的反例误读成仍然先于","(Canon.Detail.missing .cross .cross) = true"),
    ("误称七项能任意组合","Canon.Detail.masks.length = 128"),
    ("把六项细节说成五项","Canon.Detail.needed.length = 5"),
    ("把所有文字的推广也算进补强要求","Canon.Detail.Key.words ∈ Canon.Detail.needed"),
    ("少算两项可靠性条件","Canon.SelfReport.links.length = 1"),
    ("把双称号的不可删方案数写成五","Canon.SelfReport.options.length = 5"),
    ("把完整菜单的方案数误报为八十三","Canon.Menu.Paths.catalog.length = 83"),
    ("以为保护复活的代价仍为二十九","Canon.Menu.Paths.price true 31 = 29"),
    ("以为有七种而非八种扩展答卷","Logos.Refinement.options.length = 7"),
    ("漏掉修订移除的一处重复","Logos.Repair.removed.length = 5"),
    ("把导读最后五组算进三十一项","Canon.Scripture.practicalNames.length = 31"),
    ("把两栏首个最低成本看成四项","Canon.Exchange.cost false 24 false false = 4"),
    ("在两项已共指时仍要求五百二十九个经文位置","Canon.Exchange.textPrice false false = 529"),
    ("把受死日当作第三日之前整三天","7+2=10"),
    ("把受保护方案的双来源费用减去一条","Canon.Exchange.cost true 31 true false = 31"),
    ("把共享与固有合算成一条","Canon.Sovereignty.charge Canon.Sovereignty.double = 1"),
    ("漏掉可由同体共享推出的第22项","Canon.Sovereignty.saved Canon.Sovereignty.common = 0"),
    ("误报称号和主权只有二十七种搭配","Canon.Sovereignty.cells.length = 27"),
    ("遗漏八十项中的一项","Canon.Sovereignty.allKeys.length = 79"),
    ("认人只剩三条独立备选入口","Canon.Sovereignty.ways.length = 3"),
    ("认为补三项足以抵御一次撤回","Canon.Sovereignty.lossCost 1 = 3"),
    ("低估第四条认人路线的代价","Canon.Sovereignty.lossCost 3 = 12"),
    ("误把两条分类条件也算成只保证三者有别的条件","Canon.Persons.positive.length = 5"),
    ("少算按关系拆开的一个候选","Canon.Persons.all85.length = 84"),
    ("漏算从 22 取回区别的四组搭配","Canon.Persons.variants.length = 56"),
    ("误以为 08、22 都不直收且不用固有主权只需七项搭配","Canon.Persons.zeroRate true = 7"),
    ("混用共享与固有主权的单项代价","Canon.Persons.oneRate true true = 9"),
    ("漏算一组最小障碍","Canon.Cuts.rows.length = 215"),
    ("把互不重叠的32组少算一组","Canon.Cuts.small.length = 31"),
    ("把共同的44项误计为45项","Canon.Cuts.fortyFour.length = 45"),
    ("断言除11项外还有别的候选可一概删除","Canon.Cuts.unused.length > 11")
]

def ensure(condition, note):
    if not condition:
        raise RuntimeError(str(note))


def save(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf8", newline="\n")


def dump(path, data):
    save(path, json.dumps(data, ensure_ascii=False, indent=2)+"\n")


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def srcs():
    return [ROOT/"Canon.lean",*sorted((ROOT/"Canon").glob("*.lean"))]


def dependencies():
    queue=["Canon"]
    seen={}
    while queue:
        mod=queue.pop()
        if mod in seen or mod=="Std":
            continue
        ensure(mod.startswith(("Canon","Logos.")),mod)
        path=(PARENT if mod.startswith("Logos.") else ROOT)/(mod.replace(".","/")+".lean")
        seen[mod]=path
        queue+=re.findall(r"(?m)^import (\S+)",path.read_text("utf8"))
    ensure(set(srcs())=={p for k,p in seen.items() if k.startswith("Canon")},"unimported source module")
    return sorted(p for k,p in seen.items() if k.startswith("Logos."))


def manifest():
    local=srcs()+[ROOT/f for f in MARKERS]+[ROOT/"checks"/(n+".lean") for n in
        ("Fields","Replay","Export","Trace")]+[ROOT/"tools"/f for f in ("finite.py","verify.py")]
    old=dependencies()+[PARENT/f for f in MARKERS]
    data=[PARENT/"data"/name for name in (
        "联合模型.json","经文命题.json","最小前提.json","信经导读.txt","教义检验.txt","经文索引.tsv")]
    return {"local":{p.relative_to(ROOT).as_posix():digest(p) for p in local},
        "older":{p.relative_to(PARENT).as_posix():digest(p) for p in old},
        "data":{p.relative_to(PARENT).as_posix():digest(p) for p in data}}


def declarations(paths):
    rows = {}
    for path in paths:
        source=path.read_text("utf8")
        # In addition to these source checks, the Lean environment is replayed.
        bad = re.search(r"\b(sorry|admit|unsafe|partial|native_decide|implemented_by|axiom|axioms|constant|opaque|extern)\b",
            re.sub(r"(?ms)/-.*?-/|--[^\n]*|^#print axioms [^\n]*","",source))
        ensure(not bad,(path,bad))
        for dep in re.findall(r"(?m)^import (\S+)",source):
            ensure(dep == "Std" or dep.startswith(("Canon.","Logos.")),dep)
        stack = []
        for line,text in enumerate(source.splitlines(),1):
            if text.startswith("namespace "):
                stack.append(text.split()[1])
            elif text in ("section","noncomputable section"):
                stack.append("")
            elif text=="end" or text.startswith("end "):
                ensure(stack.pop()==text[3:].strip(),(path,line))
            elif text.startswith("theorem "):
                tag = text.split()[1]
                name = ".".join(x for x in stack+[tag] if x)
                ensure(name not in rows, name)
                rows[name] = {"path":path.relative_to(ROOT).as_posix(),"line":line,
                              "module":"Canon."+path.stem}
        ensure(not stack,path)
    ensure(rows,"Empty index")
    return rows


def checked_kernel(out, modules, theorems):
    values = {k:int(n) for k,n in re.findall(r"(?m)^([A-Z_]+) (\d+)$", out)}
    ensure(out.strip().endswith("KERNEL_REPLAY PASSED") and values["NEW_LOGICAL_AXIOMS"]==0,out[-800:])
    ensure(values["PROJECT_MODULES"]==modules and values["REPLAYED_THEOREM_CONSTANTS"]>=theorems,values)
    ensure(values["REPLAYED_SAFE_CONSTANTS"]+values["REPLAY_SKIPPED"]==values["PROJECT_CONSTANTS"],values)
    ensure(set(re.findall(r"(?m)^FOUNDATION (.+)$",out))<=ALLOWED,"Unexpected foundation")
    return values


def audit(text, index):
    rows = {}
    for s in text.strip().splitlines():
        if not s.strip():
            continue
        m = re.fullmatch(r"'([^']+)' (?:depends on axioms: \[(.*)\]|does not depend on any axioms)",s)
        ensure(m and m[1] not in rows,s)
        rows[m[1]] = m[2].split(", ") if m[2] else []
        ensure(set(rows[m[1]])<=ALLOWED,s)
    ensure(rows.keys()==index.keys(),set(index).symmetric_difference(rows))
    return rows


def cmd(work,args,log,*,body=None,extra=None,allow=False):
    env = {**os.environ,"NO_COLOR":"1"}
    env.pop("LEAN_PATH", None)
    if extra:
        env["LEAN_PATH"] = str(extra)
    t = time.monotonic()
    p = subprocess.run(args,cwd=work,env=env,timeout=900,input=body.encode("utf8") if body else None,
                       stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    out = p.stdout.decode("utf8","replace").replace("\r\n","\n")
    save(VER/log,out)
    print(log,round(time.monotonic()-t,2),"s",flush=True)
    if allow:
        ensure(p.returncode!=0,log)
    else:
        ensure(p.returncode==0 and not re.search(r"(?mi)\b(warning|error):",out),out[-2200:])
    return out


def controls(work):
    hdr="import Canon\nopen Canon\nset_option maxRecDepth 8192\n"
    first=hdr.count("\n")+1
    neg=hdr+"".join("example : "+k+" := by decide\n" for _,k in CONTROL)
    pos=hdr+"".join("example : ¬ ("+k+") := by decide\n" for _,k in CONTROL)
    save(VER/"negative-input.txt",neg)
    save(VER/"corrections.txt",pos)
    args=["lake","env","lean","--stdin"]
    bad=cmd(work,args,"negative-expected.log",body=neg,allow=True)
    ids=[int(i) for i in re.findall(r"<stdin>:(\d+):\d+: error: tactic 'decide' proved that the proposition",bad)]
    ensure(ids==list(range(first,len(CONTROL)+first)) and bad.count("is false")==len(CONTROL)
           and bad.count("error:")==len(CONTROL),bad[-1350:])
    cmd(work,args,"corrections.log",body=pos)


def bundle(work, data, index):
    raw=json.loads((work/".lake/trace.json").read_text("utf8"))
    trace={}
    for name,mod,statement,spec,body,fields in raw:
        if name not in index:
            continue
        ensure(name not in trace and index[name]["module"]==mod,name)
        ensure(statement and "⋯" not in statement and "�" not in statement,statement)
        trace[name]={**index[name],"statement":statement,"uses":sorted(set(body)&index.keys()),
                     "foundations":data[name]}
    ensure(set(trace)==set(index),set(index)-set(trace))
    for name, fragment in [("SelfReport.frontier","Budget"),("Bank.model_law","Faithful"),
        ("Sign.routes","christ"),("Crown.routes","Jesus"),("HistoryCheck.exactD13","Certifies"),
        ("OneStory.precise","United"),("Reference.identify","Identity"),("Width.sharp","Can"),
        ("Court.sevenNeeded","seven"),("Links.frontier","price"),("Links.withPerson","Named"),
        ("Detail.withPersonal","price"),("Detail.exactJoint","Possible"),
        ("Sovereignty.allWithA0","actual"),("Sovereignty.freeIdentity","Trust"),
        ("Sovereignty.exactMinimum","33"),("Sovereignty.resilientPrice","lossCost"),
        ("Persons.everyList","actual"),("Persons.anyExtra","unnamed"),
        ("Persons.keepOpen","48"),("Persons.reserve","lossCost"),
        ("Cuts.stops","prevents"),("Cuts.precisely","minimal"),("Cuts.byHand","33"),
        ("Cuts.matters","unused"),("Cuts.audit","48"),("Cuts.narrow","eight")]:
        ensure(fragment in trace["Canon."+name]["statement"],name)
    return dict(sorted(trace.items()))


def prepare(work,inputs):
    for root,base,group in ((ROOT,work,"local"),(PARENT,work.parent,"older")):
        for name in inputs[group]:
            if not (name.endswith(".lean") or name in MARKERS):
                continue
            (base/name).parent.mkdir(exist_ok=True,parents=True)
            shutil.copyfile(root/name,base/name)
        ensure(not (base/".lake").exists(),base)


def verify(tmp):
    started=datetime.now().astimezone()
    start=time.monotonic()
    inputs=manifest()
    names=declarations(srcs())
    work=tmp/"canon"
    prepare(work,inputs)
    version=cmd(work,["lean","--version"],"lean-version.log").strip()
    need=(ROOT/"lean-toolchain").read_text("utf8").strip().split(":v")[-1]
    ensure("version "+need+"," in version,version)
    lean=["lake","env","lean"]
    print("[1/6] Building from clean source copies",flush=True)
    cmd(work,["lake","build","Canon"],"build.log")
    print("[2/6] Replaying this volume then the full project closure",flush=True)
    kernel=checked_kernel(cmd(work,lean+["--run","checks/Replay.lean"],
                              "kernel.log"),len(srcs()),len(names))
    whole=checked_kernel(cmd(work,lean+["--run","checks/Replay.lean","whole"],
                              "whole.log"),len(srcs())+len(dependencies()),len(names))
    print("[3/6] Checking the actual dependencies and statements",flush=True)
    ax="import Canon\n"+"".join("#print axioms "+n+"\n" for n in names)
    save(work/"checks/Axioms.lean",ax)
    save(VER/"audit-input.txt",ax)
    deps=audit(cmd(work,lean+["checks/Axioms.lean"],"axioms.log"),names)
    cmd(work,lean+["checks/Trace.lean"],"trace.log")
    trace=bundle(work,deps,names)
    print("[4/6] Exporting compiled records and exercises",flush=True)
    cmd(work,lean+["checks/Fields.lean"],"fields.log")
    cmd(work,lean+["--run","checks/Export.lean"],"export.log")
    exports={}
    for name in ["fields.json","notes.json","compiled.json"]:
        file=work/"checks"/name
        exports[name]=digest(file)
        save(ROOT/"checks"/name,file.read_text("utf8"))
    print("[5/6] Wrong statements and corrected controls",flush=True)
    controls(work)
    print("[6/6] Recomputing finite cases independently",flush=True)
    cases=finite.run()
    ensure(inputs==manifest(),"Input changed during verification")
    summary=dict(status="PASS",mode="fresh",started=started.isoformat(timespec="seconds"),
                 finished=datetime.now().astimezone().isoformat(timespec="seconds"),
                 seconds=round(time.monotonic()-start,2),lean=version,python=platform.python_version(),
                 modules=len(srcs()),imported=len(dependencies()),theorems=len(names),
                 kernel=kernel,whole=whole,exports=exports,
                 direct_refs=sum(len(row["uses"]) for row in trace.values()),
                 foundations=dict(Counter(", ".join(x) or "none" for x in deps.values())),
                 rejected=[s for s,_ in CONTROL],finite=cases)
    dump(VER/"inputs.json",inputs)
    dump(VER/"trace.json",trace)
    dump(VER/"result.json",summary)
    print("PASS",len(names),"named results,",summary["seconds"],"seconds.",flush=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.parse_args()
    VER.mkdir(exist_ok=True)
    dump(VER/"result.json",{"status":"RUNNING"})
    with tempfile.TemporaryDirectory(prefix="canon-") as td:
        verify(Path(td))


if __name__=="__main__":
    main()
