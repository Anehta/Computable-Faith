"""Package and independently reopen an offline reading copy and the research tree.

Run from an extracted project with Python 3.10+. No online services or models
are needed. This never rewrites either historical archive.
"""
from __future__ import annotations
import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo
import build
from corpus import ROOT, HERE, require

OUT = ROOT / "output"
HISTORIC = HERE / "original-files.sha256"
MANIFEST = "SHA256SUMS.txt"
PREFIX = "Credo/"
WHOLE = OUT / "Credo.zip"
LIGHT = OUT / "Credo.html"
DATA = ("README.md","README.zh-CN.md","index.html","together.html","LANGUAGES.md","SCRIPTURE.md")
TOOL_FILES = ("README.md","TRANSLATING.md","original-files.sha256","coverage.json",
              "verification.json","build.py","reading.py","corpus.py","package.py","import_books.py",
              "check_logic.cjs","illustrate.cjs","check_browser.py","verify.py","translate.py","library.py","volume_refs.py","scripture.py","epub.py","together.py","supplement.py")
TYPES = {"locales":{".json"}, "volumes":{".json"}, "verses":{".json"}, "source":{".tsv",".json",".txt"},
         "web":{".css",".html",".js",".svg"}, "fonts":{".woff2",".txt",".json"}, "packs":{".js"}}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def safe(name):
    p=PurePosixPath(name)
    require(name and not p.is_absolute() and '..' not in p.parts and p.as_posix()==name
            and not any(c in name for c in "\\:\r\n\0"),f"Unexpected path {name!r}")
    return name


def checksums(text):
    table={}
    for line in text.splitlines():
        key,name=line.split("  ",1)
        safe(name)
        require(len(key)==64 and name not in table,name)
        table[name]=key
    return table


def original():
    old=checksums(HISTORIC.read_text("utf-8"))
    require(len(old)==1334,"Unexpected historical file count")
    for name,h in old.items():
        require(digest((ROOT/name).read_bytes())==h,f"Original changed: {name}")
    return old


def tree():
    paths=set(original())
    names=set(DATA)
    names.update("credo/"+name for name in TOOL_FILES)
    for folder,allowed in TYPES.items():
        for path in (HERE/folder).iterdir():
            if path.is_file() and path.suffix in allowed:
                names.add(path.relative_to(ROOT).as_posix())
    counts=json.loads((HERE/"coverage.json").read_bytes())
    for code in json.loads((HERE/"source/languages.json").read_bytes()):
        for name in build.reading.names(counts["editions"][code], counts["volumeTranslations"][code]):
            names.add("read/"+code+"/"+name)
    require(not paths.intersection(names),"Legacy names would be overwritten")
    paths.update(names)
    require(len(paths)==len({n.casefold() for n in paths}),"Case collision")
    for name in sorted(paths):
        target=ROOT/safe(name)
        require(target.is_file() and target.resolve().is_relative_to(ROOT) and not target.is_symlink(),name)
        yield name,target


def portable(preferred="",alternate="",keep_all=False):
    data,bibles,public,locale,_=build.entries()
    for choice in (preferred,alternate):
        if choice: require(choice in public,f"Unsupported edition {choice}")
    data=dict(data,standalone=True)
    if preferred:
        data["first"]=preferred
        if alternate:data["firstOther"]=alternate
        if not keep_all:
            data["_small"]=True
            used=build.CANONICAL|{preferred,alternate}
            public={k:v for k,v in public.items() if k in used}
            locale={k:v for k,v in locale.items() if k in used}
    return build.html(data,bibles,public,locale).encode("utf-8")


def write_reader(path,payload):
    path.parent.mkdir(parents=True,exist_ok=True)
    temp=path.with_suffix(path.suffix+".part")
    temp.write_bytes(payload)
    require(temp.read_bytes()==payload,"Reader verification")
    temp.replace(path)


def emit(z,name,data):
    entry=ZipInfo(PREFIX+safe(name), date_time=(2026,1,1,0,0,0))
    entry.create_system=3
    entry.external_attr=0o100644<<16
    z.writestr(entry,data,compress_type=ZIP_DEFLATED,compresslevel=6)


def make_archive(archive=WHOLE):
    archive.parent.mkdir(parents=True,exist_ok=True)
    temp=archive.with_suffix(".zip.part")
    hashes=[]
    with ZipFile(temp,"w",allowZip64=True) as z:
        for name,path in tree():
            body=path.read_bytes()
            hashes.append(digest(body)+"  "+name+"\n")
            emit(z,name,body)
        emit(z,MANIFEST,"".join(hashes).encode("utf-8"))
    examine(temp)
    temp.replace(archive)


def examine(archive=WHOLE,exercise=False):
    with ZipFile(archive) as z:
        expected=dict(tree())
        saved=checksums(z.read(PREFIX+MANIFEST).decode("utf-8"))
        require(set(expected)==set(saved),"Manifest differs from source tree")
        names=[PREFIX+k for k in [*expected,MANIFEST]]
        require(names==z.namelist(),"Incomplete, duplicated, unexpected or unordered members")
        for name,source in expected.items():
            require(digest(z.read(PREFIX+name))==saved[name]==digest(source.read_bytes()),name)
        print("Reopened and compared",len(saved),"files plus manifest")
        if exercise:
            with TemporaryDirectory(prefix="Credo-") as dirname:
                z.extractall(dirname)
                folder=Path(dirname)/"Credo"
                for cmd in (["credo/build.py","--check"],["公理定本144/audit.py","--quick"]):
                    subprocess.run([sys.executable,*cmd],cwd=folder,check=True,env=dict(os.environ,PYTHONUTF8="1"))


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--check",action="store_true",help="Read and compare existing release files")
    ap.add_argument("--exercise",action="store_true",help="Also run basic checks inside a new extraction")
    ap.add_argument("--edition",default="",help="Create just an offline language copy, e.g. es")
    ap.add_argument("--with-language",default="",help="Include a second language alongside --edition")
    opt=ap.parse_args()
    build.build(check=True)
    if opt.edition:
        content=portable(opt.edition,opt.with_language)
        slug="-".join(filter(bool,(opt.edition,opt.with_language)))
        dest=OUT/("Credo-"+slug+".html")
        if opt.check:
            require(dest.read_bytes()==content,dest)
        else:
            write_reader(dest,content)
        print(dest.name,len(content),digest(content))
        return
    require(not opt.with_language,"--with-language needs --edition")
    record=json.loads((HERE/"verification.json").read_bytes())
    require(record["readerSHA256"]==digest((ROOT/"index.html").read_bytes()),"Run credo/verify.py --record on this build first")
    page=portable()
    if opt.check:
        require(LIGHT.read_bytes()==page,LIGHT)
        examine(exercise=opt.exercise)
    else:
        write_reader(LIGHT,page)
        make_archive()
        if opt.exercise: examine(exercise=True)
    doc=""
    for dest in (LIGHT,WHOLE):
        row=digest(dest.read_bytes())+"  "+dest.name+"\n"
        doc+=row
        print(dest.name,dest.stat().st_size,row[:64])
    checksum=OUT/"Credo.sha256"
    if opt.check:
        require(checksum.read_bytes()==doc.encode("ascii"),checksum)
    else:
        checksum.write_bytes(doc.encode("ascii"))


if __name__=="__main__":
    main()
