"""Offline reproducibility, proof, dependency and deliberate-failure checks.

The default uses a fresh temporary Lean project containing no .olean files.
No file in the proof sources is regenerated during a verification.
"""
from __future__ import annotations
import argparse
from collections import Counter
import datetime as dt
import os
import platform
import re
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import time

import project
from project import ROOT, DATA, ensure, digest, read_json, write_json

VERIFY=ROOT/"verification"
FOUNDATIONS={"propext","Quot.sound","Classical.choice"}
CHECKS=("checks/Replay.lean","checks/Axioms.lean","checks/Chapters.lean","checks/Trace.lean")
MARKERS=("lean-toolchain","lakefile.toml","lake-manifest.json")
REJECT=[
    ("把应当彼此相爱的条件句误读为已经领受","Experiment.legal false false true = false"),
    ("领受并承认先爱却拒绝 D03 的结论","Experiment.legal true true false = true"),
    ("把未排除互相冲突条件的 128 种设置都算进联合检验","Experiment.settings.length = 128"),
    ("事前机会相等就声称等分在完全揭示后仍能使线性收益最高","Contingent.payoff Finite.pair Finite.pair (Water.matrix 2 0) Water.follow id ≤ Contingent.payoff Finite.pair Finite.pair (Water.matrix 2 0) Water.equal id"),
    ("把三十一个主题误报成三十二个","Creed.topics.length = 32"),
    ("把九项检查的全部纸面组合都说成可能","2^7 * Combinations.ends.length = 512"),
    ("安息日已复生却在较晚的探墓日之前仍未复生","[false,false] ∈ Combinations.ends"),
    ("把第三日的含首日计数错写成从受死日加三","Articles.dates.visit = Articles.sample.died + 3"),
    ("声称精读解释一旦全部启用就没有开放项","(Selections.remaining Selections.all).length = 0"),
    ("混淆已经联合判定与额外解释","Selections.fixedAt Selections.logicOnly \"T01\" = true"),
    ("把 8 种完整答案组合篡改为 7 种","Refinement.options.length = 7"),
    ("声称五条就能完成指定的去重修订","Repair.removed.length = 5"),
    ("把反事实检验错看成只改事件本身","Counterfactual.install Counterfactual.basic 2 = none"),
    ("漏掉最终支配权对不再死的联动","Counterfactual.install ⟨false,false,false,true⟩ 709 = none"),
    ("差额只有三百却把中间宗族改作八千二百","Numbers.n084.value + 8200 + Numbers.n086.value = Numbers.n087.value"),
    ("两份归回名单重叠人数少于共同总数允许的下限","Numbers.returnEzraCount + Numbers.returnNehCount ≤ Numbers.n137.value + 18546"),
    ("声称允许各差四百九十九就能同时解释铜海的两个容量","Reconciliation.radius Numbers.n129.value Numbers.n130.value ≤ 499"),
    ("把利未宗族之和强行改为记载的总数","(22300 : Nat) = 22000"),
    ("删掉保真的前提后仍声称必然复活","valid (assumptions (R10.premises.eraseIdx 1) R10.goal) = true"),
    ("只凭空墓记录断定复活","valid (assumptions R09.premises R09.goal) = true"),
    ("把合节内的编号再占用一次","Codex.follows [⟨1,2,true⟩,⟨2,2,true⟩] 1 3 = true"),
    ("把条件句擅改成无条件断言","valid (assumptions [(.arrow (.atom 0) (.atom 1))] (.atom 1)) = true"),
    ("把正文数词的数值擅改一岁","Numeral.valid { Numbers.n001 with value := 131 } = true"),
    ("把不同字句申报为同一章的相同原文",'("独生" : String) = "受造"'),
    ("未满足共同分母与阈值却宣称通过换位检验","Equivalence.precision Finite.pair 1 * 1 < 6"),
    ("把起点误认作它的第一幅像","Triangle.equalTest .point (.reflect .point) = true"),
    ("把交替换位两步后的返回量写成零","Reflection.back Finite.pair Flow.alternating false = 0"),
    ("强行把最后报信与彼得同一次行程排成循环","Morning.admitReading { Morning.exampleA with lastMessage := true } = 1"),
    ("把两个不等可能的位置误报为同时适合线性和截断评价","Prudence.score Finite.pair Veil.hint Veil.focus (Prudence.cap 1) ≥ 10"),
    ("把 33 位二进制答案误当作足够区分所有撤下四项后的组合","(2:Nat)^33 ≥ 12884901888"),
    ("把五条最小推导路径误当作四条","(Support.rows Antecedents.trial.yes).length = 4"),
    ("把身份互换后的自利当成同等关切","Subject.twoLevels (X := Bool) 1 0 false false = Subject.twoLevels 1 0 false true"),
    ("把马太的天快亮改作日出仍要求原句核对通过",'Passages.morning.all (fun x => Passages.verify { x with phrase := "日出" }) = true'),
]


