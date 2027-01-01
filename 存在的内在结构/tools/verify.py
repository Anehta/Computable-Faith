"""One independent Lean project and an optional separate comparison with both prior volumes.
Python 3.10+. No web queries and no third-party Python libraries."""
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
    ("二人中第一人等于第二人","(false : Bool) = true"),
    ("把同时否决改说成一致同意","(!true) = true"),
    ("原样不动会翻转真假","(id true) = false"),
    ("常值操作保留了前一步差别","Change.reset false true ≠ Change.reset false false"),
    ("交换两步执行顺序总是一样","(Nat.succ ∘ (fun _ => 0)) 7 = ((fun _ => 0) ∘ Nat.succ) 7"),
    ("把第三日算成死亡后三整格","1 + 2 = 4"),
    ("走两步和走三步必到同一处","Step.it Nat.succ 0 2 = Step.it Nat.succ 0 3"),
    ("可逆计数必在十步内回到 0","Step.it Shift.tick 0 10 = 0"),
    ("四格转盘第五日仍在第三格","Step.it (Wheel.spin 4) 0 5 = 3"),
    ("走到末格就停的表会回到 0","Step.it (Wheel.hold 2) 0 4 = 0"),
    ("两否两是就越过了四状态门槛","4 < 2 + 2"),
    ("得看四个肯定日才能越过门槛","¬ (4 < 2 + 3)"),
    ("两条轨迹在八状态直线上同格起步","Step.it (Common.advance 2 2) 0 0 = Step.it (Common.advance 2 2) 4 0"),
    ("八状态直线的后起点第五天仍在第四格","Step.it (Common.advance 2 2) 0 5 = 4"),
    ("六状态实例的两种延续在第三日相同","Step.it (Before.law 2 true) 4 3 = Step.it (Before.law 2 false) 4 3"),
    ("开关在第二日自动从关变为开","(Step.it Hidden.next (Hidden.seed false) 2).2 = true"),
    ("把两个匿名位置当成一个名字","Names.Paint 0 1 2 (some true) = Names.Paint 0 1 2 (some false)"),
    ("反写动作串时忘记最新一步在表头","Word.run (fun (b : Bool) (_ : Bool) => b) true [false,true] = true"),
]
PRIOR = PARENT/"从存在出发"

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
    return [ROOT/"Eidos.lean", *sorted((ROOT/"Eidos").glob("*.lean"))]


def dependencies():
    todo = ["Logos.Creed"]
    seen = {}
    while todo:
        mod = todo.pop()
        if mod in seen:
            continue
        path = PARENT / (mod.replace(".", "/") + ".lean")
        seen[mod] = path
        for dep in re.findall(r"(?m)^import (\S+)",path.read_text("utf8")):
            if dep.startswith("Logos."):
                todo.append(dep)
    return sorted(seen.values()) + [PRIOR/"Arche.lean",*sorted((PRIOR/"Arche").glob("*.lean")),
        PRIOR/"checks/Comparison.lean",PRIOR/"lean-toolchain",PRIOR/"lakefile.toml"]


def manifest(bridge=True):
    files = srcs()+[ROOT/p for p in MARKERS]+[
        ROOT/"checks/Replay.lean", ROOT/"checks/Trace.lean",
        ROOT/"tools/verify.py", ROOT/"tools/finite.py"]
    if bridge:
        files.append(ROOT/"checks/Comparison.lean")
    local = {p.relative_to(ROOT).as_posix():digest(p) for p in files}
    other = {}
    if bridge:
        other = {p.relative_to(PARENT).as_posix():digest(p)
                 for p in dependencies()+[PARENT/p for p in MARKERS]}
    return {"local":local, "older":other}


