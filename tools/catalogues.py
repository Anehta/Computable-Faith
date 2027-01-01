"""Build the plain-text coverage register, reading guide and checked Lean type index."""
from collections import defaultdict
from urllib.parse import quote
import sys
import project, verify
from project import ROOT,DATA,read_json,ensure
from corpus import cite

DOC=ROOT/"docs"
CHECK=ROOT/"verification"

def put(name,rows,compare=False):
    path=DOC/name
    txt="\n".join(rows).rstrip()+"\n"
    if compare:
        ensure(path.read_text("utf8")==txt,"Outdated "+name)
    else:
        path.write_text(txt,encoding="utf8",newline="\n")
    print(name,path.stat().st_size)

def read(route,text):
    return f"[{text}](../开始阅读.html#{route})"

def proof(name):
    return read("proof/"+quote(name),"`"+name+"`")

def coverage(ins,result,compare):
    text=ins.text
    pools=[set() for _ in range(6)]
    links=defaultdict(set)
    def add(n,ref,link=None):
        for key,_ in cite(text,ref):
            pools[n].add(key)
            if link:links[key.split()[0]].add(link)
    for o in ins.cases:
        for p in o["premises"]:
            for ref in p["refs"]:add(0,ref,o["id"])
        for ref in o["compare"]:add(1,ref)
    for tok in ins.numbers["tokens"].values():add(2,tok["ref"])
    for a in ins.morning:add(3,a["ref"])
    for n,items in ((4,ins.focus),(5,ins.articles)):
        for a in items:
            for m in a["marks"]:add(n,m["ref"])
    total=set().union(*pools)
    stats=result["statistics"]
    ensure(len(total)==stats["used_any"] and len(pools[0])==stats["premise_records"],"Verse coverage changed")
    chapters=lambda s:{k.split(":")[0] for k in s}
    lines=["# 哪些经文实际进入了检验","",
           "下表按所用中文版本的正文行去重。一个合节的正文只算一行。一行若在多类材料中使用，合计也只算一次。题号列在后面。","",
           f"在 {len(text['rows']):,} 条正文中，直接写进前提的有 {len(pools[0]):,} 条，涉及 {len(chapters(pools[0]))} 章。合并比较经文、数字、清晨对读、精读和信经定位，共 {len(total):,} 条，占本版正文行的 {len(total)/len(text['rows']):.2%}。这个百分比表示引用范围。不能把它当成经文为真或已证明的百分比。","",
           "四福音书的 89 章每章至少有一条正文用于前提。其他章节和本版全部正文也经过格式、编号和章序核对。三种电子格式来自同一底本，不能算作三份独立的手稿见证。","",
           "|经卷|正文行|总章数|前提涉及章|前提|对读|数字|清晨|精读|信经|合计去重|",
           "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"]
    for book,name in list(text["books"].items())+[(None,"合计")]:
        pick=lambda pool:{k for k in pool if not book or k.startswith(book+" ")}
        whole=pick(text["rows"])
        counts=[len(whole),len(chapters(whole)),len(chapters(pick(pools[0]))),
                *(len(pick(p)) for p in pools),len(pick(total))]
        label=read("bible/"+book+"%201",name) if book else name
        lines+=["|"+label+"|"+"|".join(f"{n:,}" for n in counts)+"|"]
    lines+=["","## 本版在章内没有单独正文的节号","",
            "　".join(read("bible/"+quote(k),k) for k in text["gaps"]),
            "","这些位置没有补入别的版本。可在阅读页查原章和本版的译注。","",
            "## 按前提来源找题目",""]
    for book,name in text["books"].items():
        lines+=["### "+name,"","　".join(read("case/"+k,k) for k in sorted(links[book])),""]
    put("经文覆盖.md",lines,compare)

