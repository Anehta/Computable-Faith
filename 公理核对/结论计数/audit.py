"""Rebuild the 122-input output audit from source in an isolated directory."""
from pathlib import Path
import argparse, hashlib, json, os, re, subprocess, sys, tempfile, time
H=Path(__file__).resolve().parent
P=H.parent
R=P.parent
OLD="Audit Coming Refine Scope Bridge Cases Minimum".split()
NEW="Consequences Separation Tally Price Bare".split()
EXPECTED=set(OLD+NEW) # Canon.Construct and Canon.Witnesses are already in the base imports.
EXPORT=H/"goals.log"
REPLAY=H/"kernel.log"

def require(test,msg):
    if not test: raise SystemExit(str(msg))
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def check_export(out):
    groups={k:json.loads(v) for k,v in re.findall(r'^(\w+) (\[.*\])$',out,re.M)}
    allids=list(range(1,45))
    goals=[x for x in allids if x not in (39,42,44)]
    keep=[x for x in goals if x not in (5,9,43)]
    require(groups==dict(all=allids, direct=[39,44],excluded=[39,44,42],goals=goals,
        consequencesFromOthers=[5,9,43],small=keep,basis=keep+[39,44]),"分组或编号有变化")
    require(re.search(r'^inputs 122$',out,re.M) and re.search(r'^shortInputs 121$',out,re.M),"前提数不一致")
    topics=re.findall(r'^topic (\d+) (.*)$',out,re.M)
    require([int(i) for i,_ in topics]==allids and len({k for _,k in topics})==44,"缺少目标或重复")
    require(out.count("'Basis.Inventory.Conclusions.")==29 and
            all(x+"'" in out for x in ["from122","minimum41","minimum44","Costs.minimumInputs",
                "Costs.eachSmaller","Costs.witnessPrice","Bare.a0Only","Bare.singleModel"]),"缺少定理")
    for deps in re.findall(r'depends on axioms: \[(.*?)\]',out):
        require(set(deps.split(', ')) <= {'propext','Classical.choice','Quot.sound'},deps)
    return groups,dict((int(i),k) for i,k in topics)

def check_log(log,whole=False):
    mods=set(re.findall(r'^CHECKED_MODULE (\S+)',log,re.M))
    require(EXPECTED<=mods if whole else EXPECTED==mods,mods^EXPECTED)
    require(log.strip().endswith("KERNEL_REPLAY PASSED") and "NEW_LOGICAL_AXIOMS 0" in log,log[-1500:])
    return sorted(re.findall(r'^(?:CHECKED_MODULE \S+ \d+|PROJECT_MODULES \d+|REPLAYED_THEOREM_CONSTANTS \d+|REPLAYED_SAFE_CONSTANTS \d+|FOUNDATION \S+|NEW_LOGICAL_AXIOMS \d+)',log,re.M))
def snapshot():
    m=json.loads((H/'核对结果.json').read_text(encoding='utf-8-sig'))
    for rel,expected in m['sha256'].items():
        target=(R/rel).resolve()
        require(target.is_relative_to(R) and target.is_file() and sha(target)==expected,'内容变化或文件缺失 '+rel)
    check_export(EXPORT.read_text(encoding='utf-8'))
    check_log(REPLAY.read_text(encoding='utf-8'))
    print("结论计数材料已核对",len(m["sha256"]),"份。")
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--quick",action="store_true",help="仅核对文件指纹和已有日志")
    parser.add_argument("--whole",action="store_true",help="另从 Init 与 Std 开始重放依赖")
    parser.add_argument("--record",action="store_true",help="为重新出具附页保存新日志")
    opts=parser.parse_args()
    require(not (opts.quick and (opts.record or opts.whole)),"--quick 不与其余选项并用")
    start=time.monotonic()
    subprocess.run([sys.executable,str(P/"verify.py"),"--quick"],cwd=R,check=True)
    if not opts.record: snapshot()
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
    work=R/"tmp/pdfs/axiom-list/tally"
    work.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=work,prefix="recheck-") as folder:
        t=Path(folder)
        env["LEAN_PATH"]=os.pathsep.join(map(str,[t,*libs]))
        for m in OLD+NEW:
            home=H if m in NEW else P
            print("编译",m,flush=True)
            text=lean("-R",home,"-o",t/(m+".olean"),home/(m+".lean"))
            require(not text.strip(),text[-700:])
        out=lean(H/"Emit.lean")
        check_export(out)
        print("编号与条件核对通过。开始重放内核证明。",flush=True)
        log=lean("--run",H/"CheckTally.lean")
        group=check_log(log)
        if opts.whole:
            print("正在从标准库重放全部依赖。",flush=True)
            total=lean("--run",H/"CheckTally.lean","whole")
            check_log(total,True)
            (work/"whole.log").write_text(total,encoding="utf-8",newline="\n")
            print(total[-330:])
        if opts.record:
            EXPORT.write_text(out,encoding="utf-8",newline="\n")
            REPLAY.write_text(log,encoding="utf-8",newline="\n")
        else:
            require(EXPORT.read_text(encoding="utf-8").strip()==out.strip(),"编号导出不同")
            require(group==check_log(REPLAY.read_text(encoding="utf-8")),"重放结果不一致")
        print(log[-325:],flush=True)
    print("通过，用时",round(time.monotonic()-start,1),"秒。")
if __name__=="__main__": main()