def declarations(paths, other=False):
    rows = {}
    for path in paths:
        source=path.read_text("utf8")
        # In addition to these source checks, the Lean environment is replayed.
        bad = re.search(r"\b(sorry|admit|unsafe|partial|native_decide|implemented_by|axiom|axioms|constant|opaque|extern)\b",
            re.sub(r"(?ms)/-.*?-/|--[^\n]*|^#print axioms [^\n]*","",source))
        ensure(not bad,(path,bad))
        for dep in re.findall(r"(?m)^import (\S+)",source):
            ensure(dep == "Std" or dep.startswith("Eidos.") or (other and dep in {"PriorBridge","Eidos"}),dep)
        stack = []
        for line,text in enumerate(source.splitlines(),1):
            if text.startswith("namespace "):
                stack.append(text.split()[1])
            elif text=="section":
                stack.append("")
            elif text=="end" or text.startswith("end "):
                ensure(stack.pop()==text[3:].strip(),(path,line))
            elif text.startswith("theorem "):
                tag = text.split()[1]
                name = ".".join(x for x in stack+[tag] if x)
                ensure(name not in rows, name)
                rows[name] = {"path":path.relative_to(ROOT).as_posix(),"line":line,
                              "module":"VolumeLink" if other else "Eidos."+path.stem}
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
    hdr="import Eidos\nopen Eidos\n"
    neg=hdr+"".join("example : "+k+" := by decide\n" for _,k in CONTROL)
    pos=hdr+"".join("example : ¬ ("+k+") := by decide\n" for _,k in CONTROL)
    save(VER/"negative-input.txt",neg)
    save(VER/"corrections.txt",pos)
    args=["lake","env","lean","--stdin"]
    bad=cmd(work,args,"negative-expected.log",body=neg,allow=True)
    ids=[int(i) for i in re.findall(r"<stdin>:(\d+):\d+: error: tactic 'decide' proved that the proposition",bad)]
    ensure(ids==list(range(3,len(CONTROL)+3)) and bad.count("is false")==len(CONTROL)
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
    for name, fragment in [("Recover.reconstruction","Nonempty"), ("Restoration.criterion","Fresh"),
                           ("Recognition.sharp","Sufficient"), ("Bearer.characterization","Alone"),
                           ("Cardinal.exact_three","Many"), ("Common.sharp","Ambiguous")]:
        ensure(fragment in trace["Eidos."+name]["statement"],name)
    return dict(sorted(trace.items()))


def link(work,lib,rows):
    raw=(ROOT/"checks/Comparison.lean").read_text("utf8")
    extra = "".join("#print axioms "+n+"\n" for n in rows if "#print axioms "+n+"\n" not in raw)
    save(work/"VolumeLink.lean",raw.rstrip()+"\n"+extra)
    out=cmd(work,["lake","env","lean","-DautoImplicit=false","-DwarningAsError=true",
                  "-o",".lake/build/lib/VolumeLink.olean","VolumeLink.lean"],"comparison.log",extra=lib)
    dep=audit(out,rows)
    replay=cmd(work,["lake","env","lean","--run","checks/Replay.lean","comparison"],
               "comparison-kernel.log",extra=lib)
    return dep,checked_kernel(replay,1,len(rows))


def verify(tmp,bridge):
    started=datetime.now().astimezone()
    start=time.monotonic()
    inputs=manifest(bridge)
    work=tmp/"independent"
    for f in inputs["local"]:
        if f.endswith(".py") or f=="checks/Comparison.lean":
            continue
        (work/f).parent.mkdir(exist_ok=True,parents=True)
        shutil.copyfile(ROOT/f,work/f)
    ensure(not (work/".lake").exists(),work)
    names=declarations(srcs())
    version=cmd(work,["lean","--version"],"lean-version.log").strip()
    need=(ROOT/"lean-toolchain").read_text("utf8").strip().split(":v")[-1]
    ensure("version "+need+"," in version,version)
    print("[1/5] Independent library, empty build directory",flush=True)
    cmd(work,["lake","build"],"build.log")
    print("[2/5] Replaying every safe declaration and listing named theorems",flush=True)
    kernel=checked_kernel(cmd(work,["lake","env","lean","--run","checks/Replay.lean"],
                              "kernel.log"),len(srcs()),len(names))
    ax="import Eidos\n"+"".join("#print axioms "+n+"\n" for n in names)
    save(work/"checks/Axioms.lean",ax)
    save(VER/"audit-input.txt",ax)
    deps=audit(cmd(work,["lake","env","lean","checks/Axioms.lean"],"axioms.log"),names)
    cmd(work,["lake","env","lean","checks/Trace.lean"],"trace.log")
    trace=bundle(work,deps,names)
    print("[3/5] Wrong statements and corrected controls",flush=True)
    controls(work)
    print("[4/5] Independent enumeration of small finite cases",flush=True)
    cases=finite.run()
    print("[5/5] Separate comparison with the first two volumes" if bridge else "[5/5] Standalone edition",flush=True)
    cmp=None
    if bridge:
        other=tmp/"older"
        for f in inputs["older"]:
            (other/f).parent.mkdir(exist_ok=True,parents=True)
            shutil.copyfile(PARENT/f,other/f)
        prior=other/PRIOR.name
        ensure((prior/"lean-toolchain").read_text("utf8").strip()==(ROOT/"lean-toolchain").read_text("utf8").strip(),"incompatible toolchains")
        shutil.copytree(prior/"Arche",other/"Arche")
        shutil.copyfile(prior/"Arche.lean",other/"Arche.lean")
        save(other/"lakefile.toml",(other/"lakefile.toml").read_text("utf8").rstrip()+'\n\n[[lean_lib]]\nname = "Arche"\n')
        cmd(other,["lake","build","Logos.Creed","Arche"],"older-build.log")
        shutil.copyfile(prior/"checks/Comparison.lean",other/"PriorBridge.lean")
        oldout=cmd(other,["lake","env","lean","-DautoImplicit=false","-DwarningAsError=true",
                   "-o",".lake/build/lib/PriorBridge.olean","PriorBridge.lean"],"prior-bridge.log")
        ensure("Comparison.projection" in oldout,"previous bridge not found")
        separate=declarations([ROOT/"checks/Comparison.lean"],True)
        references,result=link(work,other/".lake/build/lib",separate)
        cmp={"theorems":len(separate),"kernel":result,"index":separate,"foundations":references}
    ensure(inputs==manifest(bridge),"Input changed during verification")
    summary=dict(status="PASS",mode="fresh",started=started.isoformat(timespec="seconds"),
                 finished=datetime.now().astimezone().isoformat(timespec="seconds"),
                 seconds=round(time.monotonic()-start,2),lean=version,python=platform.python_version(),
                 modules=len(srcs()),theorems=len(names),kernel=kernel,
                 direct_refs=sum(len(row["uses"]) for row in trace.values()),
                 foundations=dict(Counter(", ".join(x) or "none" for x in deps.values())),
                 comparison=cmp,rejected=[s for s,_ in CONTROL],finite=cases)
    dump(VER/"inputs.json",inputs)
    dump(VER/"trace.json",trace)
    dump(VER/"result.json",summary)
    print("PASS",len(names),"named independent results +",(cmp or {}).get("theorems",0),
          "comparisons.",summary["seconds"],"seconds.",flush=True)


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--standalone",action="store_true",help="Check only Eidos. No input from either earlier library.")
    opt=ap.parse_args()
    VER.mkdir(exist_ok=True)
    dump(VER/"result.json",{"status":"RUNNING"})
    with tempfile.TemporaryDirectory(prefix="eidos-") as td:
        verify(Path(td),not opt.standalone)


if __name__=="__main__":
    main()
