"""Build a local source-and-reading archive with the existing verified inputs."""
import sys, json, re, subprocess, hashlib, os, tempfile
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from audit import R, P, H, Q, require, sha, inspect
from records import PDF, BOOK
sys.path.insert(0,str(P))
from pack import inputs
WORK=R/"tmp/pdfs/edition144"
OUT=R/"output/公理定本144.zip"

def earlier():
    files=inputs()
    info=Q/"核对结果.json"
    files[info.relative_to(R).as_posix()]=info
    for path,expected in json.loads(info.read_text(encoding="utf-8-sig"))["sha256"].items():
        require(sha(R/path)==expected,"旧版文件不同 "+path)
        files[path]=R/path
    return files

def files():
    items=earlier()
    report=H/"核对结果.json"
    for name,digest in json.loads(report.read_text(encoding='utf-8-sig'))["sha256"].items():
        p=R/name
        require(sha(p)==digest,name)
        items[name]=p
    items[report.relative_to(R).as_posix()]=report
    roots=['','少量公理与教义/','认出基督/','公理核对/','公理核对/结论计数/','公理定本144/']
    for name,p in items.items():
        require(p.is_file() and p.resolve().is_relative_to(R) and
                p.suffix not in {".pyc",".olean"} and ".lake" not in p.parts,name)
        if p.suffix!='.lean':continue
        for m in re.findall(r'^import ([a-zA-Z0-9._]+)',p.read_text(encoding='utf-8-sig'),re.M):
            if m.split('.')[0] in ('Lean','Std','Init'):continue
            require(any(prefix+m.replace('.','/')+'.lean' in items for prefix in roots),(name,m))
    for m in re.findall(r'^CHECKED_MODULE (\S+)',(H/"whole.log").read_text(encoding='utf-8'),re.M):
        require(sum(r+m.replace('.','/')+'.lean' in items for r in roots)==1,m)
    return items

def main():
    subprocess.run([sys.executable,str(H/"audit.py"),"--quick"],check=True,cwd=R)
    entries=files()
    front="形式化圣经证明_144条/"
    welcome=(
        "144 条公理定本　2026 年 12 月 29 日\n\n"
        "请完整解压到新目录。打开 公理定本144/144条公理定本.html 可阅读、检索并试验取舍。\n"
        "直接阅读　output/pdf/144条公理与49项结论.pdf\n"
        "工作进度　公理定本144/研究进度.md\n"
        "证明入口　公理定本144/Edition144.lean\n"
        "复查步骤　公理定本144/README.md\n\n"
        "这个压缩包按核对清单收录本册、上期表格和构建所需的项目源文件。\n"
        "不含编译缓存。第一次复验需要 Lean 4.14.0、Lake 和 Python 3.10 或以上。\n"
        "旧册的排版归档仍单独保留在本地。\n")
    paths={name:sha(p) for name,p in entries.items()}
    intro=welcome.encode('utf-8-sig')
    paths["从这里开始.txt"]=hashlib.sha256(intro).hexdigest()
    table="".join(h+"  "+name+"\n" for name,h in sorted(paths.items()))
    WORK.mkdir(parents=True,exist_ok=True)
    OUT.parent.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=WORK,prefix='package-') as tmpdir:
        root=Path(tmpdir)
        tmp=root/OUT.name
        with ZipFile(tmp,"w",ZIP_DEFLATED,compresslevel=6) as z:
            z.writestr(front+"从这里开始.txt",intro)
            z.writestr(front+"SHA256SUMS.txt",table.encode('utf-8'))
            for rel,p in sorted(entries.items()):z.write(p,front+rel)
        with ZipFile(tmp) as z:
            require(z.testzip() is None and len(z.namelist())==len(paths)+1,"坏压缩包")
            require(set(z.namelist())=={front+k for k in [*paths,"SHA256SUMS.txt"]},"压缩包清单有误")
            require(z.read(front+"SHA256SUMS.txt")==table.encode("utf-8"),"索引不符")
            for k,h in paths.items():
                require(hashlib.sha256(z.read(front+k)).hexdigest()==h,k)
                require(not Path(front+k).is_absolute() and '..' not in Path(front+k).parts,k)
            z.extractall(root)
        other=root/front
        subprocess.run([sys.executable,str(other/"公理定本144/audit.py"),"--quick"],cwd=other,check=True)
        for rel in ["公理定本144/144条公理定本.html","output/pdf/144条公理与49项结论.pdf"]:
            require(sha(other/rel)==sha(R/rel),rel)
        digest=sha(tmp)
        tmp.replace(OUT)
        require(sha(OUT)==digest,OUT)
    OUT.with_suffix(".sha256").write_text(digest+"  "+OUT.name+"\n",encoding="utf-8",newline="\n")
    print("归档通过",len(paths)+1,"个文件",OUT.stat().st_size,"字节",OUT)
if __name__=="__main__":main()
