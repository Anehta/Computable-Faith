"""Create a portable offline study from verified inputs only.

Uses only the standard library. --check checks an existing package.
--extract-test verifies the package, then extracts it to a fresh local folder.
"""
import argparse
from datetime import datetime
from hashlib import sha256
from pathlib import PurePosixPath, PureWindowsPath
import re
import tempfile
import subprocess
import sys
from urllib.parse import unquote
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED, ZIP_STORED

import catalogues
import check_arguments
import project
import reader
import report
import verify
from project import ROOT, digest, ensure, read_json

ZIP = ROOT / "本地成果包.zip"
HASH = ZIP.with_suffix(".sha256")
BASE = "形式化圣经证明/"
LIST = "SHA256SUMS.txt"
V = ROOT / "verification"
SECOND = ROOT/"从存在出发"
BOOK = ROOT/"output/pdf/从存在到基督.pdf"
THIRD = ROOT/"存在的内在结构"
BOOK3 = ROOT/"output/pdf/存在的内在结构.pdf"
FOURTH = ROOT/"少量公理与教义"
BOOK4 = ROOT/"output/pdf/少量公理与教义.pdf"
FIFTH = ROOT/"认出基督"
BOOK5 = ROOT/"output/pdf/认出基督.pdf"
EXTRA = (".gitignore","README.md","一键复验.cmd","开始阅读.html","Arche.lean",*verify.MARKERS)
EXTRA_LOGS = ("报告检查.json audit-input.txt axioms.log build.log comparison-kernel.log comparison.log "
              "corrections.log corrections.txt inputs.json kernel.log lean-version.log negative-expected.log "
              "negative-input.txt older-build.log result.json trace.json trace.log").split()
TOP = ("output/pdf/导读证明.lean","我们的形式化系统.html","output/pdf/我们的形式化系统.pdf","verification/导读核验.json",
       "tools/导读示例.lean","五册复验.cmd","归档/第五册前/本地成果包.sha256","归档/第五册前/verification/解包复验.json",
       "归档/第五册中期/verification/result.json","归档/第五册中期/verification/whole.log",
       "归档/第五册复验诊断/Replay.lean","归档/第五册复验诊断/whole.log",
       "归档/第五册复验诊断/whole-second.log","归档/第五册复验诊断/whole-four.log",
       "四册复验.cmd","归档/第四册前/verification/解包复验.json","归档/第四册前/本地成果包.sha256",
       "三册复验.cmd","研究进度.md","研究进度.html",
       "归档/第三册前/解包复验.json","归档/第三册前/本地成果包.sha256",
       "两册复验.cmd",".gitignore", "README.md", "一键复验.cmd", "开始阅读.html", "研究报告.html",
       "Logos.lean", "output/pdf/从我到邻舍.pdf", *verify.MARKERS, *verify.CHECKS)
LOGS = ("报告检查.json 阅读页检查.json 本机复验.md result.json inputs.json "
        "axioms.log chapters.log dependencies.json kernel.log lake-build.log lean-version.log "
        "negative-expected.log negative-input.txt trace.json trace.log").split()
PATTERNS = ("Logos/**/*.lean","data/*.txt","data/*.json","data/*.tsv","data/论证/*.txt",
            "data/cmn-cu89s_usfm.zip","data/cmn-cu89s_vpl.zip",
            "tools/*.py","reader/*.js","reader/*.css","reader/*.html",
            "docs/*.txt","docs/*.css","docs/*.md")


def valid_name(s):
    u = PurePosixPath(s)
    w = PureWindowsPath(s)
    return (not u.is_absolute() and not w.drive and not w.root and ".." not in u.parts
            and str(u)==s and bool(u.parts) and all(
                v==v.rstrip(" .") and not re.search(r'[\x00-\x1f<>:"\\|?*]',v)
                and not re.fullmatch(r'(?i)(?:CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\..*)?',v)
                for v in u.parts))


