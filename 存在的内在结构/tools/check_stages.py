"""Verify or compile the exact recorded inputs of the research stages.

These are small builds of individual targets and their import closures, not
counts of disjoint results. The main verification is tools/verify.py.
"""
from argparse import ArgumentParser
from datetime import datetime
from hashlib import sha256
from pathlib import Path
import json
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
STAGES = ROOT / "verification/stages"
LOG = ROOT / "verification/阶段复验.json"
OLD = {("13-Hidden", "Eidos/Hidden.lean"): "记录/阶段13-Hidden.lean.txt"}


def check(condition, detail):
    if not condition:
        raise ValueError(detail)


def h(b):
    return sha256(b).hexdigest()


def stamp():
    return datetime.now().astimezone().isoformat(timespec="seconds")


def stage(path, build):
    raw = path.read_bytes()
    snap = json.loads(raw)
    tag = path.stem
    check(snap["exit"] == 0, tag)
    names = snap["command"].split()
    check(names[:2] == ["lake","build"] and len(names)>2, tag)
    wanted = set()
    sources = {}
    count = 0
    for name, digest in snap["sha256"].items():
        check(name in {"lean-toolchain","lakefile.toml"} or re.fullmatch(r"Eidos/[A-Za-z0-9_]+\.lean", name), name)
        data = (ROOT / OLD.get((tag,name),name)).read_bytes()
        check(h(data) == digest, (tag,name))
        sources[name] = data
        count += len(re.findall(r"(?m)^theorem ", data.decode("utf-8")))
    check(count==snap["theorems"], tag)
    def visit(mod):
        check(re.fullmatch(r"Eidos\.[A-Za-z0-9_]+", mod), mod)
        name = mod.replace(".","/")+".lean"
        if name in wanted:
            return
        wanted.add(name)
        for dep in re.findall(r"(?m)^import (\S+)", sources[name].decode("utf-8")):
            if dep!="Std":
                visit(dep)
    for mod in names[2:]:
        visit(mod)
    check(wanted | {"lean-toolchain","lakefile.toml"} == set(sources), tag)
    result = dict(stage=tag, stamp=snap["recorded"], receipt_sha256=h(raw),
                  inputs=len(sources),modules=len(wanted),named_in_closure=count,
                  command=snap["command"],older_sources=[OLD[tag,n] for n in wanted if (tag,n) in OLD])
    if not build:
        return result
    with tempfile.TemporaryDirectory(prefix="stage-eidos-") as folder:
        dest=Path(folder)
        (dest/"Eidos").mkdir()
        for n,data in sources.items():
            (dest/n).write_bytes(data)
        def call(args):
            run = subprocess.run(args,cwd=dest,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=360)
            check(run.returncode==0,(tag,run.stdout.decode("utf-8","replace")))
            return run.stdout.decode("utf-8","replace").replace("\r\n","\n").strip()
        version=call(["lean","--version"])
        check(version==snap["lean"],(version,tag))
        log=call(["lake","build",*names[2:]])
        check(all((dest/".lake/build/lib"/n).with_suffix(".olean").is_file() for n in wanted),tag)
        check(all((dest/n).read_bytes()==data for n,data in sources.items()),tag)
        return dict(**result,lean=version,finished=stamp(),exit=0,transcript=log)


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("--build",action="store_true",help="compile each in a new directory and replace verification/阶段复验.json")
    parser.add_argument("--check",action="store_true",help="also require the full stage test report")
    args=parser.parse_args()
    check(not (args.build and args.check),"Choose one mode")
    started=stamp()
    results=[]
    for i,path in enumerate(sorted(STAGES.glob("*.json")),start=1):
        check(path.name.startswith(f"{i:02d}-"),path)
        results.append(stage(path,args.build))
        if args.build:
            print(path.stem,"PASS",flush=True)
    check(len(results)>=23,"Missing stages")
    if args.build:
        out=dict(status="PASS",started=started,finished=stamp(),mode="fresh-per-stage",stages=results)
        LOG.write_text(json.dumps(out,ensure_ascii=False,indent=2)+"\n",encoding="utf8",newline="\n")
    if args.check:
        previous=json.loads(LOG.read_bytes())
        check(previous["status"]=="PASS" and previous["mode"]=="fresh-per-stage","Rerun --build")
        check(len(previous["stages"])==len(results),"Number of stages changed")
        for saved,current in zip(previous["stages"],results):
            check(saved["exit"]==0 and all(saved[k]==v for k,v in current.items()),current["stage"])
    print("PASS",len(results),"stages,",sum(d["inputs"] for d in results),"input hashes (including repeated use)")


if __name__=="__main__":
    main()