def inventory(ins,result,compare):
    index,imports=project.library()
    trace=read_json(CHECK/"trace.json")
    dep=read_json(CHECK/"dependencies.json")
    titles={"Logos."+l.split("|")[0]:l.split("|")[1] for l in (DATA/"模块导读.txt").read_text("utf8").splitlines() if l}
    titles.update({"Logos.Readings."+o["module"]:o["group"] for o in ins.cases})
    titles["Logos"]="总入口"
    grouped=defaultdict(list)
    for t in index:grouped[t["module"]].append(t)
    ensure(len(index)==result["theorems"] and len(trace["graph"])==len(index),"Theorem index mismatch")
    lines=["# 公理、条件和定理索引","",
           f"列出 {len(imports)} 个工程模块内的 {len(index):,} 条具名定理及 Lean 打印的类型。含上下文变量，省略部分隐式实参。点定理名进入带证明体的本地阅读页。点文件名可追溯该命题的定义。","",
           "## 怎样核对前提","",
           "1. 看类型。箭头左边、全称量化的参数以及参数所属结构是调用定理时需要的条件。",
           "2. 看字段。例如 "+read("shape/Articles.Story","Story")+" 包含生命、受死和逐日延续的约束。"+read("shape/Requirements.Checks","Checks")+" 只列固定解释上的九项追加判断。这里的每种结构都可以在 "+read("shape","字段索引")+" 中查到。",
           "3. 看基础公理。下文取自 Lean 的公理依赖报告，可能出现命题外延 `propext`、经典选择 `Classical.choice` 和商类型原理 `Quot.sound`。该栏为无时，定理仍可以有数学和神学条件。",
           "4. 看证明引用。仅列出编译后的证明项直接提到的其他具名定理，省略标准库、自动生成的项和定义。它不等于必要前提的最小集合。","",
           "## 模块","",
           "|模块|研究内容|具名定理|","|---|---|---:|"]
    for mod in imports:
        lines.append(f"|[{mod}](../{mod.replace('.','/')}.lean)|{titles[mod]}|{len(grouped[mod])}|")
    for mod,ts in grouped.items():
        if not ts:continue
        lines+=["",f"## {mod}　{titles[mod]}",""]
        for t in ts:
            full=t["name"]; k=full[6:]
            bases="、".join("`"+b+"`" for b in dep[full]) or "无"
            rec=trace["graph"][k]
            lines+=["### "+proof(k),"",f"[{t['path']} 第 {t['line']} 行](../{t['path']}#L{t['line']})　·　基础公理　{bases}",
                    "","```lean",rec["statement"],"```",""]
            if rec["structures"]:lines+=["类型直接提到的结构　"+"　".join(read("shape/"+s,s) for s in rec["structures"]),""]
            if rec["uses"]:lines+=["证明项中的具名定理　"+"　".join(map(proof,rec["uses"])),""]
    put("公理与定理索引.md",lines,compare)

def study(ins,compare):
    lines=["# 三十一项信经主题与它们的前提","",
           "本项目取一份研读分段。每项只检查所列的具体命题。最初的入口分类体现经文、信经与条件推演在不同题目中的作用。原标记为解释待定的题目也明确给出一种可检验的读法。","",
           "全体共同满足见 "+proof("Creed.inhabited")+"，必要与充分条件见 "+proof("Requirements.criterion")+"。若只看旧命题赋值，见 "+proof("Extension.projection")+"。再接回精读与行动，见 "+proof("Concordance.all_sheets")+"。",""]
    for t in ins.articles:
        ref=list(dict.fromkeys(m["ref"] for m in t["marks"]))
        lines+=[f"## "+read("topic/"+t["id"],t["id"]+"　"+t["name"]),"",
                "**所证命题**　"+t["claim"],"","**用到什么**　"+t["assumptions"],"","**保留问题**　"+t["limit"],"",
                "经文定位　"+"　".join(read("bible/"+quote(k),k) for k in ref),"",
                "证明　"+"　".join(proof(k) for k in t["proofs"]),""]
    put("教义目录.md",lines,compare)

if __name__=="__main__":
    mode="--check" in sys.argv
    result=read_json(CHECK/"result.json")
    ensure(result["status"]=="PASS" and read_json(CHECK/"inputs.json")==verify.manifest(),"First verify all proof inputs.")
    material=project.Inputs()
    material.sync()
    coverage(material,result,mode)
    inventory(material,result,mode)
    study(material,mode)
