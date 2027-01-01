"""Build the local edition from verified Lean exports, editable Chinese text
and inlined HTML/CSS/JS. The check path has no third-party dependencies."""
from pathlib import Path
from html import escape as e
from hashlib import sha256
import re
import argparse
import csv
import json
from collections import Counter
from functools import lru_cache

import finite

ROOT=Path(__file__).resolve().parents[1]
PARENT=ROOT.parent
DOC=ROOT/"docs"
VER=ROOT/"verification"
DATA=PARENT/"data"
HTML=ROOT/"开始阅读.html"
PDF=PARENT/"output/pdf/少量公理与教义.pdf"
SYMBOL="少量公理与教义"


def must(b,why):
    if not b:
        raise ValueError(why)


def read(path):
    return path.read_text("utf-8-sig")


def dump(obj):
    return json.dumps(obj,separators=(",",":"),ensure_ascii=False).replace("<","\\u003c")


def write(path,s,check=False):
    if check:
        must(path.is_file() and read(path)==s,("Stale copy",path))
    else:
        path.parent.mkdir(parents=True,exist_ok=True)
        path.write_text(s,"utf8",newline="\n")


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def records(path):
    return [s.split("|") for s in read(path).splitlines() if s.strip() and not s.startswith("#")]


def inline(s):
    return re.sub(r"\*\*(.*?)\*\*",r"<b>\1</b>",e(s))


def grid(rows,style=""):
    size=len(rows[0])
    must(all(len(row)==size for row in rows),rows)
    head="<tr>"+"".join('<th scope="col">'+inline(str(txt))+"</th>" for txt in rows[0])+"</tr>"
    body="".join("<tr>"+"".join("<td>"+inline(str(txt))+"</td>" for txt in row)+"</tr>" for row in rows[1:])
    return f'<table class="tab n{size} {style}"><thead>{head}</thead><tbody>{body}</tbody></table>'


def facts(items,theme=""):
    return '<div class="facts '+theme+'">' + "".join(
        f'<div><strong>{e(str(a))}</strong><small>{e(b)}</small></div>' for a,b in items)+'</div>'


def flow(items,theme=""):
    return '<div class="flow '+theme+'">'+'<i>→</i>'.join(
        '<div><strong>'+e(a)+'</strong><small>'+e(b)+'</small></div>' for a,b in items)+'</div>'


def cover():
    arcs=''.join(
        f'<path d="M{80-i*9} 390 V242 A{245+i*9} {164+i*6} 0 0 1 {570+i*9} 242 V390"/>'
        for i in range(9))
    lines=''.join(
        f'<path d="M{50+i*39} 430 L325 244"/>' for i in range(15))
    art=f"""<svg class="covergraphic" viewBox="0 0 650 440" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
        <defs><linearGradient id="fade" x1="0%" y1="0%" x2="0%" y2="100%">
        <stop offset="0%" stop-color="#b7c8b6"/><stop offset="100%" stop-color="#6c968c" stop-opacity=".05"/>
        </linearGradient></defs>
        <g stroke="url(#fade)" fill="none" stroke-width="1.2">{arcs}</g>
        <g stroke="#96b7ae" stroke-opacity=".3" fill="none" stroke-width=".9">{lines}</g>
        <g stroke="#dbbd7b" stroke-width="2" fill="none"><path d="M325 60 V244 M274 126 H376"/>
        <circle cx="325" cy="244" r="4" fill="#dbbd7b"/></g>
        <path stroke="#dbbd7b" opacity=".54" fill="none" d="M65 314 H585"/>
        <circle cx="325" cy="126" r="91" stroke="#dbbd7b" fill="none" stroke-opacity=".32"/>
        </svg>"""
    return f"""<div class="coverinner">
    <div class="coverid"><span>道　与　证　明</span><em>第四册</em></div>
    <div class="covermain"><div class="accent"></div><h1>{SYMBOL}</h1>
    <p>从「有」到「我的主」，每一步需要相信什么</p></div>{art}
    <div class="coverend"><span>白话推演与 Lean 4 形式验证</span><span>二〇二六年十二月</span></div></div>"""