def paths():
    files = {ROOT / s for s in TOP} | {V / s for s in LOGS} | {BOOK}
    files.update(SECOND / s for s in EXTRA)
    files.update(SECOND / "verification" / s for s in EXTRA_LOGS)
    for pattern in ("Arche/*.lean","checks/*.lean","tools/*.py","docs/*.txt","docs/*.css","docs/*.js"):
        files.update(SECOND.glob(pattern))
    files.add(BOOK3)
    files.update(THIRD / ("Eidos.lean" if s=="Arche.lean" else s) for s in EXTRA)
    files.update(THIRD/"verification"/s for s in [*EXTRA_LOGS,"prior-bridge.log","阶段复验.json","三册首次解包.json","standalone/inputs.json","standalone/result.json"])
    for pattern in ("Eidos/*.lean","checks/*.lean","tools/*.py","docs/*.txt","docs/*.css","docs/*.js",
                    "记录/进度.jsonl","记录/页面.html","记录/阶段13-Hidden.lean.txt","verification/stages/*.json"):
        files.update(THIRD.glob(pattern))
    files.add(BOOK4)
    files.update(FOURTH/("Canon.lean" if s=="Arche.lean" else s) for s in EXTRA)
    for pattern in ("Canon/*.lean","checks/*.lean","checks/*.json","tools/*.py",
                    "docs/*.txt","docs/*.css","docs/*.js","docs/*.html",
                    "verification/*.log","verification/*.txt","verification/*.json","verification/*.tsv"):
        files.update(FOURTH.glob(pattern))
    files.add(BOOK5)
    files.update(FIFTH/("Basis.lean" if s=="Arche.lean" else s) for s in EXTRA)
    files.update(FIFTH/n for n in ["研究台.html","checks/Fields.lean","checks/Replay.lean",
                  "checks/Scan.lean","checks/Trace.lean","checks/fields.json"])
    for pattern in ("Basis/*.lean","tools/*.py","docs/*.txt","docs/*.json","docs/*.css",
                    "docs/*.html","docs/*.md","docs/*.js","verification/*.log","verification/*.txt",
                    "verification/*.json","verification/*.tsv"):
        files.update(FIFTH.glob(pattern))
    for pattern in PATTERNS:
        files.update(ROOT.glob(pattern))
    for p in files:
        ensure(p.is_file() and p.resolve()==p and p.is_relative_to(ROOT),p)
    items=sorted(p.relative_to(ROOT).as_posix() for p in files)
    ensure(set(verify.manifest()).issubset(items),"Missing proof inputs")
    ensure(all(valid_name(s) for s in items),"Invalid path")
    ensure(len(set(s.casefold() for s in items))==len(items),"Duplicate file")
    return items


def links(ins,items):
    """Check all local Markdown files, line numbers and reader routes."""
    trace=read_json(V/"trace.json")
    known={x["id"] for x in ins.cases}
    checks={"case":known,"basis":known,"focus":{x["id"] for x in ins.focus},
            "number":{x["id"] for x in ins.numbers["checks"]},
            "topic":{x["id"] for x in ins.articles},
            "shape":set(trace["structures"]), "proof":set(trace["graph"])}
    routes=set(re.findall(r'([A-Za-z]+):"',(ROOT/"reader/app.js").read_text("utf8").split("const titles={")[1].split("};",1)[0]))
    canon=read_json(FOURTH/"verification/trace.json")
    basis=read_json(FIFTH/"verification/trace.json")
    checks5=read_json(FIFTH/"verification/报告检查.json")
    leaf=set(items)
    anchors={(t["path"],"L"+str(t["line"])) for t in project.library()[0]}
    found=0
    dirs={p for s in items for p in (ROOT/s).parents if p.is_relative_to(ROOT)}
    chapters={k.split(":")[0] for k in ins.text["rows"]}
    for name in items:
        if not name.endswith(".md"):continue
        src=ROOT/name
        body=re.sub(r'(?ms)^```.*?^``` *$',"",src.read_text("utf8"))
        for href in re.findall(r'\]\(([^)\n]+)\)',body):
            if href.startswith("https://"):continue
            path,_,key=href.partition("#")
            dest=(src.parent/unquote(path)).resolve()
            relative=dest.relative_to(ROOT).as_posix()
            ensure(relative in leaf or dest in dirs,(name,href))
            found+=1
            if not key:continue
            if relative.endswith(".lean"):
                ensure((relative,key) in anchors,(name,href))
            elif relative=="我们的形式化系统.html":
                ensure(re.fullmatch(r"p\d+",key) and 1<=int(key[1:])<=17,(name,href))
            elif relative=="认出基督/开始阅读.html":
                ensure(re.fullmatch(r"p\d+",key) and 1<=int(key[1:])<=checks5["pages"],(name,href))
            elif relative=="认出基督/研究台.html":
                kind,_,ident=unquote(key).partition("/")
                ensure(kind in checks5["tabs"],(name,href))
                if ident:
                    if kind=="proof": ensure("Basis."+ident in basis,(name,href))
                    elif kind in {"local","screen"}:
                        ensure(ident.isdigit() and int(ident) in {5}|set(read_json(FIFTH/"docs/选项.json")["was"]),(name,href))
                    elif kind in {"cost","input","compare"}:
                        ensure(ident.isdigit() and 1<=int(ident)<=(31 if kind=="cost" else 118),(name,href))
                    else: raise ValueError((name,href))
            elif relative=="少量公理与教义/开始阅读.html":
                kind,_,ident=unquote(key).partition("/")
                if kind=="proof" and ident:
                    ensure("Canon."+ident in canon,(name,href))
                elif kind=="joint" and ident:
                    ensure(re.fullmatch("[JN][0-9]{4}",ident) and
                           1<=int(ident[1:])<=(2352 if ident[0]=="J" else 5040),(name,href))
                elif kind=="cuts" and ident:
                    ensure(re.fullmatch("Z[0-9]{3}",ident) and 1<=int(ident[1:])<=216,(name,href))
                else:
                    ensure(not ident and (kind in {"titles","menu","detail","bible","cost","joint","cuts","proof","trail"}
                           or (re.fullmatch("p[0-9]+",kind) and 1<=int(kind[1:])<=76)),(name,href))
            elif relative=="开始阅读.html":
                kind,_,ident=unquote(key).partition("/")
                ensure(kind in routes,(name,href))
                if not ident:continue
                if kind=="bible":
                    if ident in chapters or ident in ins.text["gaps"]:continue
                    catalogues.cite(ins.text,ident)
                else:
                    ensure(ident in checks.get(kind,set()),(name,href))
            else:raise ValueError((name,href))
    print("Local Markdown links:",found,flush=True)