def write(p,txt):
    p.write_text(txt,encoding="utf-8",newline="\n")


def report(msg):
    print(msg,flush=True)


def manifest():
    paths=project.sources()+[ROOT/t for t in CHECKS+MARKERS]
    paths+=sorted((DATA/"论证").glob("*.txt"))
    paths+=[DATA/"共同指称.txt",DATA/"清晨对读.txt",DATA/"精读.txt",DATA/"信经导读.txt",DATA/"教义检验.txt",*sorted(DATA.glob("*.zip"))]
    paths+=[ROOT/"tools"/(n+".py") for n in ("corpus","arguments","arithmetic","joint","edition","morning","focus","directory","supports","layers","articles","project","verify")]
    return {p.relative_to(ROOT).as_posix():digest(p) for p in paths}


def call(where,argv,log,*,body=None,allow_errors=False,timeout=420):
    now=time.monotonic()
    p=subprocess.run(argv,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,cwd=where,
        input=body.encode("utf8") if body is not None else None,timeout=timeout,env={**os.environ,"NO_COLOR":"1"})
    out=p.stdout.decode("utf-8",errors="replace").replace("\r\n","\n")
    write(VERIFY/log,out)
    elapsed=round(time.monotonic()-now,2)
    if not allow_errors and (p.returncode!=0 or "error:" in out.lower() or "warning:" in out.lower()):
        report(out[:2200])
        raise RuntimeError("Command failed. See verification/"+log)
    return p.returncode,out,elapsed


def axioms(out,idx):
    rows={}
    for line in out.splitlines():
        if not line.strip():continue
        match=re.fullmatch(r"'([^']+)' (?:depends on axioms: \[(.*)\]|does not depend on any axioms)",line)
        ensure(match is not None,"Unexpected axiom report: "+line)
        name=match[1]
        ensure(name not in rows,name+" was checked twice")
        deps=[] if not match[2] else [s.strip() for s in match[2].split(",")]
        ensure(not set(deps)-FOUNDATIONS,"Unapproved axiom: "+line)
        rows[name]=deps
    ensure(set(rows)=={t["name"] for t in idx},"Missing or extraneous #print axioms lines")
    return rows


def replay(out,modules,idx):
    nums={k:int(v) for k,v in re.findall(r"^([A-Z_]+) (\d+)$",out,re.M)}
    ensure(out.strip().endswith("KERNEL_REPLAY PASSED") and nums.get("NEW_LOGICAL_AXIOMS")==0,
           "Kernel pass failed")
    ensure(nums["PROJECT_MODULES"]==modules and nums["REPLAYED_THEOREM_CONSTANTS"]>=len(idx),
           "Unexpected module/theorem count")
    ensure(nums["REPLAYED_SAFE_CONSTANTS"]+nums["REPLAY_SKIPPED"]==nums["PROJECT_CONSTANTS"],
           "Mismatched declaration count")
    ensure(set(re.findall(r"^FOUNDATION (.+)$",out,re.M))<=FOUNDATIONS,"Unexpected kernel foundation")
    return nums