INDEX=[
    ("why","一","我们为什么要做形式化证明"),("self","二","怎样认出基督和主"),
    ("mine","三","“主”与“我的主”有什么分别"),("word","四","道、受生与非受造"),
    ("paul","五","从复活事件到第三日和以后的生命"),("background","六","旧的 31 题最少需要多少条件"),
    ("details","七","修补孩子、时序与接纳对象"),("questions","八","经文题可以删到哪里"),
    ("exchange","九","两边同时计算，哪些可以共用"),("authority","十","八十项中怎样选，才能尽量少"),
    ("persons","十一","三者有别，与没有第四位"),("history","十二","历史担保、经文对照与取舍"),
    ("firstRow","附一","逐项核对 31 题"),("names","附二","数字解释与七个实验"),
    ("refusal","附三","手算下限与逐项删减"),("log","附四","研究记录、复验与材料")]


def decorate(s,catalog,compiled,report,nums):
    f=report["finite"]
    menu=f["menu"]
    text=f["texts"]
    if s=="cover":
        return cover()
    if s=="contents":
        return '<nav class="index">'+"".join(
          f'<a href="#p{nums[x]}"><small>{no}</small><span>{title}</span><b>{nums[x]:02}</b></a>'
          for x,no,title in INDEX)+'</nav>'
    if s.startswith("old "):
        _,a,b=s.split()
        z=[]
        for n in range(int(a),int(b)+1):
            h=catalog[f"t{n:02}"]
            z.append(f'<div><b>{n:02}</b><section><h3>{e(h["name"])}</h3>'
              f'<p>{e(h["short"])}</p><small>{e(h["limit"])}</small></section></div>')
        return '<div class="oldlist '+("more" if len(z)==6 else "")+'">'+''.join(z)+'</div>'
    if s=="source":
        return flow([("一件起首作品","先找到一个来源"),("任意另一件","二者共享来源"),("同一个来源","非受造者至多一个")])
    if s=="chain":
        return '<div class="sequence"><b>0</b><span>1</span><i></i><span>2</span>←<span>3</span>←<span>4</span>←<span>5</span>← …</div><div class="legend">0 是所有作品的来源。箭头另标出作品之间可以一直延伸的关系。</div>'
    if s=="travel":
        return flow([("写下了","两处经文"),("说过了","传述准确"),("当真了","表达真诚"),("确实如此","判断正确")])
    if s=="equal":
        return '<div class="equiv"><span>这两处的总担保</span><b>⇔</b><span>两个称号都真</span></div><div class="legend">前提是两段文字确实各肯定了一种称号。双箭头指任一边都可推出另一边。</div>'
    if s=="person":
        return facts([("称号","这位可以称为主"),("关系","权柄及于这个人"),("回应","这个人愿意信从")])
    if s=="judges":
        return grid([["假设例子","审第一宗","审第二宗","有该身份"],["甲","是","否","是"],
            ["乙","否","是","是"],["丙","是","是","否"]],"center")
    if s=="matrix":
        n=compiled["named"]
        u=compiled["personal"]
        return grid([["来源","大卫称呼","使命成就","耶稣自述"]]+[[label]+[
            str(len(n[k+j]))+" / "+str(len(u[k+j])) for j in range(3)] for k,label in
            [(0,"终审职分"),(3,"耶稣自述"),(6,"安得烈"),(9,"施洗约翰")]],"center matrix")
    if s=="word":
        return '<div class="reduct"><strong>暂时假定道的本体受造</strong><div><span>若凡受造的都藉道而有<b>它就得藉道自己而有</b></span><i>冲突</i><span>若施作者不能自造<b>它就不能藉道自己而有</b></span></div></div>'
    if s=="five":
        return grid([["范围","先接受什么"],["关于产生","一切受造者都藉道而有。任何施作者都不能产生自己的本体。"],
            ["关于身份","道受生。耶稣受生。担任这里所说的受生角色者至多一位。"]])
    if s=="days":
        return flow([("第一日","受死日"),("第二日","按假设仍未复生"),("第三日","最晚可到这一天")])
    if s=="seven":
        return grid([["一组条件","这组能够保证的旧题"],["创造与身份","04 受造范围　05 角色身份　09 非受造　10 藉子而有"],
            ["复活与生命","17 第三日　18 后续生命　23 使内住者复起"]])
    if s=="fields":
        a=f["records"]["Logos.Creed.Interpretation"]
        b=f["records"]["Canon.Free.Data"]
        return grid([["解释的写法","展开到末端","其中要求证明"],
            ["第一册原解释",a["leaves"],a["proofs"]],["本册自由数据表",b["leaves"],b["proofs"]]],"center")
    if s=="freedom":
        return '<div class="mathblock">97 × 2<sup>24</sup> = 1,627,389,952</div>'
    if s=="width":
        return grid([["一共写几句","每句至少要容许查几题","一种可行拆法"],["1","29","29"],["2","15","15 + 14"],["3","10","10 + 10 + 9"]],"center")
    if s=="options":
        return flow([("53 项","可以从中选取"),("41 组缺口","每组都要补到"),("84 组方案","任何一项都删不掉")])
    if s=="budget":
        a,b=menu["smallestDirect"]
        return grid([["最多直收旧题","允许直收 17 和 18","禁直收 17 和 18"]]+
            [[n+24 if n<5 else "29 至 31",x,y] for n,(x,y) in enumerate(zip(a,b))],"center")
    if s=="answers":
        return facts([(n,"项"+k) for k,n in [("必真",text["answers"]["肯定"]),
            ("必假",text["answers"]["否定"]),("未决",text["answers"]["未决"])]])
    if s=="kinds":
        return facts([(text["byKind"][k],x) for k,x in zip("经释规例信",["经文","解释","规范","例设","信仰"])],"compact")
    if s=="models":
        return facts([(529,"处能保住全部答卷"),(596,"处能保住全部细节")])
    if s=="practice":
        return grid([["所在组","题数","已定","原最低","筛选后"]]+
            [[name,*row] for name,row in zip(["爱神、近人与仇敌","赦免与悔改","恩典、信心和行为",
           "服事与舍己","祷告、主餐与差遣","五组合看"],text["practice"])],"center practice")
    if s=="bridge":
        return '<div class="equiv"><span>旧题中的事件与本体</span><b>⇔</b><span>经文题中的两处判断</span></div>'
    if s=="prices":
        z=[s for s in menu["tradeoffs"] if not s[0] and s[1]==24 and (s[2] or not s[3])]
        return grid([["经文位置","原 31 题","加双称号","再含主权","再补六处"]]+
          [[x[4],x[5],x[5]+4,x[5]+5,x[5]+11] for x in z],"center prices")+'<div class="legend">首列数经文前提位置。后四列分别数达到该列累计目标所需的另一类条件数。</div>'
    if s=="jointIntro":
        return facts([(33,"只求清单最短，含存在"),(23,"至少要直收的旧题数"),(44,"直收 23 道，选 U，含存在")])
    if s=="rights":
        return '<div class="equiv"><span>B　固有主权</span><b>⇔</b><span>U　共享 + 耶稣的普遍主权</span></div><div class="legend">这里先接受第 08 题的同体条件。两边能互相推出。</div>'
    if s=="jointFlow":
        return flow([(str(len(compiled["routes"]))+" 种","原清单暂时拿走 22"),(str(len(compiled["cells"]))+" 种","称号、主权及 22 的去留"),(f'{f["joint"]["total"]:,} 份',"两边逐一搭配的结果")])
    if s=="leanPlan":
        return grid([["直接信哪些","另加哪些解释","称号与主权","含存在共"],["23 道旧题","创造 4 条、生命 10 条","共享 1 条、职分 5 条","44 项"]],"center")
    if s=="reserve":
        z={(mode,k):v for mode,k,v in f["joint"]["tolerate"]}
        return grid([["容许搁置","至少备齐","用 U 共需","用 B 共需"]]+[
            [str(n)+" 项",str(n+1)+" 路",str(z["U",n])+" 项",str(z["B",n])+" 项"] for n in range(4)]+
            [["4 项","没有路可走","做不到","做不到"]],"center")+'<div class="legend">直收至多 23 道，17、18 留待推导。总数含 A0。备齐指每条路径所需的条件都具备。</div>'
    if s=="alsoText":
        z=[s for s in menu["tradeoffs"] if s[0] and s[1]==24 and (s[2] or not s[3])]
        return grid([["经文位置","用 U","用 B","经文提供给全题的判断"]]+[
            [x[4],x[5]+11,x[5]+9,y] for x,y in zip(z,["两项都不提供","提供复活事件","再提供非受造"])],"center prices jointprices")+'<div class="legend">直收上限 23，保护 17、18。中间两栏不含 A0，另有第 40 页的两处语义相认。</div>'
    if s=="threeParts":
        return flow([("同体","第 01 题已给"),("三者有别","还需区分每一对"),("没有第四位","还需排除其余可能")])
    if s=="fourthCase":
        return grid([["留给甲的条件","从父发出","受耶稣差遣","两项同时具备"],
            ["保留 G4，舍 G5","是","否","否"],["保留 G5，舍 G4","否","是","否"]],"center")
    if s=="compare85":
        with (VER/"位格方案.tsv").open(encoding="utf-8-sig",newline="") as stream:
            need={r[0]:r for r in csv.reader(stream,delimiter="\t") if r[0] in ("N4873","N3150","N3221","N4901","N4906")}
        must(len(need)==5,"Examples")
        return grid([["清单","总数","直收","08","22","主权规则"]]+[
            [r[0],r[4],r[5],"推" if int(r[6]) else "收","推" if int(r[8]) else "收",
             "两条都不用" if r[3]=="普通" else r[3]] for r in
            [need[t] for t in ["N4873","N3150","N3221","N4901","N4906"]]],"center rows85")+'<div class="legend">“推”表示借其他条件得到，“收”表示直接接受。表中五份都不直接接受 17、18。</div>'
    if s=="reserve85":
        return grid([["容许暂时搁置认人担保","零项","一项","两项","三项"]]+[
          [("共享 U" if key=="U" else "固有 B")]+[
          v for k,s,v,_ in f["joint"]["persons"]["reserve"] if s==key and k<4] for key in ["U","B"]],"center reserve85")+'<div class="legend">这里把直收上限取为 22，禁直收 17、18。总数含 A0。若四条全撤，两个方案都无法保证认出基督。</div>'
    if s=="loop":
        return flow([("报告这件事","哪怕一直转述"),("这件事属实？","需有可靠的依据"),("依据可靠？","不能只靠前一步")])
    if s=="history":
        return grid([["进度条目","这段工作的转折"],["38 至 46","接受有限的额外前提。重算旧题，分开已给的背景和新推论。"],
          ["47 至 55","让永不复活的情形也参加检验。核对创造、受生、复活、生命各需几步。"],
          ["56 至 62","找全 84 个方案。检查是否藏入前提，再和三段经文对读。"],
          ["63 至 67","分开保留答案与保留模型。让两种语言只在明说的地方相连。"],
          ["68 至 74","把主和基督从标题改为实际目标。加入自述，查循环和重用经节。"],
          ["75 至 76","加入个人关系。已有第 20 项时，称号与主权各有 12 份不可删方案。"],
          ["77 至 80","重查七处细节，补强六处。完成第一轮合册复验。"],
          ["81 至 85","让称号与主权反过来帮助旧题。找全 2,352 份方案，加回 A0。"],
          ["86 至 88","检验认人担保的撤回。独立复算和重放原表证明。"],
          ["89 至 90","单独检验三者有别与恰好三位。允许第四位参加反例。"],
          ["91 至 95","建立 85 项表，核对 5,040 份清单，完成 72 页版。"],
          ["96 至 98","找全 216 组，补入手算证明。将共同条件从误算的 45 改为 44。"],
          ["99","修正拒错试验。达到递归上限不能算作计算出命题为假。"]],"chron")
    if s=="audit":
        return facts([(report["modules"],"本册 Lean 模块"),(report["imported"],"实际引用的旧模块"),
            (report["theorems"],"本册具名定理和引理")])
    raise ValueError(s)

