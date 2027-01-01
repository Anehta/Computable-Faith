"""Record a named, successful intermediate build without replacing earlier receipts."""
from pathlib import Path
import sys, hashlib, json, subprocess, datetime, re, os

base=Path(__file__).resolve().parents[1]
tag,*modules=sys.argv[1:]
assert modules and re.fullmatch("[a-zA-Z0-9_-]+",tag)
out=base/"verification/stages"/(tag+".json")
out.parent.mkdir(parents=True,exist_ok=True)
if out.exists(): raise FileExistsError(out)
def do(*cmd):
    p=subprocess.run(list(cmd),cwd=base,capture_output=True,encoding="utf8")
    if p.returncode: raise RuntimeError(p.stdout+p.stderr)
    return p.stdout+p.stderr
src=set()
def collect(m):
    if m in src:return
    assert re.fullmatch("[a-zA-Z0-9_]+",m)
    src.add(m)
    s=(base/"Eidos"/(m+".lean")).read_text("utf8")
    for n in re.findall(r"^import Eidos\.([A-Za-z0-9_]+)",s,re.M):collect(n)
for m in modules:collect(m)
cmd=["lake","build"]+["Eidos."+m for m in modules]
log=do(*cmd)
files=["Eidos/"+m+".lean" for m in sorted(src)]+["lean-toolchain","lakefile.toml"]
data={"recorded":datetime.datetime.now().astimezone().isoformat(timespec="seconds"),"lean":do("lean","--version").strip(),"command":" ".join(cmd),"exit":0,"transcript":log,"sha256":{f:hashlib.sha256((base/f).read_bytes()).hexdigest() for f in files},"theorems":sum(len(re.findall("^theorem ",(base/f).read_text("utf8"),re.M)) for f in files)}
out.write_text(json.dumps(data,indent=2,ensure_ascii=False)+"\n",encoding="utf8",newline="\n")
print(tag,data["recorded"],len(src),data["theorems"])