def volume_check(items,volume,pdf):
    folder=volume/"verification"
    status=read_json(folder/"result.json")
    tests=read_json(folder/"报告检查.json")
    inputs=read_json(folder/"inputs.json")
    ensure(status["status"]==tests["status"]=="PASS" and status["mode"]=="fresh",
           ("Run both Lean and reading checks",volume.name))
    ensure(status["comparison"] and status["kernel"]["NEW_LOGICAL_AXIOMS"]==0
           and status["comparison"]["kernel"]["NEW_LOGICAL_AXIOMS"]==0,"Check separate comparison")
    ensure(tests["theorem_notes"]==status["theorems"]+status["comparison"]["theorems"]
           and tests["opened_proofs"]==tests["theorem_notes"],"Missing proof notes")
    ensure(tests["html_sha256"]==digest(volume/"开始阅读.html")
           and tests["pdf_sha256"]==digest(pdf),("Volume changed after tests",volume.name))
    for section,base in (("local",volume),("older",ROOT)):
        for name,value in inputs[section].items():
            path=base/name
            ensure(path.relative_to(ROOT).as_posix() in items and digest(path)==value,
                   ("Changed or missing Lean input",section,name))
    subprocess.run([sys.executable,"tools/book.py","--check"],cwd=volume,check=True)
    if volume==THIRD:
        subprocess.run([sys.executable,"tools/progress.py","--check"],cwd=volume,check=True)
        subprocess.run([sys.executable,"tools/check_stages.py","--check"],cwd=volume,check=True)
        solo=read_json(folder/"standalone/result.json")
        separate=read_json(folder/"standalone/inputs.json")
        ensure(separate==dict(local={k:v for k,v in inputs["local"].items() if k!="checks/Comparison.lean"},older={})
               and solo["comparison"] is None,"Standalone run inputs have changed")
        ensure(all(status[k]==solo[k] for k in status if k not in {"started","finished","seconds","comparison"}),
               "Independent results do not match standalone run")
        records=(volume/"记录/进度.jsonl").read_text("utf8").splitlines()
        ensure(tests["progress"]["file_sha256"]==digest(ROOT/"研究进度.html")
               and tests["progress"]["entries"]==len(records),"Progress log differs from test")
    print(volume.name,"PASS",status["theorems"],"+",status["comparison"]["theorems"],
          "named results,",tests["pages"],"pages",flush=True)