def catalog(c):
    old={p[0]:p for p in records(DATA/"教义检验.txt")}
    guide=records(DATA/"信经导读.txt")
    items={}
    for tag,name,short,limit,kind,refs in records(DOC/"候选.txt"):
        must(tag not in items,tag)
        more={}
        if tag.startswith('t'):
            k=tag[1:]
            refs=old[k][5]
            more=dict(previous=guide[int(k)-1][1],related=guide[int(k)-1][3].split())
        items[tag]=dict(name=name,short=short,limit=limit,kind=kind,refs=refs.split(";") if refs else [],**more)
    must(len(items)==87 and set(items)==set(c["menu"]+c["crown"]+c["steps"]+["U","B"]+c["five"]),"names")
    return items


def getdata(notes):
    c=finite.read(ROOT/"checks/compiled.json")
    report=finite.read(VER/"result.json")
    must(report["status"]=="PASS" and report["theorems"]==878,"Run verification first")
    for name,h in report["exports"].items():
        must(digest(ROOT/"checks"/name)==h,name)
    must(report["finite"]==finite.read(VER/"finite.json"),"Finite checks changed")
    trace=finite.read(VER/"trace.json")
    must(len(trace)==report["theorems"],"Missing proof")
    for n,t in trace.items():
        must(read(ROOT/t["path"]).splitlines()[t["line"]-1].startswith("theorem "+n.split(".")[-1]),n)
    if notes:
        links=records(DOC/"证明导读.txt")
        names={"Canon."+name:gloss for name,gloss in links}
        must(len(links)==len(names) and set(names)==set(trace),("notes",set(names)^set(trace)))
        for name in names:
            trace[name]["note"]=names[name]
    return c,report,trace,catalog(c)


