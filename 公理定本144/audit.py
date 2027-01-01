"""Rebuild the frozen edition and check its exact finite indices."""
from pathlib import Path
import csv, argparse, hashlib, json, os, re, subprocess, sys, tempfile, time

H=Path(__file__).resolve().parent
R=H.parent
P=R/"公理核对"
Q=P/"结论计数"
OLD="Audit Coming Refine Scope Bridge Cases Minimum Routes Closed Witness".split()
COUNT="Consequences Separation Tally Price Bare".split()
NEW="Register144 Recognition144 Detail144 Results144 Extend144 Trials144 Omit144 Floor144 Recover144 Minimum144 Outputs144 Core144 Paths144 Mixture144 TwoRoutes144 Ordering144 Alternatives144 Zero144 Sparse144 ByTopic144 Edition144".split()
EXPECTED=set(OLD+COUNT+NEW)
PRINTED="inherited sizes Minimum.nodup sufficient144 Minimum.minimum49 Minimum.minimumFull Minimum.cut Minimum.jointly Outputs.counts Outputs.exactList Outputs.minimum46 Outputs.exactly Recognition.direct Recognition.withoutSimeon Paths.positive Paths.unique Paths.exact16 Paths.exact20 Paths.exact22 Paths.inside Trials.twoPeople Trials.eachNecessary oneWitness firstForEveryOne newConclusion Alternatives.classification Alternatives.shortest Alternatives.separate Alternatives.fixedForm Alternatives.catalogue Zero.allEightAbsent Zero.simultaneous Zero.noConclusion Detail.precise Detail.minimumFor Detail.four Detail.fourMinimum each49 gapClosed headline".split()
EXPORT=H/"proof.log"
REPLAY=H/"kernel.log"
WHOLE=H/"whole.log"

def require(test,msg):
    if not test: raise SystemExit(str(msg))
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def extract(out):
    g={k:json.loads(v) for k,v in re.findall(r'^(\w+) (\[.*\])$',out,re.M)}
    return g