def canon_check(items):
    folder=FOURTH/"verification"
    status=read_json(folder/"result.json")
    tests=read_json(folder/"报告检查.json")
    inputs=read_json(folder/"inputs.json")
    ensure(status["status"]==tests["status"]=="PASS" and status["mode"]=="fresh","Verify Canon first")
    ensure(tests["pdf_sha256"]==digest(BOOK4) and tests["html_sha256"]==digest(FOURTH/"开始阅读.html"),
           "Fourth book changed after reading tests")
    ensure(status["kernel"]["NEW_LOGICAL_AXIOMS"]==status["whole"]["NEW_LOGICAL_AXIOMS"]==0
           and status["whole"]["PROJECT_MODULES"]==status["modules"]+status["imported"],"Kernel")
    ensure(tests["theorem_notes"]==tests["opened_proofs"]==status["theorems"]==878,"Missing notes")
    ensure(status["finite"]==read_json(folder/"finite.json") and tests["joint"]["compared"]==2352
           and tests["persons"]["compared"]==5040 and tests["network_requests"]==0,"Wrong counts")
    cuts=status["finite"]["joint"]["persons"]["cuts"]
    ensure(cuts["total"]==tests["cuts"]["groups"]==216 and cuts["returns"]==tests["cuts"]["restorations"]==749
           and cuts["recovered"]==tests["cuts"]["plans"]==5040 and tests["pages"]==76,"Dual checks")
    ensure((FOURTH/"checks/Axioms.lean").read_bytes()==(folder/"audit-input.txt").read_bytes(),"Audit file")
    for section,base in (("local",FOURTH),("older",ROOT),("data",ROOT)):
        for name,value in inputs[section].items():
            target=base/name
            ensure(target.relative_to(ROOT).as_posix() in items and digest(target)==value,
                   ("Changed or missing input",section,name))
    for name,value in status["exports"].items():
        ensure(digest(FOURTH/"checks"/name)==value,name)
    subprocess.run([sys.executable,"tools/book.py","--check"],cwd=FOURTH,check=True)
    print(FOURTH.name,"PASS",status["theorems"],"named results,",tests["pages"],"pages",flush=True)


def basis_check(items):
    folder=FIFTH/"verification"
    status=read_json(folder/"result.json")
    tests=read_json(folder/"报告检查.json")
    inputs=read_json(folder/"inputs.json")
    pdf=read_json(folder/"pdf.json")
    ensure(status["status"]==tests["status"]=="PASS" and status["mode"]=="fresh","Run Basis and offline checks")
    ensure(tests["pdf"]==pdf["sha256"]==digest(BOOK5) and
           tests["reader"]==pdf["reader"]==digest(FIFTH/"开始阅读.html") and
           tests["desk"]==digest(FIFTH/"研究台.html") and
           pdf["ordered_text"] and pdf["link_targets"] and pdf["nonspace"]>0 and
           pdf["full_chinese_check"] and pdf["fit"] and pdf["rendered"]==pdf["pages"]==tests["pages"],"Fifth reader changed")
    ensure(not tests["errors"] and not tests["network"] and tests["offline"] and
           tests["checks"]["proofs"]==status["theorems"] and
           tests["checks"]["simeon"][1:]==status["finite"]["meeting"]["simeon"],"Interactive proof check")
    prices=tests["checks"]["hope"]
    ensure("hope" in tests["tabs"] and prices["masks"]==status["finite"]["hope"]["selections"]==4096 and
           prices["hits"]==status["finite"]["hope"]["counts"]==[256,128,8,2,1] and
           prices["verses"]==24 and prices["checks"]==12288,"Hope proof and interactive selections")
    ensure(status["kernel"]["NEW_LOGICAL_AXIOMS"]==status["whole"]["NEW_LOGICAL_AXIOMS"]==0 and
           status["whole"]["PROJECT_MODULES"]==status["modules"]+status["imported"],"Basis replay")
    ensure(len(read_json(folder/"trace.json"))==status["theorems"],"Missing trace")
    ensure(read_json(folder/"references.json")["counts"]==status["references"],"Wrong text audit")
    for section,base in (("local",FIFTH),("older",ROOT),("data",ROOT)):
        for name,value in inputs[section].items():
            target=base/name
            ensure(target.relative_to(ROOT).as_posix() in items and digest(target)==value,
                   ("Changed or missing input",section,name))
    for name,value in status["exports"].items():
        ensure(digest(FIFTH/"checks"/name)==value,name)
    for script in ("report","desk"):
        subprocess.run([sys.executable,f"tools/{script}.py","--check"],cwd=FIFTH,check=True)
    print(FIFTH.name,"PASS",status["theorems"],"named results,",tests["pages"],"pages",flush=True)


def guide_check():
    result=read_json(V/"导读核验.json")
    guide=ROOT/"我们的形式化系统.html"
    sample=ROOT/"tools/导读示例.lean"
    ensure(result["output"]==digest(ROOT/"output/pdf/我们的形式化系统.pdf") and
           result["source"]==digest(guide) and result["example"]==digest(sample),"Guide files changed")
    ensure(result["lean"]==result["characters"]==result["targets"]==result["ordered_text"]=="PASS" and
           result["bookmarks"]>=result["pages"] and result["nonspace"]>0 and
           result["pages"]==result["rendered"]==17 and result["internal"]==22 and
           result["external"]==16 and min(result["widths"])==320,"Guide checks")
    markup=guide.read_text("utf8")
    snippet=re.search(r'<pre class="sample">([^<]+)</pre>',markup)
    ensure(snippet and snippet[1] in sample.read_text("utf8"),"Example and source differ")
    ensure(all(markup.count('id="p'+str(j)+'"')==1 for j in range(1,18)),"Guide sections")
    subprocess.run(["lean","-DwarningAsError=true",str(sample)],cwd=ROOT,check=True)
    import guide_source
    ensure(result["attachment"]==guide_source.verify(),"Embedded Lean source changed")
    print("Guide PASS",result["pages"],"pages",result["internal"]+result["external"],"links",flush=True)


