"""Generate a self-contained offline HTML reader from a passing local verification."""
from __future__ import annotations
import json
from pathlib import Path
import re
import project
from project import ROOT,DATA,ensure,read_json
from verify import VERIFY,manifest
from corpus import cite

VIEW=ROOT/"reader"
OUT=ROOT/"开始阅读.html"
SHORT=("创 出 利 民 申 书 士 得 撒上 撒下 王上 王下 代上 代下 拉 尼 斯 伯 诗 箴 传 歌 赛 耶 哀 结 但 何 珥 摩 俄 拿 弥 鸿 哈 番 该 亚 玛 "
       "太 可 路 约 徒 罗 林前 林后 加 弗 腓 西 帖前 帖后 提前 提后 多 门 来 雅 彼前 彼后 约一 约二 约三 犹 启").split()


def raw(name):
    return (VIEW/name).read_text(encoding="utf8")


def build(compare=False):
    report=read_json(VERIFY/"result.json")
    ensure(report["status"]=="PASS","A successful verification is required.")
    ensure(read_json(VERIFY/"inputs.json")==manifest(),"Run verification after modifying the proof inputs.")
    ins=project.Inputs()
    ins.sync()
    ensure(ins.counts()==report["statistics"],"Mismatched verification inventory")
    proof,modules=project.library()
    deps=read_json(VERIFY/"dependencies.json")
    names={x["name"][6:] for x in proof}
    allcodes={o["id"] for o in ins.cases}
    canon=[]
    for line in (DATA/"信经导读.txt").read_text(encoding="utf8").splitlines():
        if not line.strip(): continue
        sec,title,claim,codes,ids,note=line.split("|")
        ensure(set(codes.split())<=allcodes,"Missing case: "+line)
        ensure(set(ids.split())<=names,"Missing theorem: "+line)
        canon.append([sec,title,claim,codes.split(),ids.split(),note])
    alternatives={}
    for line in (DATA/"数字释读.txt").read_text(encoding="utf8").splitlines():
        if not line.strip():continue
        k,category,head,calc,note,refs,ids,source,url=line.split("|")
        checks=["Reconciliation."+t for t in ids.split()]
        ensure(k not in alternatives and set(checks)<=names,line)
        for x in refs.split(";"):cite(ins.text,x)
        ensure((source and url.startswith("https://")) or not(source or url),line)
        alternatives[k]=dict(category=category,head=head,calc=calc,note=note,refs=refs.split(";"),
                             proofs=checks,source=source,url=url)
    ensure(set(alternatives)=={n["id"] for n in ins.numbers["checks"] if n["gap"]},"Missing conditional analysis")
    titles=dict(l.split("|") for l in (DATA/"模块导读.txt").read_text(encoding="utf8").splitlines() if l)
    titles={**{"Logos."+k:v for k,v in titles.items()},"Logos":"总入口"}
    for o in ins.cases:
        titles["Logos.Readings."+o["module"]]=o["group"]
        o["key"]=o["id"]+("_audit" if o["status"]=="P" else "_open")
        ensure("Readings."+o["key"] in names,o["id"])
    ensure(set(titles)==set(modules),"Missing module descriptions "+repr(set(modules)^set(titles)))
    for t in proof:
        t["bases"]=deps[t["name"]]
        t["name"]=t["name"][6:]
        t["rows"]=t.pop("code").count("\n")+1
    text=ins.text
    books=text["books"]
    source={p.relative_to(ROOT).as_posix():p.read_text(encoding="utf8") for p in project.sources()}
    refmarks={}
    for o in ins.cases:
        for n,refs in enumerate([[r for p in o["premises"] for r in p["refs"]],o["compare"]]):
            for ref in refs:
                for loc,_ in cite(text,ref):
                    links=refmarks.setdefault(loc,[[],[],[]])[n]
                    if o["id"] not in links:links.append(o["id"])
    for o in ins.numbers["checks"]:
        for token in o["ids"]:
            loc=ins.numbers["tokens"][token]["ref"]
            links=refmarks.setdefault(loc,[[],[],[]])[2]
            if o["id"] not in links:links.append(o["id"])
        ensure("Numbers."+o["id"] in names,o["id"])
    for item in ins.focus:
        ensure(set(item["proofs"])<=names,("Unknown focus link",item["id"],set(item["proofs"])-names))
        for x in item["marks"]:
            refmarks.setdefault(x["ref"],[[],[],[]])
    for x in ins.morning:
        refmarks.setdefault(x["ref"],[[],[],[]])
    for item in ins.articles:
        for x in item["marks"]:
            refmarks.setdefault(x["ref"],[[],[],[]])
    ensure(len(refmarks)==report["statistics"]["used_any"],"Mismatched linked record count")
    trace=read_json(VERIFY/"trace.json")
    ensure(set(trace["graph"])==names,"Type inventory changed")
    ensure(len(trace["structures"])==report["structures"],"Structure inventory changed")
    payload=dict(trace=trace,articles=[{k:v for k,v in o.items() if k != "marks"} for o in ins.articles],focus=ins.focus,alternatives=alternatives,support=ins.support,report=report, cases=ins.cases, morning=ins.morning, joint=ins.joint, numbers=ins.numbers,
                 short=dict(zip(books,SHORT,strict=True)),books=books,rows=text["rows"],marks=refmarks,
                 notes=text["notes"],gaps=text["gaps"],canon=canon,
                 modules=modules,titles=titles,proofs=proof,source=source)
    packed=json.dumps(payload,ensure_ascii=False,separators=(",",":")).replace("<",r"\u003c")
    template=raw("index.html")
    js="\n\n".join(raw(f) for f in ("articles.js","focus.js","numeric.js","revision.js","support.js","veil.js","choice.js","trace.js","generation.js","reports.js","morning.js","app.js"))
    for k in re.findall(r"""(?:proofLink|leanLink)\(['"]([^'"$]+)['"]\s*[,)]""",js):
        ensure(k in names,"Unknown static link "+k)
    result=template.replace("/*INLINE_STYLE*/",raw("style.css")).replace("/*INLINE_JS*/",js).replace('"INLINE_DATA"',packed)
    ensure("INLINE_" not in result,"Unfilled template")
    if compare:
        ensure(OUT.read_text(encoding="utf8")==result,"Rebuild the reader after changing proof data or HTML sources")
    else:
        OUT.write_text(result,encoding="utf8",newline="\n")
    print(OUT.name,len(canon),"topics",len(proof),"proofs",len(refmarks),"linked rows",OUT.stat().st_size,"bytes")


if __name__=="__main__":
    build()