def render(c,report,trace,cat):
    pages=read(DOC/"正文.txt").strip().split("\n\n@ ")
    pages[0]=pages[0][2:]
    nums={page.split("|")[0]:idx for idx,page in enumerate(pages,1)}
    must(len(nums)==len(pages)==76,"pages")
    rendered=[]
    toc=[]
    for num,page in enumerate(pages,1):
        first,*lines=page.splitlines()
        slug,part,title,lead=first.split("|")
        toc.append([part,title])
        body=[]
        sources=[]
        tab=[]
        def finish():
            if tab:
                body.append(grid(tab))
                tab.clear()
        for line in lines:
            if not line.strip():
                continue
            mark=line[0]
            t=line[1:].strip()
            if mark=="|":
                tab.append(t.split("|"))
                continue
            finish()
            if mark=="%":
                body.append(decorate(t,cat,c,report,nums))
            elif mark=="=":
                body.append(f'<h3>{inline(t)}</h3>')
            elif mark==">":
                body.append(f'<blockquote>{inline(t)}</blockquote>')
            elif mark=="!":
                a,b=t.split("|")
                body.append(f'<aside class="note"><b>{inline(a)}</b><p>{inline(b)}</p></aside>')
            elif mark=="*" and not line.startswith("**"):
                a,b=t.split("|")
                body.append(f'<p class="point"><b>{inline(a)}</b>{inline(b)}</p>')
            elif mark=="~":
                body.append(f'<p class="fine">{inline(t)}</p>')
            elif mark=="^":
                for key in t.split():
                    must("Canon."+key in trace,("Unknown proof",num,key))
                    sources.append(f'<a href="#proof/{key}">{e(key)}</a>')
            else:
                body.append('<p>'+inline(line)+'</p>')
        finish()
        content="".join(body)
        if num==1:
            rendered.append(f'<article class="page cover" id="p1">{content}</article>')
            continue
        cites="".join(sources) if sources else "道与证明　·　第四册"
        rendered.append(f"""<article class="page" id="p{num}" data-slug="{slug}">
        <div class="running"><span>道与证明<i></i>第四册</span><a href="#p3">目录</a></div>
        <section class="paper"><div class="part">{part}</div><h2>{e(title)}</h2>
        <div class="lead">{inline(lead)}</div><div class="text">{content}</div></section>
        <footer><div class="refs">{cites}</div><strong>{num:02}</strong></footer></article>""")
    return "\n".join(rendered),toc