def audit(items):
    guide_check()
    res=read_json(V/"result.json")
    ensure(res["status"]=="PASS" and res["mode"]=="fresh","Verify from scratch before packaging")
    ensure(verify.manifest()==read_json(V/"inputs.json"),"Outdated proof sources")
    web=read_json(V/"阅读页检查.json")
    book=read_json(V/"报告检查.json")
    ensure(web["status"]==book["status"]=="PASS","Run the reader and report checks")
    ensure(web["proofs"]==res["theorems"] and web["traced"]==res["direct_refs"],"Stale proof list")
    ensure(web["reader_sha256"]==book["reader_sha256"]==digest(reader.OUT),"Reader changed after testing")
    ensure(book["pdf_sha256"]==digest(report.PDF) and book["html_sha256"]==digest(report.HTML),"Report changed after testing")
    reader.build(compare=True)
    report.Study().build(compare=True)
    ins=project.Inputs()
    ins.sync()
    catalogues.coverage(ins,res,True)
    catalogues.inventory(ins,res,True)
    catalogues.study(ins,True)
    links(ins,items)
    volume_check(items,SECOND,BOOK)
    volume_check(items,THIRD,BOOK3)
    canon_check(items)
    basis_check(items)
    checks=check_arguments.run()
    print("CROSS PASS",checks["menu"]["intersections"],"intersections,",checks["menu"]["restorations"],"restorations",flush=True)
    return datetime.fromtimestamp(max((ROOT/p).stat().st_mtime for p in items)).timetuple()[:6]


def listing(hashes):
    return "".join(h+"  "+s+"\n" for s,h in sorted(hashes.items())).encode("utf8")


def create(names,stamp):
    sums={p:digest(ROOT/p) for p in names}
    with ZipFile(ZIP,"w") as z:
        for s in names+[LIST]:
            data=listing(sums) if s==LIST else (ROOT/s).read_bytes()
            i=ZipInfo(BASE+s,stamp)
            i.create_system=0
            i.external_attr=0x20
            i.compress_type=ZIP_STORED if s.endswith(".zip") else ZIP_DEFLATED
            z.writestr(i,data,compresslevel=8)
    HASH.write_text(digest(ZIP)+"  "+ZIP.name+"\n",encoding="utf8",newline="\n")


def check_zip(names,extract):
    h=digest(ZIP)
    ensure(HASH.read_text("utf8")==h+"  "+ZIP.name+"\n","ZIP digest mismatch")
    with ZipFile(ZIP) as z:
        ensure(z.namelist()==[BASE+n for n in names+[LIST]],"Unexpected package member")
        ensure(z.testzip() is None,"ZIP CRC error")
        sums={s:sha256(z.read(BASE+s)).hexdigest() for s in names}
        ensure(listing(sums)==z.read(BASE+LIST),"Corrupt inventory")
        ensure(sums=={s:digest(ROOT/s) for s in names},"Package differs from source")
        print("ZIP PASS",len(names)+1,"files",ZIP.stat().st_size,"bytes",h,flush=True)
        if extract:
            scratch=ROOT/"tmp"
            scratch.mkdir(exist_ok=True)
            ensure(scratch.resolve()==scratch,"Unexpected output location")
            folder=tempfile.mkdtemp(dir=scratch,prefix="离线 解包 核验-")
            z.extractall(folder)
            dest=scratch/folder/BASE.rstrip("/")
            ensure(dest.is_relative_to(scratch) and dest.resolve()==dest,"Invalid destination")
            ensure(all(digest(dest/s)==h for s,h in sums.items()),"Extracted file mismatch")
            ensure((dest/LIST).read_bytes()==listing(sums),"Extracted inventory mismatch")
            print("EXTRACTED",dest.relative_to(ROOT).as_posix(),flush=True)


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check",action="store_true")
    parser.add_argument("--extract-test",action="store_true")
    args=parser.parse_args()
    names=paths()
    stamp=audit(names)
    if not args.check:create(names,stamp)
    check_zip(names,args.extract_test)