def trace_index(where,idx):
    records=project.read_json(where/".lake/trace.json")
    names={t["name"]:t["module"] for t in idx}
    # Only named statements and structure fields are published. Two automatically
    # produced eq_1 equations can occur in more than one importing module.
    types={}
    defs={}
    for n,module,statement,spec,body,fields in records:
        if n in names or statement or fields:
            ensure(n not in types,"Duplicate public name "+n)
            types[n]=(module,statement,spec,body,fields)
        if fields:
            defs[n]=fields
    def short(k):
        return k.removeprefix("Logos.")
    def picked(references,pool):
        return sorted({short(k) for k in references if k in pool})
    def spell(n):
        typ=types[n][1]
        ensure(typ and "⋯" not in typ and "�" not in typ,"Incomplete type "+n)
        return typ
    structs={}
    for n,fields in sorted(defs.items()):
        group=[n+"."+f for f in fields]
        refs={a for key in group for a in types[key][2]}-{n}
        structs[short(n)]=dict(module=types[n][0],fields=[[field,spell(n+"."+field)] for field in fields],
                              related=picked(refs,defs))
    graph={}
    for n,module in names.items():
        mod,_,spec,body,_=types[n]
        ensure(mod==module,"Statement origin changed: "+n)
        graph[short(n)]=dict(statement=spell(n),uses=picked(body,names),structures=picked(spec,defs))
    ensure(set(graph["Creed.together"]["uses"]) >= {"Articles.article%02d"%i for i in range(1,32)},
           "The 31 individual lemmas should directly occur in the joint proof")
    for t,field in (("Articles.article17","ByVisit"),("Union.integrated","Checks"),
                    ("Account.integrated","Received"),("Concordance.actions","Joined")):
        ensure(field in graph[t]["statement"],"Missing condition "+t)
    return dict(graph=graph,structures=structs)


def deliberately_wrong(where):
    lines=["import Logos","open Logos Logos.Joint Logos.Logic Logos.Readings"]
    lines.extend("example : "+goal+" := by decide" for _,goal in REJECT)
    src="\n".join(lines)+"\n"
    write(VERIFY/"negative-input.txt",src)
    rc,out,sec=call(where,["lake","env","lean","--stdin"],"negative-expected.log",body=src,allow_errors=True)
    ids=[int(a) for a in re.findall(r"<stdin>:(\d+):\d+: error: tactic 'decide' proved that the proposition",out)]
    ensure(rc!=0 and ids==list(range(3,3+len(REJECT))) and out.count("is false")==len(REJECT)
           and out.count("error:")==len(REJECT),"A negative control was not rejected for the intended reason")
    return sec