def payload(c,report,trace,cat,toc):
    db=finite.read(DATA/"经文命题.json")
    selected=["GEN 1:1","JHN 1:3","JHN 20:28","JHN 20:31","ACT 2:36","JHN 1:17"]
    selected.extend(ref for key in cat.values() for ref in key["refs"])
    selected.extend(x for t in db for p in t["premises"] for x in p["refs"])
    refs={s[0]:s[1]+" "+s[2] for s in (l.split("\t") for l in read(DATA/"经文索引.tsv").splitlines()[1:])}
    bookNames=finite.read(DATA/"文本核对.json")["books"]
    lookup={}
    for ref in sorted(set(selected)):
        keys=finite.expand(ref)
        must(all(k in refs for k in keys),ref)
        passage=" ".join(refs[k].split(" ",1)[1] for k in keys)
        lookup[ref]=[bookNames[ref.split()[0]]+" "+ref.split()[1],passage]
    body={x["path"]:read(ROOT/x["path"]) for x in trace.values()}
    tags=("menu","routes","cuts","crown","titles","steps","named","personal","cells","all80","five","variants","cores","lossGroups","byHand","trimmedGroups","unused85","common44","eightChoices","lossCost","details","masks",
          "unresolved","goals","force","shortest","alternate","essential","shared","main","practice")
    vals={k:c[k] for k in tags}
    vals["returns"]=report["finite"]["joint"]["persons"]["cuts"]["planFor"]
    free=c["unresolved"]
    vals["typed"]={k:sorted(set(row[i] for row in c["eight"])) for i,k in enumerate(free)}
    vals["allOne"]=c["essential"]+["R04.1","R05.2","C01.1"]
    vals["allTwo"]=c["essential"]+["R04.1","R10.3","C01.1"]
    for key in ["allOne","allTwo"]:
        must(set(vals[key]).isdisjoint(c["main"]) and len(set(vals[key]))==596,key)
    questions={}
    for t in db:
        questions[t["id"]]={k:t[k] for k in ("group","title","formula","labels","result","scope","premises")}
    prior=report["finite"]["menu"]
    return dict(menu=vals,terms=cat,pages=toc,trace=trace,files=body,db=questions,
                refs=lookup,prices=prior["tradeoffs"],overlap=report["finite"]["texts"]["overlap"])