def check_export(out):
    g=extract(out)
    b=g["ledger"]
    require(len(b)==len(set(b))==144 and b[0]==0 and b[122:]==list(range(501,523)), "定本编号变动")
    with (P/"公理清单_122项.csv").open(encoding="utf-8-sig") as stream:
        ids=[r["编号"] for r in csv.DictReader(stream)]
    def code(n):
        return "A0" if not n else str(n).zfill(2) if n<200 else "  BCF"[n//100]+str(n%100).zfill(2)
    require(len(ids)==122 and set(ids)=={code(i) for i in b[:122]},"前122项与旧表不同")
    cat=g["catalogue"]
    require(len(cat)==len(set(cat))==164 and set(b)<=set(cat), "候选表出现差异")
    require(g["questions"]==[q for q in range(1,53) if q not in (39,42,44)] and
            g["core"]==[q for q in g["questions"] if q not in (5,9,43)], "计数不符")
    require(g["same"]==[504,505,506,507] and g["toggles"]==[20,46,410,74,409,78],"前提定位异常")
    for name,n in (("signs",20),("unique",22),("simeon",16)):
        require(len(set(g[name]))==len(g[name])==n and set(g[name])<=set(b),name)
    require(not {204,205}.intersection(g["unique"]) and set(g["unique"])==set(g["signs"])|{202,203},"身份路径不同")
    for q,n in enumerate([3,5,6,7,5,5,12,13],45):
        a=g["need"+str(q)]
        require(len(set(a))==len(a)==n and set(a)<=set(b[122:]),"依赖不一致 "+str(q))
    require(len(g["lost"])==22 and all(i in g["need"+str(q)] for i,q in enumerate(g["lost"],501)),"反例定位不一致")
    for i in range(8):
        key=format(i,"03b")
        choices=b.copy()
        for j,flag in enumerate(key):
            x,y=g["toggles"][j*2:j*2+2]
            if flag=="1": choices[choices.index(x)]=y
        require(choices==g["route"+key],"同长度比较组不符")
    for label,first,count in (("input",501,22),("answer",45,8)):
        found=re.findall(r'^'+label+r' (\d+) (.+)$',out,re.M)
        require([int(i) for i,_ in found]==list(range(first,first+count)) and
                len(set(v for _,v in found))==count, "Lean 名称导出有误")
    checked=re.findall(r"^'Basis.Inventory.Edition\.([^']+)'",out,re.M)
    require(checked==PRINTED and "sorryAx" not in out,"关键定理未全部导出")
    for deps in re.findall(r'depends on axioms: \[(.*?)\]',out):
        require(set(deps.split(', ')) <= {'propext','Classical.choice','Quot.sound'},deps)
    return g

def check_log(log,whole=False):
    mods=set(re.findall(r'^CHECKED_MODULE (\S+)',log,re.M))
    require(EXPECTED<=mods if whole else EXPECTED==mods,mods^EXPECTED)
    require(log.strip().endswith("KERNEL_REPLAY PASSED") and "NEW_LOGICAL_AXIOMS 0" in log,log[-1500:])
    return sorted(re.findall(r'^(?:CHECKED_MODULE \S+ \d+|PROJECT_MODULES \d+|REPLAYED_THEOREM_CONSTANTS \d+|REPLAYED_SAFE_CONSTANTS \d+|FOUNDATION \S+|NEW_LOGICAL_AXIOMS \d+)',log,re.M))

def counts(out):
    return {k:int(n) for k,n in re.findall(r'^([A-Z_]+) (\d+)$',out,re.M)}

def inspect():
    mm=json.loads((H/"核对结果.json").read_text(encoding="utf-8-sig"))
    for k,h in mm["sha256"].items():
        p=(R/k).resolve()
        require(p.is_relative_to(R) and p.is_file() and sha(p)==h,"文件缺失或变化 "+k)
    g=check_export(EXPORT.read_text(encoding="utf-8"))
    require(mm["indexes"]==g,"表与导出不符")
    for path,whole in [(REPLAY,False),(WHOLE,True)]:
        log=path.read_text(encoding="utf-8")
        check_log(log,whole)
        require(mm["replay"][path.stem]==counts(log),path.name)
    require(mm["maximum"]==mm["inputs"]==len(g["ledger"])==144 and
        mm["counted"]==len(g["questions"])==49 and mm["minimum_subset"]==46,"锁定值变动")
    print("144 条定本已核对",len(mm["sha256"]),"份。49 项结论，最少保留 46 项。")

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--quick",action="store_true",help="仅核对文件指纹和已有日志")
    parser.add_argument("--whole",action="store_true",help="另从 Init 与 Std 开始重放依赖")
    parser.add_argument("--record",action="store_true",help="为重建定本时写入核验日志")
    opts=parser.parse_args()
    require(not (opts.quick and (opts.record or opts.whole)),"--quick 不与其余选项并用")
    start=time.monotonic()
    subprocess.run([sys.executable,str(Q/"audit.py"),"--quick"],cwd=R,check=True)
    if not opts.record: inspect()
    if opts.quick: return
    env=os.environ.copy()
    env["PATH"]=str(Path.home()/".elan/bin")+os.pathsep+env.get("PATH","")
    libs=[d/".lake/build/lib" for d in [R,R/"少量公理与教义",R/"认出基督"]]
    if not all((libs[2]/"Basis"/(n+".olean")).is_file() for n in ["FinalCost","Other101","Together101","ReturnName"]):
        subprocess.run(["lake","build","Basis"],cwd=R/"认出基督",env=env,check=True)
    if not (libs[1]/"Canon/Witnesses.olean").is_file():
        subprocess.run(["lake","build","Canon.Witnesses"],cwd=R/"少量公理与教义",env=env,check=True)
    def lean(*args):
        result=subprocess.run(["lean","-DwarningAsError=true","-DautoImplicit=false",*map(str,args)],
            cwd=R,env=env,capture_output=True)
        out=(result.stdout+result.stderr).decode("utf-8").replace("\r\n","\n")
        require(result.returncode==0 and "sorryAx" not in out and "error:" not in out,
            out[-5800:]+"\n退出码 "+str(result.returncode))
        return out
    version=lean("--version")
    require("4.14.0" in version,version)
    work=R/"tmp/pdfs/edition144"
    work.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=work,prefix="audit-") as folder:
        t=Path(folder)
        env["LEAN_PATH"]=os.pathsep.join(map(str,[t,*libs]))
        for m in OLD+COUNT+NEW:
            home=P if m in OLD else Q if m in COUNT else H
            print("编译",m,flush=True)
            text=lean("-R",home,"-o",t/(m+".olean"),home/(m+".lean"))
            require(not text.strip(),text[-750:])
        out=lean(H/"Emit144.lean")
        check_export(out)
        print("逐项导出通过，开始 Lean 内核重放。",flush=True)
        log=lean("--run",H/"Check144.lean")
        group=check_log(log)
        if opts.record:
            EXPORT.write_text(out,encoding="utf-8",newline="\n")
            REPLAY.write_text(log,encoding="utf-8",newline="\n")
        else:
            require(EXPORT.read_text(encoding="utf-8").strip()==out.strip(),"定理或编号有差异")
            require(group==check_log(REPLAY.read_text(encoding="utf-8")),"项目内核重放不一致")
        print(log[-305:],flush=True)
        if opts.whole:
            print("开始从 Init 和 Std 重放完整依赖。",flush=True)
            total=lean("--run",H/"Check144.lean","whole")
            allgroup=check_log(total,True)
            if opts.record:
                WHOLE.write_text(total,encoding="utf-8",newline="\n")
            else:
                require(allgroup==check_log(WHOLE.read_text(encoding="utf-8"),True),"完整重放不一致")
            print(total[-305:],flush=True)
    print("通过，用时",round(time.monotonic()-start,1),"秒。")
if __name__=="__main__": main()