def run(where,mode):
    began=dt.datetime.now().astimezone()
    timer=time.monotonic()
    env={}
    timings={}
    _,version,_=call(where,["lean","--version"],"lean-version.log")
    expected=(ROOT/"lean-toolchain").read_text(encoding="utf-8").strip().rsplit(":v",1)[1]
    ensure("version "+expected+"," in version,"Need pinned Lean "+expected)
    env["Lean"]=version.strip()
    env["Python"]=platform.python_version()
    env["OS"]=platform.system()+" "+platform.machine()
    report("[1/7] Decoding three formats and regenerating certificates in memory")
    initial=manifest()
    ins=project.Inputs()
    regenerated=ins.sync()
    stats=ins.counts()
    idx,mods=project.library()
    project.audit_file(idx)
    ensure(len([t for t in idx if t["kind"]=="number"])==stats["comparisons"],"Numeric inventory")
    ensure(len([t for t in idx if t["kind"]=="argument"])==stats["cases"],"Argument inventory")
    timings["decode"]=round(time.monotonic()-timer,2)
    report(f"[2/7] Building {len(mods)} modules with Lean {expected} ({mode})")
    _,_,timings["build"]=call(where,["lake","build"],"lake-build.log")
    report("[3/7] Checking 1,189 independent chapter alignments and interval layouts")
    _,_,timings["chapters"]=call(where,["lake","env","lean","-j","1",CHECKS[2]],"chapters.log")
    report(f"[4/7] Collecting dependencies of {len(idx)} named theorems")
    _,out,timings["dependencies"]=call(where,["lake","env","lean",CHECKS[1]],"axioms.log")
    deps=axioms(out,idx)
    _,out,timings["index"]=call(where,["lake","env","lean",CHECKS[3]],"trace.log")
    ensure(re.fullmatch(r"INDEX [0-9]+",out.strip()),"Unexpected trace log")
    trace=trace_index(where,idx)
    report("[5/7] Replaying safe declarations into an Init + Std environment")
    _,out,timings["replay"]=call(where,["lake","env","lean","--run",CHECKS[0]],"kernel.log")
    checked=replay(out,len(mods),idx)
    report(f"[6/7] Confirming rejection of {len(REJECT)} deliberately false statements")
    timings["negative"]=deliberately_wrong(where)
    report("[7/7] Checking that proof inputs have not changed during verification")
    ensure(manifest()==initial,"Proof inputs changed during the run")
    now=dt.datetime.now().astimezone()
    result=dict(status="PASS",started=began.isoformat(timespec="seconds"),finished=now.isoformat(timespec="seconds"),
        mode=mode,env=env,statistics=stats,modules=len(mods),theorems=len(idx),
        structures=len(trace["structures"]),direct_refs=sum(len(u["uses"]) for u in trace["graph"].values()),
        families=dict(Counter(t["kind"] for t in idx)),checks_generated=regenerated+1,kernel=checked,
        foundations=dict(Counter(", ".join(d) or "none" for d in deps.values())),
        rejected=[label for label,_ in REJECT],duration=round(time.monotonic()-timer,2),seconds=timings)
    write_json(VERIFY/"inputs.json",initial)
    write_json(VERIFY/"dependencies.json",deps)
    write_json(VERIFY/"trace.json",trace)
    write_json(VERIFY/"result.json",result)
    make_report(result)
    report("PASS  "+str(len(idx))+" named theorems. No added logical axioms. Details in verification/result.json.")


