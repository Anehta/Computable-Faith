"""One independent Lean project and an optional separate comparison with Logos.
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
    ("至少有一个会被非空世界推翻", "valid existsSomething = false"),
    ("凭存在断定至少有两个", "follows existsSomething atLeastTwo = true"),
    ("凭存在断定至多有一个", "follows existsSomething (.deny atLeastTwo) = true"),
    ("凭至少两件断定至少三件", "follows atLeastTwo atLeastThree = true"),
    ("至少三件却不能推出至少两件", "follows (atLeast 3) (atLeast 2) = false"),
    ("只有两件也能找到三个不同者", "onSize (atLeast 3) 2 = true"),
    ("三件不能满足至少三件", "onSize (atLeast 3) 3 = false"),
    ("只检查到两件就能覆盖第三层量词", "bound (atLeast 3) = 2"),
    ("把收到时间误作发送时间", "(Relay.pulse 0 true 2).isSome = true"),
    ("把另一人的源头标记当成传话者姓名",
     "Cases.names Cases.K (Relay.Station.actor Cases.J) = Cases.K"),
    ("把第三、四天的轮班者当成同一人",
     "Lists.rotation (.actor .b) 3 = Lists.rotation (.actor .b) 4"),
    ("把隔日回答当作每日回答", "4 = Sequence.gaps 1"),
    ("含首日的第三天应再加三", "1 + 2 = 4"),
    ("说接收端没能区分两个预录版本",
     "Cases.delayed.state (.terminal true) true 2 = Cases.delayed.state (.terminal true) false 2"),
    ("把第三天与第四天的试验对调", "Lists.time 0 = 4"),
    ("声称两个岗位是同一个节点", "Relay.Station.actor true = Relay.Station.origin"),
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
    return [ROOT/"Arche.lean", *sorted((ROOT/"Arche").glob("*.lean"))]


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
    return sorted(seen.values())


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
            ensure(dep == "Std" or dep.startswith("Arche.") or (other and dep=="Logos.Creed"),dep)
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
                              "module":"StudyLink" if other else "Arche."+path.stem}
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
    hdr="import Arche\nopen Arche Arche.Equality\n"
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
    for name, fragment in [("Equality.sizes_only","Nonempty"), ("Archive.existence_only","Returns"),
                           ("Identification.named_date","Restricted"), ("Gift.offered","EqualSingles"),
                           ("Bottleneck.common","Crossing"), ("History.same_bearer","InPerson")]:
        ensure(fragment in trace["Arche."+name]["statement"],name)
    return dict(sorted(trace.items()))


def link(work,lib,rows):
    raw=(ROOT/"checks/Comparison.lean").read_text("utf8")
    extra = "".join("#print axioms "+n+"\n" for n in rows if "#print axioms "+n+"\n" not in raw)
    save(work/"StudyLink.lean",raw.rstrip()+"\n"+extra)
    out=cmd(work,["lake","env","lean","-DautoImplicit=false","-DwarningAsError=true",
                  "-o",".lake/build/lib/StudyLink.olean","StudyLink.lean"],"comparison.log",extra=lib)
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
    ax="import Arche\n"+"".join("#print axioms "+n+"\n" for n in names)
    save(work/"checks/Axioms.lean",ax)
    save(VER/"audit-input.txt",ax)
    deps=audit(cmd(work,["lake","env","lean","checks/Axioms.lean"],"axioms.log"),names)
    cmd(work,["lake","env","lean","checks/Trace.lean"],"trace.log")
    trace=bundle(work,deps,names)
    print("[3/5] Wrong statements and corrected controls",flush=True)
    controls(work)
    print("[4/5] Independent enumeration of small finite cases",flush=True)
    cases=finite.run()
    print("[5/5] Separate comparison with the first volume" if bridge else "[5/5] Standalone edition",flush=True)
    cmp=None
    if bridge:
        other=tmp/"older"
        for f in inputs["older"]:
            (other/f).parent.mkdir(exist_ok=True,parents=True)
            shutil.copyfile(PARENT/f,other/f)
        cmd(other,["lake","build","Logos.Creed"],"older-build.log")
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
    ap.add_argument("--standalone",action="store_true",help="Check only Arche. No Logos input.")
    opt=ap.parse_args()
    VER.mkdir(exist_ok=True)
    dump(VER/"result.json",{"status":"RUNNING"})
    with tempfile.TemporaryDirectory(prefix="arche-") as td:
        verify(Path(td),not opt.standalone and (PARENT/"Logos/Creed.lean").is_file())


if __name__=="__main__":
    main()
