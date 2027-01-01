"""Fresh Lean 4 verification of volume V, including its actual dependencies.
Only Python 3.10+ and the local Lean/Lake toolchain. No network."""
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
import crosscheck

ROOT = Path(__file__).resolve().parents[1]
PARENT = ROOT.parent
VER = ROOT/"verification"
MARKERS = ["lake-manifest.json", "lean-toolchain", "lakefile.toml"]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
OLDER = PARENT/"少量公理与教义"
CONTROL = [
    ("同一个编号和自身不同","(0 : Nat) ≠ 0"),
    ("漏掉旧表的一个直接目标","old.length = 21"),
    ("误算旧表的其余目标","rest.length = 10"),
    ("分表漏算一项","keys.length = 117"),
    ("首版删三项仍足够","Saving.selected.length = 115"),
    ("新表少算一项","Weaker.plan.length = 107"),
    ("错把单列受生又保留了","Key.son ∈ Weaker.plan"),
    ("把不重叠当作必需","Key.exclusive ∈ Weaker.plan"),
    ("少算联合条件","SmallPrice.core.length = 112"),
    ("联合清单多算一项","SmallPrice.offered.length = 125"),
    ("把 22 个独立开关下的数目减一","(2:Nat)^22 = 4194303"),
    ("经文中把译者补字当作了原句","Letters.has Letters.a7 \"受膏者\" = true"),
    ("把使徒行传的跨文路线记成三项","Reading.left.length = 3"),
    ("两条路线共有三项","Reading.shared.length = 3"),
    ("算重了两条路线的公共部分","Reading.all.length = 9"),
    ("希伯来书的路线同样仅需四项","Reading.right.length = 4"),
    ("只需五项就可认定实际任命","Commission.entries.length = 5"),
    ("漏掉合在一起的一项","Reading.left.length + Commission.entries.length = 9"),
    ("把对照引文说成没有明确称号","Letters.direct Check.priest = false"),
    ("把间接证据当作明文称号","Letters.direct Letters.speech = true"),
    ("合并两条约翰的记载","Letters.normal Clues.quote = Letters.normal Clues.again"),
    ("漏了约翰的回指","Voice.steps.length = 2"),
    ("错把三个特征当完全相同的两个","Warrant.axes.length = 2"),
    ("少算侧面的核实","Warrant.all.length = 13"),
    ("少算一项王职联系","Thrones.edges.length = 3"),
    ("漏算一项时间条件","Duration.list.length = 6"),
    ("把日历涉及的细目漏掉一项","Calendar.slice.length = 10"),
    ("少算一个允许的真假组合","(2:Nat)^12 - 1 = 4094"),
    ("两处引用的文字线索并不相同","Clues.echo = false"),
    ("三段引语在后一处未出现","Clues.bank = false"),
    ("把‘膏’字本身当成耶稣特有","Letters.has Control.cyrus \"所膏\" = false"),
    ("误把共同创造保留在 107 项里","Key.jointWork ∈ Plain.plan"),
    ("全部 31 题的细项数少记一条","Plain.plan.length = 106"),
    ("误把前 22 题的沿用清单算作 93 项","Previous.budget.length = 93"),
    ("漏了升天与长存的区别","Short.menu.length = 89"),
    ("误以为第三日时限仍不可少","Key.afterThird ∈ Short.menu"),
    ("把反向审计的一项额外要求当作原题内容","Refund.num .extra = 39"),
    ("把文中所述与实际日期混为一谈","Passion.bill.length = Passion.Split.list.length"),
    ("误把篇章次序版多收一项","Passion.Split.list.length = 82"),
    ("漏收一项独立代价","Passion.Split.due.length = 32"),
    ("把 31 题真值限制算成 96 行核心表","(97:Nat)*2^24 = 1610612736"),
    ("把第 28 题的一条替代路线当成较长路线","Focus.second.length > (Focus.route .t28).length"),
    ("七个身份联系漏列一处","Seven.options.length = 6"),
    ("混淆两种王职要求","(Seven.first .eighteen).length = 3"),
    ("把两首都接上的账单少列一项","(Mixed.bill .both).length = 111"),
    ("误将篇章版含 A0 与主称权柄的账单写作 85","Folio.cost true .eighteen = 85"),
    ("漏列一条推理规则","Evidence.laws.length = 18"),
    ("误称有六个行动特征","Grouping.changeP.length = 6"),
    ("漏算一处未写明的特点","Grouping.absent.length = 6"),
    ("把对照中的耶稣受膏当作隐含","Letters.has Comparisons.speech \"膏拿撒勒人耶稣\" = false"),
    ("三职选段混入了膏字","Triptych.ministry.any (fun s => Letters.has s \"膏\") = true"),
    ("三职合计多算一个重复的生命条件","Threefold.tests.length = 14"),
    ("把三项使命转述当作两项","Ties.tasks.length = 2"),
    ("明确记录指称关系后仍只列 13 项","Ties.bill.length = 13"),
    ("误以为 14 条逻辑子句就能列尽限制","Evidence.Min.core.length = 14"),
    ("把 31 题加三职的总价低估为 115","(Mixed.bill .eighteen).length + Supplement.five.length + 1 = 115"),
    ("旧定义把全部行动特征算成四个","Grouping.changeP.length = 4"),
    ("正向称号少收一个条件","Named.bareSet.length = 15"),
    ("忘了从符合条件到实际授称这一步","Named.allSet.length = Applied.entries.length"),
    ("个人适用记录只收十四项","Applied.needed.length = 14"),
    ("复用职分以后漏了一条","TenMore.all.length = 9"),
    ("收窄版仍用两个孩子相同这一条","Key.sameChild ∈ CloseRead.menu"),
    ("收窄版仍用从父发出的唯一性","Key.justOne ∈ CloseRead.menu"),
    ("收窄版 22 题多收了一个条件","CloseRead.menu.length = 89"),
    ("只算了十七项可省的额外承诺","CloseRead.restore.length = 17"),
    ("收窄版多算一项额外要求","CloseRead.num .extra = 23"),
    ("错把排除其他候选人直接算作有一位","Appointment.nine.length = Appointment.tests.length"),
    ("没数第七个履历条件","Appointment.seven.length = 6"),
    ("忽略西面最后去世的条件","Simeon.Query.death ∉ Simeon.list"),
    ("以为前九项里包含了保证","Simeon.Query.assurance ∈ Simeon.first"),
    ("误以为路加原句写明见耶稣","Letters.has TextTests.saying \"耶稣\" = true"),
    ("否认同一章更早有过称号","Letters.has TextTests.givenTitle \"基督\" = false"),
    ("错把六十二个七后的受膏者写成没有被剪除","Letters.has TextTests.cut \"受膏者必被剪除\" = false"),
    ("确认所罗门继位的字面线索未出现","Letters.has Rivals.father \"所罗门坐他父亲大卫的位\" = false"),
    ("忘了西面两题的条件冲突","3 * 2 ^ Simeon.first.length = 2048"),
    ("把新五项方向加成四项","JointWitness.more.length = 4"),
    ("把存在重复计了一次","(Canon.Existence.includeA0 JointWitness.order).length = 95"),
    ("漏算 31 题其中一项","JointWitness.All31.order.length = 111"),
    ("重收本已付过的主称条件","(CompleteWork.bill true).length = 120"),
    ("把存在也当成清单中的普通条件","(CompleteWork.bill false).length = 102"),
    ("直读仍要另列交付的连接","Key.toCross ∈ DirectText.menu"),
    ("把四幕次序当作由原题推出","DirectText.mark .later = .contained"),
    ("四幕同一人还要另付","DirectText.mark .sameVictim = .extra"),
    ("漏算一组附加费用","DirectText.extras.length = 16"),
    ("把六项分开后只要八十四项","DirectText.Details.plan.length = 84"),
    ("三项不同的条件写成两项","Role.extras.length = 23"),
    ("更弱的一表和起点读法收一样多附加要求","Role.fewer.length = 24"),
    ("固定一百项仍指定了道受生","Key.son ∈ Role.fixed"),
    ("换成直接受生后还要起点的限制","Key.sonAlone ∈ Role.otherMenu"),
    ("候选菜单省掉了父与灵有别","decide (Key.sourceSpirit ∈ Role.menu) = false"),
    ("漏算匿名规则下阳性的一项","Anonymous.bill.length = 10"),
    ("把旧王菜单少记一项","Anointed.menu.length = 15"),
    ("大卫不计油仍须十二项","(Anointed.route false .david).length = 12"),
    ("计油仍能少交一项","(Anointed.route true .saul).length = 11"),
    ("把神所膏的塞鲁士读成与路加同一短语","RoyalText.cyrusGreek.map RoyalText.lower = RoyalText.saulGreek"),
    ("把原文大小写不同当作没有同词","RoyalText.lukeGreek.map RoyalText.lower ≠ RoyalText.saulGreek"),
    ("把六问七步记成六步","SixCases.edges.length = 6"),
    ("把加灵的第三步指向旧王","SixCases.head .s2 = .both"),
    ("把第一条路写成加王位再加灵","SixCases.earlier = SixCases.middle"),
    ("唯一判断遗漏一项","SixCases.total.length = 14"),
    ("误认为找到时重述了包布","Letters.has Shepherds.found \"包着布\" = true"),
    ("报信句直接写出了耶稣的名字","Letters.has Shepherds.title \"耶稣\" = true"),
    ("取名句直接写出了称号","Letters.has Shepherds.eighth \"基督\" = true"),
    ("漏掉老先知假托的提示","Letters.has Shepherds.warning \"诓哄他\" = false"),
    ("把取名判断算作消息来源","Bethlehem.Test.naming ∈ Bethlehem.source"),
    ("只凭字面也能拿到知识担保","Bethlehem.Test.knowledge ∈ Bethlehem.wordAndName"),
    ("直接见证还需要王位条件","Bethlehem.Entry.time .king ∈ Bethlehem.withName"),
    ("王位路线要先接受称号的指代","Bethlehem.Entry.record .naming ∈ Bethlehem.byOffice"),
    ("把从后面续位当作不必查登记","decide (Bethlehem.Entry.identify ∈ Bethlehem.byLife) = false"),
    ("把传递中人名和内容都拆开仍只算十二项","Bethlehem.Components.order.length = 12"),
    ("把确认消息与确认对象的选择合并了一格","Bethlehem.table.length = 21"),
    ("两册合算时再付一次存在","Christmas.branch.length = 12"),
    ("三份记载的检查总数少了两项","Replies.pool.length = 29"),
    ("把本人两份答复按两位说话者重复收钱","Replies.page.length = 22"),
    ("把两份答复共同的判断少算一个","Replies.shared.length = 2"),
    ("仅查文字也要交事件发生","Replies.Step.atPlace .well .event ∈ Replies.reading .well"),
    ("只为核实说过就假定自知无误","Replies.Step.discerning ∈ Replies.history .court"),
    ("省略公会的论题，还能算原路线","decide (Replies.Step.atPlace .court .link ∈ Replies.route .court) = false"),
    ("自述问答须先假定牧羊人报信","(Replies.self .well).any (fun k => match k with | .inl .commission => true | _ => false) = true"),
    ("把身份真值和全部答案组合都当成允许","2^Bethlehem.Components.order.length*2-1 = 32768"),
    ("把妇人的问题误作肯定","Letters.has ReplyTexts.asks \"莫非这就是基督吗\" = false"),
    ("把井边回答中的他改成了基督","Letters.has ReplyTexts.respond \"基督\" = true"),
    ("把问句和答句视作同一句","Letters.has ReplyTexts.answer \"基督\" = true"),
    ("把译者括号里的字计入原词","Letters.has ReplyTexts.pretend \"我是基督\" = true"),
    ("说讨饭者的两个词必和公会的不同","ReplyTexts.forms[2]! ≠ ReplyTexts.forms[1]!"),
    ("把路加的第二个问题当原来那个问题","Letters.has ReplyTexts.sonQuestion \"基督\" = true"),
    ("漏算一对能切断三条路线的检查","Bethlehem.direct.length * Replies.shared.length = 35"),
    ("漏算一组三项组合","Bethlehem.direct.length * (Replies.localSteps .well).length * (Replies.localSteps .court).length = 767"),
    ("混淆在场和受生者在场","Rooted.mark .presence = .extra"),
    ("漏收一项不可少的额外承诺","Rooted.extras.length = 11"),
    ("把再临日期重算入新表","Key.arrive ∈ Rooted.menu"),
    ("删去一项仍误计新表","Rooted.menu.length = 82"),
    ("保留再临不早于升天却不增加代价","Rooted.chronological.length = 83"),
    ("旧表中只留下七十六项固定不变","Rooted.givenOld.length = 76"),
    ("少数一个能变动的旧表要求","Rooted.varies.length = 8"),
    ("把信息的五项检查写作四项","Sight.rules.length = 4"),
    ("将预先规定的四项按三项计","Sight.Table.checks.length = 3"),
    ("混淆被委托与曾发生","Bethlehem.Test.commission ∈ Outcomes.Pair.eight"),
    ("漏数两条路合用的历史检查","(Outcomes.Pair.lower .well).length = 16"),
    ("把约翰所说记号误作称号","Letters.has Jordan.Text.signal \"基督\" = true"),
    ("认为如火的舌头明说了火洗","Letters.has Jordan.Text.tongues \"施洗\" = true"),
    ("把伯大尼的直接更正错归给叙述者","Letters.has Outcomes.Text.plainly \"耶稣\" = false"),
    ("把求问时辰当作事先报出时辰","Letters.has Outcomes.Text.yourSon \"未时\" = true"),
    ("漏计一项使命连接","Jordan.items.length = 16"),
    ("错将第 20 题设为最短一路所需的传递","Jordan.Test.divide ∈ Jordan.road0"),
    ("第一条路线缺少从职责到称号的判准","Jordan.Test.title ∉ Jordan.road0"),
    ("漏掉经第三处接回来的路线","Jordan.ways.length = 6"),
    ("把如火焰当成河边路线不可少","Jordan.Test.fireReading ∈ Jordan.road3"),
    ("三项各七成就保证重叠超过三成","3 < Weight.least 10 [7,7,7]"),
    ("误把三项八成的最少重叠当作五成","Weight.least 10 [8,8,8] = 5"),
    ("假设每列都可误却认为整体一定不误","Weight.most 10 [2,2,2] = 0"),
    ("把第 5 题当成另交费的一题","Rooted.Local.targets.length = 22"),
    ("少算一个同时保护两题的条件","Rooted.Local.shared.length = 31"),
    ("少计一个需要单独选择的问题","Rooted.Local.principal.length = 15"),
    ("原表第 20 题不需借两人有别","Key.different ∉ Rooted.Local.route .t20"),
    ("两人有别时仍强制预设恩赐不同","Key.different ∈ Rooted.Local.limited true true .t20"),
    ("把情境非空用作共享荣耀的证明","Key.formerGlory ∉ Rooted.Local.limited true true .t06"),
    ("已给两个不同的人仍只有 16 题不可省","(Rooted.Local.core true).length = 16"),
    ("误以为第 16 题已经要求断气事件","Key.death ∈ Rooted.Local.route .t16"),
    ("中保必须先给只许两种本性","Key.twoKinds ∈ Rooted.Local.route .t14"),
    ("误说第 28 题需要第一人与另一人恩赐不同","Key.different ∈ Rooted.Local.route .t28"),
    ("把新版清单仍算作 83 项","Screen.menu.length = 83"),
    ("把日期偷偷算进原题","Key.arrive ∈ Screen.menu"),
    ("保留已撤回的零级取人性要求","Key.embodied ∈ Screen.menu"),
    ("把辨认受生者的一项当作已有答案","Screen.mark .sonAlone = Audit.Relation.contained"),
    ("漏算两条依赖其他条件的项目","Screen.num .context = 1"),
    ("把第 05 题认人仍说成五项","(Screen.ByQuestion.route .t05).length = 5"),
    ("第 07 题必须先说受生者都是道","Key.onlySon ∈ Screen.ByQuestion.route .t07"),
    ("把第 12 题原来的 8 项直接沿用","(Screen.ByQuestion.route .t12).length = 8"),
    ("漏掉中保所需的有限检验","Key.sonAlone ∉ Screen.ByQuestion.route .t14"),
    ("把案卷错算成 47 项","Paired.everything.length = 47"),
    ("少收一项仍有三路备用","Paired.thirty.length = 29"),
    ("把完成托付和获准回答并作一步","Seal.stages.length = 14"),
    ("省掉正式授职的效力","Deed.steps.length = 7"),
    ("两种结尾不扣重叠","(2:Nat)^8+2^2 = 259"),
    ("误算授职方案为 29 项","(Deed.originRoute .well).length = 29"),
    ("把判决结果当受审者先知的净风险","Court.margin ⟨5,3,5,2⟩ = 5"),
    ("误把相等边界当作严格超过","(3:Nat)+2 < 5"),
    ("把选择路线错算成 12 项","(Correction.lines .court).length = 12"),
    ("把辨别路线的九项算作八项","Correction.inputs.length = 8"),
    ("把删句规则误说成只有三项","Correction.rules.length = 3"),
    ("把单独指认与整组相加算重","Screen.menu.length+(Correction.lines .well).length+1 = 105"),
    ("再来小表误数成十一项","Hope.list.length = 11"),
    ("只核对旨意和凭据就必须加入子的同一本体","Hope.Step.oneSon ∈ Hope.needed .promise"),
    ("只问兑现就必须加上亲自相见","Hope.Step.meeting ∈ Hope.needed .rescue"),
    ("把人间相见少数一项","(Hope.needed .encounter).length = 8"),
    ("把将来相见误算为十项","(Hope.needed .later).length = 10"),
    ("只问将来相见也需要长存","Hope.Step.life ∈ Hope.needed .later"),
    ("完整结论不用核对今天","Hope.Step.pending ∉ Hope.needed .victory"),
    ("原表只剩八十项","Hope.History.remaining.length = 80"),
    ("保留了直接许诺","Key.returnPledge ∈ Hope.History.remaining"),
    ("保留了另一个直接显现条件","Key.arrive ∈ Hope.History.remaining"),
    ("删旧表后还有第 83 项","Key.guest ∈ Hope.History.remaining"),
    ("八项中需要单独给出人群存在","Key.given ∈ Hope.Footing.baseKeys"),
    ("升天者另加两项","Hope.Footing.going.length = 10"),
    ("在位清单只需十三项","Hope.Footing.seated.length = 13"),
    ("两条任务重算一项","Hope.Name.sharedKeys.length = 14"),
    ("给两条任务加上再来保证","Key.returnPledge ∈ Hope.Name.sharedKeys"),
    ("把括号里的圣当成原有字样","Letters.has Hope.Text.wait \"圣灵\" = true"),
    ("把第二次显现错归给约翰的祷告","Letters.has Hope.Text.seeGlory \"第二次显现\" = true"),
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
    return [ROOT/"Basis.lean",*sorted((ROOT/"Basis").glob("*.lean"))]


def dependencies():
    queue=["Basis"]
    seen={}
    while queue:
        mod=queue.pop()
        if mod in seen or mod=="Std":
            continue
        package = mod.split(".")[0]
        path={"Basis":ROOT,"Canon":OLDER,"Logos":PARENT}[package]/(mod.replace(".","/")+".lean")
        seen[mod]=path
        queue+=re.findall(r"(?m)^import (\S+)",path.read_text("utf8"))
    ensure(set(srcs())=={p for k,p in seen.items() if k.startswith("Basis")},"unimported source module")
    return sorted(p for k,p in seen.items() if not k.startswith("Basis"))


def manifest():
    local=srcs()+[ROOT/f for f in MARKERS]+[ROOT/"checks"/(n+".lean") for n in
        ("Fields","Replay","Scan","Trace")]+[ROOT/"tools"/f for f in ("finite.py","crosscheck.py","verify.py")]
    old=dependencies()+[r/f for r in (OLDER,PARENT) for f in MARKERS]+[PARENT/"tools/corpus.py"]
    data=[PARENT/"data"/name for name in (
        "cmn-cu89s_usfm.zip","cmn-cu89s_vpl.zip","经文索引.tsv")]
    data+=sorted((ROOT/"docs").glob("*.txt"))
    return {"local":{p.relative_to(ROOT).as_posix():digest(p) for p in local},
        "older":{p.relative_to(PARENT).as_posix():digest(p) for p in old},
        "data":{p.relative_to(PARENT).as_posix():digest(p) for p in data}}


def declarations(paths):
    rows = {}
    for path in paths:
        source=path.read_text("utf8")
        # In addition to these source checks, the Lean environment is replayed.
        bad = re.search(r"\b(sorry|admit|unsafe|partial|native_decide|implemented_by|axiom|axioms|constant|opaque|extern)\b",
            re.sub(r"(?ms)/-.*?-/|--[^\n]*|^#print axioms [^\n]*","",source))
        ensure(not bad,(path,bad))
        for dep in re.findall(r"(?m)^import (\S+)",source):
            ensure(dep == "Std" or dep.startswith(("Basis.","Canon.","Logos.")),dep)
        stack = []
        for line,text in enumerate(source.splitlines(),1):
            if text.startswith("namespace "):
                stack.append(text.split()[1])
            elif re.fullmatch(r"(?:noncomputable )?section(?: \w+)?",text):
                stack.append("@"+text.split("section",1)[1].strip())
            elif text=="end" or text.startswith("end "):
                ensure(stack.pop().removeprefix("@")==text[3:].strip(),(path,line))
            elif text.startswith("theorem "):
                tag = text.split()[1]
                name = ".".join(x for x in stack+[tag] if not x.startswith("@"))
                ensure(name not in rows, name)
                rows[name] = {"path":path.relative_to(ROOT).as_posix(),"line":line,
                              "module":"Basis."+path.stem}
        ensure(not stack,path)
    ensure(rows,"Empty index")
    return rows


def checked_kernel(out, modules, theorems):
    values = {k:int(n) for k,n in re.findall(r"(?m)^([A-Z_]+) (\d+)$", out)}
    ensure(out.strip().endswith("KERNEL_REPLAY PASSED") and values["NEW_LOGICAL_AXIOMS"]==0,out[-800:])
    ensure(values["PROJECT_MODULES"]==modules and values["REPLAYED_THEOREM_CONSTANTS"]>=theorems,values)
    ensure(values["REPLAYED_SAFE_CONSTANTS"]+values["REPLAY_SKIPPED"]==values["PROJECT_CONSTANTS"],values)
    replayed=re.findall(r"(?m)^CHECKED_MODULE (\S+) (\d+) (\d+)$",out)
    ensure(len(set(m for m,n,t in replayed))==len(replayed)==modules,("replay groups",len(replayed),modules))
    ensure(sum(int(n) for m,n,t in replayed)==values["PROJECT_CONSTANTS"],values)
    beats=re.findall(r"(?m)^MODULE_HEARTBEATS (\S+) (\d+)$",out)
    ensure([m for m,n in beats]==[m for m,n,t in replayed],"Worker accounting incomplete")
    expected={"Basis" if p==ROOT/"Basis.lean" else "Basis."+p.stem for p in srcs()}
    if modules!=len(srcs()):
        for p in dependencies():
            rel=p.relative_to(OLDER if p.is_relative_to(OLDER) else PARENT)
            expected.add(".".join(rel.with_suffix("").parts))
    ensure(expected=={m for m,n,t in replayed},"Wrong closure")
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
    p = subprocess.run(args,cwd=work,env=env,timeout=5400,input=body.encode("utf8") if body else None,
                       stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    out = p.stdout.decode("utf8","replace").replace("\r\n","\n")
    save(VER/log,out)
    print(log,round(time.monotonic()-t,2),"s",flush=True)
    if allow:
        ensure(p.returncode!=0,log)
    else:
        ensure(p.returncode==0 and not re.search(r"(?mi)\b(warning|error):",out),(p.returncode,out[-2200:]))
    return out


def controls(work):
    hdr="import Basis\nopen Basis\nset_option maxHeartbeats 6000000\nset_option maxRecDepth 16000\n"
    first=hdr.count("\n")+1
    neg=hdr+"".join("example : "+k+" := by decide\n" for _,k in CONTROL)
    pos=hdr+"".join("example : ¬ ("+k+") := by decide\n" for _,k in CONTROL)
    save(VER/"negative-input.txt",neg)
    save(VER/"corrections.txt",pos)
    args=["lake","env","lean","--stdin"]
    bad=cmd(work,args,"negative-expected.log",body=neg,allow=True)
    ids=[int(i) for i in re.findall(r"<stdin>:(\d+):\d+: error: tactic 'decide' proved that the proposition",bad)]
    ensure(ids==list(range(first,len(CONTROL)+first)) and bad.count("is false")==len(CONTROL)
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
    for name,fragment in [
        ("Hope.exact","needed"),
        ("Hope.allButOne","finalDay"),
        ("Hope.History.noAppearance","Item.t19"),
        ("Hope.History.directAlias","returnPledge"),
        ("Hope.Footing.travel","Footing.going"),
        ("Hope.Footing.returns","Item.t08"),
        ("Hope.Name.together","Correction.rulesHold"),
        ("Hope.Name.price","27"),
        ("Hope.Work.cooperation","w.agreement"),
        ("Hope.World.samePrice","w.singleCase"),
        ("Screen.strict","Sonship.ten"),
        ("Screen.balance","Screen.limit"),
        ("Screen.bill","Screen.extras"),
        ("Screen.eight","Sonship.ten"),
        ("Screen.coverage","t05"),
        ("Screen.empty","bonus"),
        ("Screen.answer","withOthers"),
        ("Screen.ByQuestion.boundary","route"),
        ("Screen.ByQuestion.priceOfList","keysFor"),
        ("Screen.ByQuestion.totals","182"),
        ("Correction.criterion","delete"),
        ("Correction.compatible","obs j"),
        ("Correction.unchanged","retitle"),
        ("Correction.same","HEq f g"),
        ("Correction.aliasAtTrial","named"),
        ("Correction.joint","t07"),
        ("Correction.tight","96"),
        ("Correction.identifies","t03"),
        ("Court.exact","permits"),
        ("Court.sharp","z.mistake"),
        ("Court.noLimit","verdict"),
        ("Court.identical","HEq"),
        ("Paired.exact","grants"),
        ("Paired.resistance","active"),
        ("Paired.atLeast","30"),
        ("Seal.exact","compatible"),
        ("Seal.actsWithoutMessage","attestation"),
        ("Seal.bothValues","holdsHere"),
        ("Seal.alias","recognize"),
        ("Deed.ranks","possible"),
        ("Deed.outside","reachable"),
        ("Deed.roles","recognize"),
        ("Deed.examples","114"),
        ("Deed.realAlternative","Jordan"),
        ("Sonship.balance","assumptions"),
        ("Thrones.finish","answer"),("Support.exact","Founded"),("Voice.same_saying","returnTo"),
        ("Saving.exact","selected"),("Weaker.optimum","108"),("SmallPrice.withExistence","114"),
        ("Evidence.Min.optimal","15"),("Evidence.Min.tested","clean"),("NoAlias.disguise","background"),
        ("Plain.optimum","107"),("Evidence.realizable","sound"),("Supplement.completeCost","116"),
        ("Threefold.exact","tests"),("Ties.optimal","19"),("Grouping.minimum","7"),
        ("Reading.in_acts","acts"),("OpenWorld.outsider","listed"),("Duration.duration","alive"),
        ("Named.counted","Named.price"),("Appointment.unavoidable","singleton"),
        ("Simeon.original","christ"),("Simeon.cases4","crowd"),("Simeon.all","Simeon.result"),
        ("JointWitness.count","94"),("JointWitness.All31.count","113"),("CompleteWork.count","120"),
        ("CloseRead.answer","withRest"),("CloseRead.difference","restore"),("Freedom.complete","t21"),
        ("DirectText.extras_exact","fragment"),("Role.optimum","101"),("Role.hidden","goal"),
        ("Role.classification","detects"),("Role.strictlyWeaker","Plain"),("SixCases.criterion","later"),
        ("Bethlehem.existence","13"),("Bethlehem.noBlock","Full"),("Bethlehem.carry","clear"),
        ("Bethlehem.holdEverything","noTitle"),("Bethlehem.Components.count","15"),
        ("Shepherds.fromTestimony","aligns"),("Shepherds.notHistory","Full"),
        ("OpenOil.exactCondition","C → J"),("Christmas.cost22","96"),("Christmas.cost31","113"),
        ("LateCheck.comparisons","Role.otherMenu"),
        ("Bethlehem.Prescribe.complete12","exactTheory"),("Bethlehem.Prescribe.complete14","exactTheory"),
        ("Bethlehem.Prescribe.twist14","frozen"),("Bethlehem.Prescribe.anyPolicy","use"),
        ("Replies.exact","sufficient"),("Replies.fixed","HEq"),("Replies.policy","sufficient"),
        ("Replies.atLeastOnce","spoke"),("Replies.count","12"),("Replies.exactFault","fault"),
        ("Replies.independent","DirectText.extras"),("Replies.Combine.cost22","96"),
        ("Replies.Combine.cost31","113"),("Replies.Erase.noProof","neutral"),
        ("Replies.Erase.equivalent","discerning"),("ReplyTexts.conditional","Named.named"),
        ("Rooted.optimum","83"),
        ("Rooted.pattern","jurisdiction"),
        ("Rooted.answer","extra"),
        ("Rooted.inOrder","84"),
        ("Rooted.balance","fragment"),
        ("Rooted.coverage","t05"),
        ("Rooted.cost22","95"),
        ("Sight.hidden","audit"),
        ("Sight.Table.bothTests","named"),
        ("Sight.Table.uniform","same"),
        ("Sight.Finite.criterion","refutes"),
        ("Outcomes.complete","resists"),
        ("Outcomes.exactPair","two a"),
        ("Outcomes.Pair.bothPossible","disjoint"),
        ("Outcomes.Pair.frozen","matchAt"),
        ("Independence.noBorrow","self v"),
        ("Independence.noHelp","strengthened"),
        ("Jordan.positive","concludes"),
        ("Jordan.first","road0"),
        ("Jordan.allOrders","concludes"),
        ("Jordan.sameEvidence","HEq"),
        ("Jordan.totals","109"),
        ("Jordan.notConverse","necessary"),
        ("Jordan.price","ways"),
        ("Jordan.weakest","standard"),
        ("Jordan.withoutJudgement","8 ≤"),
        ("Weight.sharp","attainable"),
        ("Weight.recorded","sample"),
        ("Weight.observed","most"),
        ("Weight.cut","4 * a"),
        ("Rooted.Local.boundary","apart"),("Rooted.Local.exact","targets"),
        ("Rooted.Local.combination","union"),("Rooted.Local.priceOfList","keysFor"),
        ("Rooted.Local.completeChart","core"),("Rooted.Local.free","bonus"),
        ("Rooted.Local.everyOmitted","core"),("Rooted.Local.stated","bonus")]:
        ensure(fragment in trace["Basis."+name]["statement"],name)
    return dict(sorted(trace.items()))


def prepare(work,inputs):
    for root,base,group in ((ROOT,work,"local"),(PARENT,work.parent,"older")):
        for name in inputs[group]:
            if not (name.endswith(".lean") or Path(name).name in MARKERS):
                continue
            (base/name).parent.mkdir(exist_ok=True,parents=True)
            shutil.copyfile(root/name,base/name)
        ensure(not (base/".lake").exists(),base)


def verify(tmp):
    started=datetime.now().astimezone()
    start=time.monotonic()
    inputs=manifest()
    names=declarations(srcs())
    work=tmp/"basis"
    prepare(work,inputs)
    version=cmd(work,["lean","--version"],"lean-version.log").strip()
    need=(ROOT/"lean-toolchain").read_text("utf8").strip().split(":v")[-1]
    ensure("version "+need+"," in version,version)
    lean=["lake","env","lean"]
    print("[1/6] Building from clean source copies",flush=True)
    cmd(work,["lake","build","Basis"],"build.log")
    print("[2/6] Replaying this volume then the full project closure",flush=True)
    kernel=checked_kernel(cmd(work,lean+["--run","checks/Replay.lean"],
                              "kernel.log"),len(srcs()),len(names))
    whole=checked_kernel(cmd(work,lean+["--run","checks/Replay.lean","whole"],
                              "whole.log"),len(srcs())+len(dependencies()),len(names))
    print("[3/6] Checking the actual dependencies and statements",flush=True)
    ax="import Basis\n"+"".join("#print axioms "+n+"\n" for n in names)
    save(work/"checks/Axioms.lean",ax)
    save(VER/"audit-input.txt",ax)
    deps=audit(cmd(work,lean+["checks/Axioms.lean"],"axioms.log"),names)
    cmd(work,lean+["checks/Trace.lean"],"trace.log")
    trace=bundle(work,deps,names)
    print("[4/6] Data types, source text and full-corpus scan", flush=True)
    cmd(work,lean+["checks/Fields.lean"],"fields.log")
    fieldFile=work/"checks/fields.json"
    fields=json.loads(fieldFile.read_text("utf8"))
    ensure(len(fields)==47 and all(not row["proof"] for rows in fields.values() for row in rows), "proof-bearing data")
    save(ROOT/"checks/fields.json",fieldFile.read_text("utf8"))
    exports={"fields.json":digest(fieldFile)}
    scan=cmd(work,lean+["--run","checks/Scan.lean",str(PARENT/"data/经文索引.tsv")],"scan.tsv")
    sources=crosscheck.run(scan,trace)
    dump(VER/"references.json",sources)
    checks=crosscheck.examples()
    save(VER/"tables-input.txt",checks)
    cmd(work,lean+["-j1","--stdin"],"tables.log",body=checks)
    print("[5/6] Wrong statements and corrected controls",flush=True)
    controls(work)
    print("[6/6] Recomputing finite cases independently",flush=True)
    cases=finite.run()
    ensure(inputs==manifest(),"Input changed during verification")
    summary=dict(status="PASS",mode="fresh",started=started.isoformat(timespec="seconds"),
                 finished=datetime.now().astimezone().isoformat(timespec="seconds"),
                 seconds=round(time.monotonic()-start,2),lean=version,python=platform.python_version(),
                 modules=len(srcs()),imported=len(dependencies()),theorems=len(names),
                 kernel=kernel,whole=whole,exports=exports,
                 direct_refs=sum(len(row["uses"]) for row in trace.values()),
                 foundations=dict(Counter(", ".join(x) or "none" for x in deps.values())),
                 references=sources["counts"],fields={n:len(v) for n,v in fields.items()},
                 rejected=[s for s,_ in CONTROL],finite=cases)
    dump(VER/"inputs.json",inputs)
    dump(VER/"trace.json",trace)
    dump(VER/"result.json",summary)
    print("PASS",len(names),"named results,",summary["seconds"],"seconds.",flush=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.parse_args()
    VER.mkdir(exist_ok=True)
    dump(VER/"result.json",{"status":"RUNNING"})
    try:
        with tempfile.TemporaryDirectory(prefix="basis-") as td:
            verify(Path(td))
    except BaseException:
        dump(VER/"result.json",{"status":"FAILED"})
        raise


if __name__=="__main__":
    main()