def make_report(r):
    s=r["statistics"]; k=r["kernel"]; t=s["text"]
    mode="从空构建目录重新编译" if r["mode"]=="fresh" else "在当前目录增量编译"
    lines=["# 本机复验通过","",
        f"完成于 {r['finished']}，{mode}。完整流程用时 {r['duration']} 秒。", "",
        r["env"]["Lean"]+"，Python "+r["env"]["Python"]+"。","",
        "| 检查对象 | 结果 |","|---|---|",
        f"| 来源 | 两个固定压缩包的 SHA-256 相符。重新生成的 {r['checks_generated']} 个输出文件与本地文本一致 |",
        f"| 经文 | {t['books']} 卷，{t['chapters']:,} 章，{t['records']:,} 条正文。三种格式规范化后差异为 {t['different']} |",
        f"| 清晨对读 | {s['morning_anchors']} 个片段在三个格式的规范化行内匹配。11 项选读法的 2048 种开关组合中，405 种相容 |",
           f"| 章节证书 | {t['chapters']:,} 份逐章正文等式与编号分区，均通过 |",
        f"| 形式库 | {r['modules']} 个模块，{r['theorems']} 条具名定理。其中一般定理和辅助引理 {r['families']['general']} 条 |",
        f"| 定理查阅 | 从 Lean 环境导出包含上下文的类型、{r['structures']} 组结构字段及证明项中 {r['direct_refs']} 对直接出现的具名定理引用 |",
        f"| 局部命题 | {s['proved']} 项可推导，{s['open']} 项有双向模型。{s['drop_tests']} 个逐条删前提反例，{s['active']} 项有前件成立的条件结论 |",
        f"| 联合模型 | {s['model_slots']} 个命题位置，{s['aliases']} 组共同指称。全开前提下有 {s['independent_answers']} 个开放答案可任意赋值 |",
        "| 修订 | 主论证保留 599 条，与 605 条有同一组模型。反事实检验另撤两条，597 条中保留复活实例的逻辑联系 |",
        "| 条件前件 | 两种情境共同覆盖全部 160 项。反事实改动有唯一最小解。四个语义加强选项都纳入证明 |",
        f"| 任意删减前提 | {s['support']['cores']} 组不可再删的推导前提，{s['support']['cuts']} 组最小删法。经类单独保留时 65 项必真，0 项必假，200 项开放 |",
        f"| 信经主题 | 31 条具体投影同一解释下同时成立，{s['doctrine_refs']} 次正文定位涉及 {s['doctrine_distinct']} 条正文。九项附加条件有 384 种可实现组合。整体涉及 {s['used_any']:,} 条正文 |",
        "| 合并检验 | 599 条主论证的任一赋值均可扩张为兼容 31 项的模型。采用精读并对齐所选语义后，每个固定的示例延迟有 8 × 4 × 2 = 64 种设置。两阶段用水模型另比较允许看完信号再分水的策略 |",
        f"| 精读 | 34 项，{s['focus_anchors']} 处原句片段。采用 18 项语义和 11 项附加解释后，有 235 项必真、27 项必假、3 项开放。精读属于可选模型 |",
        "| 原联合模型的答案组合 | 四处至少保留一处有 4,294,967,296 种，四处全撤有 12,884,901,888 种。最少分别需 32 位、34 位二进制回答 |",
        f"| 数字 | {s['tokens']} 处数词，{s['comparisons']} 项运算，包括 {s['by_result']['差异']} 项保留差异。每处另有条件分析，可查 Reconciliation 模块 |",
        f"| 内核重放 | {k['REPLAYED_SAFE_CONSTANTS']} 个安全声明，含 {k['REPLAYED_THEOREM_CONSTANTS']} 个定理常量。新增逻辑公理为 0 |",
        f"| 反向测试 | {len(r['rejected'])} 个故意错误的断言均因命题为假被拒绝 |","",
        "## 具名定理所依赖的 Lean 基础",""]
    for g,n in r["foundations"].items():
        key="不使用公理" if g=="none" else "\x60"+g+"\x60"
        lines.append("- "+key+f"（{n} 条）")
    lines+=["", "## 故意送入的错例","",*["- "+x for x in r["rejected"]],"",
            "## 检查边界","",
            "具名定理包括脚本生成的经文与数字证书。编译器生成的其他定理常量没有加到具名数里。逐章检查在独立文件中执行。其成功日志通常为空。", "",
            f"重放采用同一版本的 Lean 内核。标准重放器跳过 {k['REPLAY_SKIPPED']} 个不参与逻辑的非安全或部分计算声明，其中包括自动生成的递归执行辅助项。所有定理常量都在重放后的环境中找到，依赖集合逐一受检。", "",
            "未新增逻辑公理并不免除定理的条件。自然语言到命题的解释、数词边界、对现实历史的认定以及文本解码仍须人审。校验摘要用于识别本次输入，不是独立机构的签名。","",
            "原始结果可在 [内核日志](kernel.log)、[具名定理公理清单](axioms.log)、[预期拒绝日志](negative-expected.log) 和 [输入摘要](inputs.json) 查阅。"]
    write(VERIFY/"本机复验.md","\n".join(lines)+"\n")


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--incremental",action="store_true",help="Use the current .lake cache")
    args=parser.parse_args()
    VERIFY.mkdir(exist_ok=True)
    write_json(VERIFY/"result.json",{"status":"RUNNING"})
    write(VERIFY/"本机复验.md","# 正在复验\n")
    try:
        if args.incremental:
            run(ROOT,"incremental")
        else:
            with tempfile.TemporaryDirectory(prefix="logos-") as tmp:
                fresh=Path(tmp)
                for src in project.sources()+[ROOT/t for t in CHECKS+MARKERS]:
                    dst=fresh/src.relative_to(ROOT)
                    dst.parent.mkdir(parents=True,exist_ok=True)
                    shutil.copy2(src,dst)
                    ensure(digest(src)==digest(dst),"Copy mismatch "+src.name)
                run(fresh,"fresh")
    except Exception as exc:
        write_json(VERIFY/"result.json",{"status":"FAIL","message":str(exc)})
        write(VERIFY/"本机复验.md","# 复验未通过\n\n"+str(exc)+"\n")
        raise


if __name__=="__main__":
    main()
