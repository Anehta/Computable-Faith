"""Build the self-contained Lean text that accompanies the 17-page introduction.
No third-party Python packages. Its proofs are pulled from the project, with
only imports removed. This does not replace the full kernel replay.
"""
from pathlib import Path
from hashlib import sha256
import argparse, os, re, subprocess, tempfile, time

ROOT=Path(__file__).resolve().parents[1]
SOURCE=ROOT/"认出基督/Basis"
SHORT=ROOT/"tools/导读示例.lean"
BUNDLE=ROOT/"output/pdf/导读证明.lean"
STAGES=[
    ("CommonHope","第 12 至 14 页。世界、人物、日期、三个位格，和十二项条件。"),
    ("Fulfilment","五个目标的正向推理。先读 plan、rescue、person、later、victory。"),
    ("FreeHope","任取一份条件清单，构造一份符合已选条件的记录。没有保证的结论可以在此落空。"),
    ("PricesHope","exact 给出五个问题各自所需的条件。noDeadline 说明没有统一的最迟日期。"),
    ("SharedTime","若相见的时刻不确定，什么在场条件能保证碰面？两张日程也可以始终错开。"),
    ("SharedAct","共同作为用到两处联系。能配合不表示已经证明了同一本体。"),
    ("PledgeAudit","第 15 页。亲自相见会不会只是换了一种说法？单人等价与两人反例。")
]
START="""import Std
/- 《我们的形式化系统》独立复验本
适用 Lean 4.14.0。只需标准库。把本文件另存为 Guide.lean 后可运行 lean Guide.lean。
不需要下载数学库。文件不会访问网络或更改其他文件。

先看第 3 页的三行 example，再看第 10 页的 identityLoop。
前面的课堂例子是小题。后面七节直接取自第五册相应文件，省略原文件的 import。
为能单独运行，只另取第一册的 ExactlyOne 定义。每条前提都在定理的类型中。
本文件不包含经文、历史资料核对、旧 82 项体系及其接回证明。那些要用五册本地工程。
运行后请找末尾的命题和依赖输出。核对所接受的条件与结论，不能凭编译成功判定史实。

读类型时，∀ 表示对每一个，∃ 表示至少存在一个，→ 表示若前项成立则后项成立。
∧ 是两者都真，∨ 是至少有一项为真，¬ 是不成立，↔ 表示可以双向推导。
-/
"""
END="""
/- 对照输出。#check 打印命题的类型，#print axioms 打印基础依赖。
这些是系统检查指令，不会假定相应的神学判断。 -/
#check Guide.everyDay
#check Guide.twoRecords
#check Guide.theOpenCell
#check Guide.identityLoop
#check Basis.Hope.World.victory
#check Basis.Hope.exact
#check Basis.Hope.lengths
#check Basis.Hope.separateNames
#check Basis.Hope.allButOne
#check Basis.Hope.noDeadline
#check Basis.Hope.World.samePrice
#check Basis.Hope.Audit.tooStrong
#print axioms Guide.identityLoop
#print axioms Basis.Hope.World.victory
#print axioms Basis.Hope.exact
#print axioms Basis.Hope.World.samePrice
"""

def merge():
    short=SHORT.read_text("utf8")
    if not short.startswith("import Std\n"): raise ValueError("Unexpected tutorial imports")
    root=(ROOT/"Logos/Structure.lean").read_text("utf8")
    exact=root[root.index("namespace Logos"):root.index("inductive Walk")].strip()
    parts=[START,short.removeprefix("import Std\n").rstrip(),"/- 第一册定义。恰有一项满足条件。 -/\n"+exact+"\n\nend Logos"]
    meta={}
    for name,comment in STAGES:
        f=SOURCE/(name+".lean")
        code=f.read_text("utf8")
        raw=re.sub(r"\A(?:import [^\n]+\n)+","",code)
        if code==raw or re.search(r"^import ",raw,re.M): raise ValueError(name)
        meta[name]={"sha256":sha256(f.read_bytes()).hexdigest(),
                    "theorems":len(re.findall(r"^theorem ",raw,re.M))}
        parts.append("/- "+comment+"\n原文件　认出基督/Basis/"+name+".lean -/\n"+raw.rstrip())
    parts.append(END.strip())
    return "\n\n".join(parts)+"\n",meta

def replay(code):
    """Replay only the standalone file, without an existing project cache.
    Name this single module Basis so the unmodified volume V checker can import it.
    """
    checker=ROOT/"认出基督/checks/Replay.lean"
    config=ROOT/"lean-toolchain"
    with tempfile.TemporaryDirectory(prefix="guide-check-") as td:
        d=Path(td)
        (d/"Basis.lean").write_bytes(code)
        (d/"Replay.lean").write_bytes(checker.read_bytes())
        (d/"lean-toolchain").write_bytes(config.read_bytes())
        def run(*args):
            r=subprocess.run(["lean",*args],cwd=d,env=dict(os.environ,LEAN_PATH=str(d)),
                             stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
            out=r.stdout.decode("utf8","replace")
            if r.returncode or "sorryAx" in out:
                raise ValueError(out[-2600:])
            return out
        version=run("--version").strip()
        if "version "+config.read_text("utf8").strip().split(":v")[-1]+"," not in version:
            raise ValueError(version)
        output=run("-DwarningAsError=true","-o","Basis.olean","Basis.lean")
        if "Basis.Hope.World.samePrice" not in output:
            raise ValueError("Missing theorem export")
        log=run("--run","Replay.lean","whole")
    counters={k:int(v) for k,v in re.findall(r"^([A-Z_]+) (\d+)$",log,re.M)}
    if ("KERNEL_REPLAY PASSED" not in log or counters["PROJECT_MODULES"]!=1 or
        counters["NEW_LOGICAL_AXIOMS"]!=0 or not counters["REPLAYED_THEOREM_CONSTANTS"] or
        counters["REPLAYED_SAFE_CONSTANTS"]+counters["REPLAY_SKIPPED"]!=counters["PROJECT_CONSTANTS"]):
        raise ValueError(log)
    return dict(**counters,base=sorted(re.findall(r"^FOUNDATION (\S+)$",log,re.M)),
                version=version,checker=sha256(checker.read_bytes()).hexdigest())

def verify(write=False):
    code,meta=merge()
    if not write and BUNDLE.read_bytes()!=code.encode():
        raise ValueError("Refresh the proof bundle from its source files first")
    start=time.monotonic()
    kernel=replay(code.encode())
    if write:
        BUNDLE.parent.mkdir(parents=True,exist_ok=True)
        BUNDLE.write_bytes(code.encode())
    n=sum(row["theorems"] for row in meta.values())
    print("Standalone Lean PASS",len(meta),"modules,",n,"named project results,",kernel["REPLAYED_SAFE_CONSTANTS"],"safe declarations in",round(time.monotonic()-start,2),"s")
    return dict(bundle=sha256(BUNDLE.read_bytes()).hexdigest(),project_named=n,kernel=kernel,
                teaching_named=len(re.findall("^theorem ",SHORT.read_text("utf8"),re.M)),files=meta)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--write",action="store_true",help="regenerate from the project after checking")
    result=verify(p.parse_args().write)
    print(result["bundle"])