def generate(check=False,draft=False):
    c,report,trace,cat=getdata(not draft)
    rendered,toc=render(c,report,trace,cat)
    style=read(DOC/"正文.css")
    front=read(DOC/"阅读.html")
    if draft:
        app=""
        appstyle=""
        data="{}"
    else:
        app=read(DOC/"实验.js")
        appstyle=read(DOC/"实验.css")
        data=dump(payload(c,report,trace,cat,toc))
    out=front.replace("{{CSS}}",style+"\n"+appstyle).replace("{{MAIN}}",rendered).replace("{{DATA}}",data).replace("{{APP}}",app)
    must("{{MAIN}}" not in out and all(z not in out for z in ["{{CSS}}","{{DATA}}","{{APP}}"]),"token")
    write(HTML,out,check)
    return len(toc)


def layout(page):
    return page.locator(".page").evaluate_all("""els=>els.map((el,index)=>{
      const box=el.getBoundingClientRect(), foot=el.querySelector('footer'), txt=el.querySelector('.text');
      const gap=foot?foot.getBoundingClientRect().top-txt.getBoundingClientRect().bottom:100;
      const overflow=Array.from(el.querySelectorAll('td,th,p,h2,h3,aside,section,.lead,.refs,.index,.index a,.point,.running,small,blockquote')).filter(s=>
       s.scrollWidth>s.clientWidth+2 && s.clientWidth>0).map(s=>s.innerText.slice(0,22));
      return {num:index+1,gap:Math.round(gap),offside:overflow,w:Math.round(box.width),h:Math.round(box.height)}
    })""")


def printEdition(preview,pdf,draft):
    from localbrowser import chromium
    with chromium() as context:
        page=context.new_page()
        page.emulate_media(media="print")
        page.goto(HTML.resolve().as_uri())
        page.evaluate("document.fonts.ready")
        rows=layout(page)
        print("Bottom margins above folios",[(s["num"],s["gap"]) for s in rows])
        bad=[s for s in rows if s["gap"]<10 or s["offside"]]
        if bad:
            print("CHECK",bad)
        if preview is not None:
            page.emulate_media(media="screen")
            page.locator("#p"+str(preview)).screenshot(path=str(PARENT/"tmp/pdfs"/f"preview-{preview}.png"))
            page.emulate_media(media="print")
        if pdf:
            filename=PARENT/"tmp/pdfs/校样.pdf" if draft else PDF
            filename.parent.mkdir(exist_ok=True,parents=True)
            if not draft:
                must(not bad,"Page overflow")
            page.pdf(path=str(filename),prefer_css_page_size=True,print_background=True,outline=True,tagged=True)
            from pypdf import PdfReader
            check=PdfReader(filename)
            print("Pages",len(check.pages),"Bytes",filename.stat().st_size)
            must(len(check.pages)==len(rows),"Page count")


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--check",action="store_true")
    cli.add_argument("--draft",action="store_true")
    cli.add_argument("--layout",action="store_true")
    cli.add_argument("--preview",type=int)
    cli.add_argument("--pdf",action="store_true")
    args=cli.parse_args()
    if args.check:
        must(not (args.draft or args.pdf),"Conflicting modes")
    print("Reading pages",generate(args.check,args.draft))
    if args.pdf or args.layout or args.preview:
        (PARENT/"tmp/pdfs").mkdir(exist_ok=True,parents=True)
        printEdition(args.preview,args.pdf,args.draft)
