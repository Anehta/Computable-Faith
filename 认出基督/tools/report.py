"""Render the Chinese reader from the editable local manuscript and checked rows."""
from __future__ import annotations
import argparse
from functools import lru_cache
from html import escape as e
import json
from pathlib import Path
import re
import sys

HERE=Path(__file__).resolve().parents[1]
DOC=HERE/"docs"
ROOT=HERE.parent
VER=HERE/"verification"
PDF=ROOT/"output/pdf/认出基督.pdf"
TXT="utf8"

def read(p): return p.read_text(TXT)
def save(p,s):
    p.parent.mkdir(exist_ok=True,parents=True)
    p.write_text(s,encoding=TXT,newline="\n")
def load(p): return json.loads(read(p))
def data(title): return load(DOC/(title+".json"))
def rows(name): return [l.split("|") for l in read(DOC/(name+".txt")).splitlines() if l]
def encode(obj): return json.dumps(obj,ensure_ascii=False,separators=(",",":")).replace("<",r"\u003c")
def ensure(cond,msg):
    if not cond: raise ValueError(msg)

cfg=data("选项")
allq=data("问题")
old=set(cfg["was"])
rates=rows("采用")
prior=rows("前提")
latest=rows("收窄")
minima={n:(a.split(),b.split() if b!="-" else []) for n,a,b in rows("单题")}
titles={q[0]:q[1] for q in allq}
slot={r[0]:r for r in rates}
pages={}
tags={}
stats={}
trace={}
reference={}
abbr=dict(x.split("=") for x in "JHN=约 1CO=林前 MAT=太 PSA=诗 COL=西 HEB=来 1TI=提前 2TI=提后 MRK=可 1PE=彼前 LUK=路 ROM=罗 ACT=徒 REV=启 2PE=彼后 EPH=弗 GAL=加 1JN=约一".split())
def refname(s):
    return s if s=="—" else abbr.get(s.split()[0],s.split()[0])+s[3:]

def inline(s):
    t=re.sub(r"\{\{(\w+)\}\}",lambda m:f'<a href="#p{pages[m[1]]["page"]}">{pages[m[1]]["page"]}</a>',e(s))
    t=re.sub(r"\*\*(.+?)\*\*",r"<strong>\1</strong>",t)
    t=re.sub(r"\[([^\]]+)\]\((https://[^)]+)\)",lambda m:'<a target="_blank" rel="noopener" href="'+m[2]+'">'+m[1]+'</a>',t)
    return t

def tdtable(lines,cl=""):
    t='<table class="'+cl+'">'
    for i,row in enumerate(lines):
        if not i: t+="<thead>"
        elif i==1:t+="<tbody>"
        w="th" if not i else "td"
        t+="<tr>"+"".join(f"<{w}>{v}</{w}>" for v in row)+"</tr>"
        if not i:t+="</thead>"
    return t+"</tbody></table>"

def toc_link(k):
    return f'<a href="#p{pages[k]["page"]}"><span>{pages[k]["title"]}</span><i></i><b>{pages[k]["page"]:02d}</b></a>'

def picture(nodes,edges,w,h,legend=None):
    # Vector argument diagrams. Nodes are positioned here for print and screen.
    p=[f'<svg class="diagram" role="img" aria-label="{e(legend or "关系图")}" viewBox="0 0 {w} {h}" xmlns="http://www.w3.org/2000/svg">']
    for i,j,label,dx,dy,alt in edges:
        x,y=nodes[i][:2];u,v=nodes[j][:2]
        dash=' stroke-dasharray="6 5"' if alt else ''
        p.append(f'<path d="M{x} {y} L{u} {v}" stroke="{"#ab7443" if alt else "#28796f"}" fill="none" stroke-width="2"{dash}/>')
        if label:
            sx,sy=(x+u)/2+dx,(y+v)/2+dy
            p.append(f'<circle cx="{sx}" cy="{sy}" r="12" fill="#fcfaf5"/><text x="{sx}" y="{sy+5}" fill="#854319" text-anchor="middle" font-size="15">{label}</text>')
    for x,y,label,dy in nodes:
        p.append(f'<circle cx="{x}" cy="{y}" r="8" fill="#fcfaf5" stroke="#17655e" stroke-width="2"/><circle cx="{x}" cy="{y}" r="3.3" fill="#13534b"/><text text-anchor="middle" x="{x}" y="{y+dy}" font-size="16" fill="#1d3339">{e(label)}</text>')
    p.append("</svg>")
    return "".join(p)

def graphic(name):
    if name=="shared10":
        return ('<div class="hopeFlow"><div><b>圣灵</b>凭据</div><i>同一本体</i>'
            '<div><b>父</b>定意和兑现</div><i>同一本体</i><div><b>子</b>中保与相见</div></div>')
    if name=="dates10":
        return ('<div class="hopeTime"><div>过去<small>完成若在此，今天已无死亡。</small></div>'
          '<div>今天<small>死亡仍在。</small></div><div>将来<small>承诺须兑现，又不能早于明天。</small></div></div>')
    if name=="days10":
        return tdtable([["日子","一","二","三","四","五","六","以后"],
        ["在人间","是","—","是","—","是","—","继续交替"],
        ["见到子","—","是","—","是","—","是","继续交替"]],"hopetimes")
    if name=="terms10":
        return tdtable([["编号","我愿意先接受的判断","从哪里读起"]]+
               [[a,c,f] for a,b,c,d,g,f in rows("盼望")],"hopeitems")
    if name=="need10":
        return tdtable([["要保证的结果","这次多加哪几项","共需","足够的清单"],
         ["父的定意与凭据落在同一人","02、03、05、06","4 项","256 份"],
         ["至少有一人得到兑现","07","5 项","128 份"],
         ["有人在人间与子亲自相见","01、04、11、12","9 项","8 份"],
         ["相见发生在今天以后","08、10","11 项","2 份"],
         ["相见后那人长存，死亡止息","09","12 项","1 份"]],"hopeneeds")
    if name=="editplan":
        return tdtable([["哪一种说法","我在现场（真）","我认出来了（假）","保住真话又去掉错误"],
            ["照原样说","说","说","没有"],["整段沉默","不说","不说","没有"],
            ["只撤第二句","说","不说","做到了"]],"newmat")
    if name=="twoplaces":
        return tdtable([["预先决定怎样答","处境甲","处境乙","改了以后"],
            ["两处都说","说对","说错","原样"],
            ["两处都不说","丢掉真话","少说错话","有得有失"],
            ["甲说，乙不说","保全真话","少说错话","须能分清甲乙"]],"newmat")
    if name=="parity9":
        return tdtable([["要求","一号","其余偶数号","其余奇数号"],
            ["只做第零级","能","能","不能"],["只做第一级","能","不能","能"],
            ["两级都要做","能","不能","不能"]],"newmat")
    if name=="windows9":
        return tdtable([["如果没有认人的条件","第一批需要","新增一项","再添一项"],
            ["甲只能做到这里","能","不能","不能"],["乙可以多做一步","能","能","不能"],
            ["丙又可以多做一步","能","能","能"]],"newmat windows")
    if name=="backup9":
        return '<div class="steps9" aria-label="依次加入三组完整理由">'+''.join(f'<div><b>{n}</b><span>{t}</span><small>{x}</small></div>' for n,t,x in [("7","先取使命","刚好一组完整"),("7 + 11","再加一处答话","缺一项仍有路"),("7 + 11 + 12","再加出生报信","缺两项仍有路")])+'</div>'
    if name in {"forcecurve","paths9","fork9"}:
        height={"forcecurve":100,"paths9":130,"fork9":124}[name]
        label={"forcecurve":"当新增风险依次超过三格、五格和八格","paths9":"互引无出处、能走到原件、无限后退","fork9":"共同判断后，分两路证明身份"}[name]
        svg=[f'<svg viewBox="0 0 655 {height}" role="img" aria-label="{label}" class="diagram">']
        green,amber,dark,weak,pale="#186059","#9a5325","#143b3b","#dcebe5","#f4e8d5"
        def note(x,y,s,col=dark,z=16):
            svg.append(f'<text text-anchor="middle" x="{x}" y="{y}" font-size="{z}" fill="{col}">{e(s)}</text>')
        def box(x,y,w,h,col):
            svg.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="4" fill="{col}"/>')
        def line(path,col=green):
            svg.append(f'<path d="{path}" fill="none" stroke="{col}" stroke-width="2" stroke-linejoin="round"/>')
        if name=="forcecurve":
            dx=57
            for start,count,c,t in [(0,4,weak,"未必确信"),(4,2,pale,"确信"),(6,3,green,"只容许真"),(9,2,amber,"无解")]:
                x=14+dx*start
                box(x,42,dx*count-4,44,c)
                note(x+dx*count/2-2,70,t,"#fff" if start>5 else dark,17)
            for i in range(11):
                note(40+dx*i,29,str(i)+("+" if i==10 else ""))
        if name=="paths9":
            for x in [200,442]:line(f"M{x} 10v110","#dadbd2")
            for x in [37,235]:
                box(x,24,45,40,weak)
                box(x+102,24,45,40,weak)
                note(x+22,50,"甲");note(x+124,50,"乙")
                line(f"M{x+49} 35h48l-9 -5m9 5l-9 5M{x+98} 53h-48l9 -5m-9 5l9 5")
            line("M361 68v18l-5 -8m5 8l5 -8",amber)
            box(328,89,66,33,green)
            note(361,111,"原件","white")
            note(110,103,"只有互引",amber)
            note(270,110,"多一条路")
            for j,t in enumerate(["甲","乙","丙"]):
                x=456+59*j
                box(x,24,36,40,pale)
                note(x+18,50,t)
                line(f"M{x+36} 44h20l-6 -4m6 4l-6 4",amber)
            note(643,49,"…",amber);note(550,103,"一直往后找",amber)
        if name=="fork9":
            for x,y,w,c,t in [(6,41,120,weak,"答话 9 项"),(157,41,152,weak,"差遣 13 项"),(348,8,161,pale,"E14 和 E15"),(348,75,161,pale,"T01 至 T08"),(548,41,101,green,"身份")]:
                box(x,y,w,42,c);note(x+w/2,y+27,t,"#fff" if c==green else dark,17)
            line("M126 62h31l-8 -5m8 5l-8 5M309 62h19V29h20m-20 33v34h20M509 29h20v67h-20m20 -34h19l-7 -5m7 5l-7 5")
        return "".join(svg)+"</svg>"
    if name=="table82":
        return '<div class="grid listing">'+''.join(f'<a class="{"main" if int(n) in old else ""}" href="#p{pages["s"+n]["page"]}"><b>{n}</b>{title}<i>{len(ks.split())} 项</i></a>' for n,title,_,ks,*_ in rows("新局部"))+'</div>'
    if name=="loan":
        return '<div class="sequence"><div>先认身份<small>才能启动</small></div><span>于是认可<br>所说无误</span><div>拿这份保证<small>再加他的自认</small></div><span>于是又<br>得到</span><div>原来的身份<small>理由回到起点</small></div></div>'
    if name=="contact":
        return '<div class="sequence"><div>一位使徒<small>可在当地组以外</small></div><span>传授给</span><div>当地起点<small>在这里教人</small></div><span>再传授给</span><div>另一位成员<small>受派前往第一族群</small></div></div>'
    if name=="sites":
        return picture([(84,63,"河边",-25),(326,22,"五旬节",34),(565,63,"审判",-25)],[(0,1,"14",-2,-5,0),(1,2,"16",0,-5,0),(0,2,"15",0,7,1)],655,92,"河边到五旬节为 J14，河边到审判为 J15，五旬节到审判为 J16")
    if name=="comparisons":
        return picture([(66,39,"彼得",35),(253,20,"井边",33),(253,88,"公会",31),
            (411,20,"彼得",31),(411,88,"孩子",31),(582,20,"井边",31),(582,88,"公会",31)],
            [(0,1,"",0,0,1),(0,2,"",0,0,1),(3,5,"",0,0,0),(4,6,"",0,0,0)],655,132,"左边两条线共享彼得，右边两条线没有公共端点").replace("</svg>",'<path d="M326 15v101" stroke="#b9c5bf" stroke-width="1"/></svg>')
    if name=="ways":
        cases=rows("约旦")
        order={k:int(n) for n,k,*_ in cases}
        ensure(sorted(order.values())==list(range(1,18)),order)
        masks=[67552,104928,96736,88095,112671,75519,116479]
        if stats.get("finite",{}).get("jordan"):
            ensure(set(stats["finite"]["jordan"]["minimal"])==set(masks),"routes")
        captions=["同在五旬节","五旬节、审判","经河边相接","河边、审判","经五旬节相接","河边、五旬节","经审判相接"]
        t=[["从哪里相接","需要的编号（均省略 J）","项数"]]
        for c,mask in zip(captions,masks):
            idx=[i for i in range(1,18) if (mask>>(i-1))&1]
            t.append([c," ".join(f"{i:02}" for i in idx),str(len(idx))])
        return tdtable(t,"ways")
    if name=="counts":
        t=[["怎样排列","肯定一侧的十行","否定一侧的十行"],["甲　尽量分开前一侧","111 一行，110、101、011 各三行","111 三行，000 七行"],["乙　尽量合拢前一侧","111 七行，000 三行","111 一行，100、010、001 各两行，000 三行"]]
        return tdtable(t,"weights")
    if name=="core":
        center={2,6,7,11,12,13,14,15,16,20,21,25,26,28,29,31}
        t=rows("局部")
        ensure((center|{27})=={int(n) for n,*a in t if a[-1]!="-"},"principal")
        return '<div class="chipgroup">'+''.join(f'<a href="#p{pages["r"+n]["page"]}" class="{"dense" if int(n) in center else "light"}">{n}</a>' for n,*_ in t if int(n) in old)+'</div>'
    if name=="atlas":
        return '<div class="grid listing">'+''.join(f'<a class="{"main" if int(n) in old else ""}" href="#p{pages["r"+n]["page"]}"><b>{n}</b>{title}<i>{len(ks.split())} 项</i></a>' for n,title,_,ks,*_ in rows("局部"))+'</div>'
    if name=="delta83":
        d=rows("起点")
        items=[r for r in d if r[-1]=="改读"]
        ensure(len(items)==10 and len(d)==83,"83")
        t=[["编号","类","本版采用的说法","线索","归类"]]
        for n,k,kind,title,f,status,ref,tag in items:
            src="、".join(refname(r) for r in ref.split("; "))
            t.append([f'<a href="研究台.html#compare/{n}">{int(n):02}</a>',kind,e(title),e(src),{"contained":"内","context":"补","extra":"外"}[status]])
        return tdtable(t,"ledgergrid narrowgrid changes101")
    if name in ("infant","fouracts"):
        baby=name=="infant"
        xs=[65,234,409,582]
        nums=[11,16,17,21] if baby else [15,24,37,46]
        steps=["报出称号","找到婴孩","传开这话","取名耶稣"] if baby else ["交付","钉十字架","断气","安葬"]
        nodes=[(x,51,a,-22) for x,a in zip(xs,steps)]
        fig=picture(nodes,[(i,i+1,"",0,0,0) for i in range(3)],655,98,"路加福音第 2 章" if baby else "马可福音第 15 章")
        return fig.replace("</svg>",''.join(f'<text text-anchor="middle" x="{x}" y="84" font-size="16" fill="#985127">第 {n} 节</text>' for x,n in zip(xs,nums))+"</svg>")
    if name=="threepaths":
        return tdtable([["从哪一处出发","本段特有","两段共用","一路要几项"],
                        ["报信给牧羊人","12 项","不涉及","12 项"],["井边的回答","8 项","同一组 3 项","11 项"],["公会的回答","8 项","同一组 3 项","11 项"]],"triplepath")
    if name=="fourneeds":
        return tdtable([["选项","第零级","第一级","第二级","第三级"]]+[[t]+['<b class="hole">缺</b>' if i==j else "可" for j in range(4)] for i,t in enumerate(["其他","父","耶稣","圣灵"])],"quad")
    if name=="sixcases":
        fig='<svg viewBox="0 0 655 175" role="img" aria-label="六种用法之间的七个单向推论" class="diagram">'
        for j,y in enumerate((40,135)):
            for i,x in enumerate((103,327,551)):
                if i<2:
                    c="#21695c" if i==0 else "#99501d"
                    fig+=f'<path stroke="{c}" fill="none" stroke-width="2.6" d="M{x+85} {y} h51 m-10 -7 l10 7 -10 7"/>'
                if j==0:
                    fig+=f'<path stroke="#21695c" fill="none" stroke-width="2.6" d="M{x} {y+26} v42 m-7 -10 l7 10 7 -10"/>'
                label=(("塞鲁士","所罗门","最终王位"),("扫罗","大卫","最终王位与圣灵"))[j][i]
                fig+=f'<rect x="{x-84}" y="{y-24}" width="168" height="48" rx="6" fill="{"#176157" if i==2 and j else "#e0eae4"}"/><text text-anchor="middle" x="{x}" y="{y+6}" font-size="17" fill="{"white" if i==2 and j else "#1d3339"}">{label}</text>'
        return fig+'</svg>'
    if name.startswith("delta"):
        labels={"contained":"内","context":"补","extra":"外"}
        a,b=rows("直读"),rows("全题")
        if name=="delta84": change=[r for r in a if r[-1]=="四幕"]
        if name=="delta101": change=[r for r in b if r[-1] in ("另读","替46")]
        if name=="delta17": change=[r for r in b if r[-1]=="同107"]
        ensure(len(change)=={"delta84":3,"delta101":10,"delta17":17}[name],name)
        t=[["编号","类","采用的说法","对照","归类"]]
        for n,k,kind,title,f,status,ref,tag in change:
            src="、".join(refname(r) for r in ref.split("; "))
            if n in ("57","58"): src="可 15 四处"
            t.append([f'<a href="研究台.html#compare/{n}">{int(n):02}</a>',kind,e(title),e(src),labels[status]])
        return tdtable(t,"ledgergrid narrowgrid changes"+name[5:])
    if name=="network":
        return picture([(58,66,"诗二受膏者",-21),(200,66,"锡安王",-21),(319,25,"权杖",37),(488,25,"受邀者",37),
                        (599,100,"高举之职",-24),(358,140,"大卫王位",34),(90,140,"诗十八受膏者",34)],
                        [(0,1,"K",0,0,0),(1,2,"A",0,0,1),(2,3,"B",0,0,1),(3,4,"C",0,0,1),
                        (1,5,"H",0,0,0),(5,4,"O",0,0,0),(6,5,"S",0,0,0)],655,187,"七个等号与两首诗的王职")
    if name=="ties":
        return picture([(181,42,"王职人选",-18),(316,42,"得力者",-18),(451,42,"受托者",-18),(587,42,"宣讲者",-18),
                       (50,42,"祭司",-18),(316,96,"得力的使命",30),(451,96,"受托的使命",30),(587,96,"完成的使命",30)],
                       [(0,1,"",0,0,0),(1,2,"",0,0,0),(2,3,"",0,0,0),(0,4,"",0,0,1),(5,6,"",0,0,0),(6,7,"",0,0,0)],655,142,"五处人物指称和三处使命指称")
    if name=="days": return tdtable([["两本都没有空位","今天","明天","以后每一天"],["第一本","甲","甲","甲"],["第二本","甲","乙","乙"]])
    if name=="sequence":return '<div class="sequence"><div>今日<small>活着，也在位</small></div><span>生命延续<br>任期保持</span><div>明日<small>活着，也在位</small></div><span>同理再走<br>任意多步</span><div>所查那天<small>仍是同一位</small></div></div>'
    if name=="delay":return tdtable([["若死亡是第一日","最早再活","升天日","满足 90 项"],["甲","第二日","第五日","可以"],["乙","第三日","第五日","可以"],["丙","第十日","第十日","可以"]])
    if name=="scene":
        return picture([(61,55,"交付",-24),(232,55,"钉十架",-24),(415,55,"断气",-24),(584,55,"安葬",-24)],
            [(0,1,"",0,0,0),(1,2,"",0,0,0),(2,3,"",0,0,0)],655,75,"马太福音第 27 章的四个位置").replace("</svg>",''.join(f'<text text-anchor="middle" x="{x}" y="93" font-size="16" fill="#985127">第 {n} 节</text>' for x,n in zip([61,232,415,584],[26,35,50,60]))+"</svg>").replace("655 75","655 105")
    if name=="marks":
        return tdtable([["本次采用的特点","所罗门诗篇","昆兰","路加／使徒行传"]]+[r[1:] for r in rows("用词")],"marks")
    if name=="exchange":
        return tdtable([["比较整组","两份的共同七项","圣灵加力","五项行动","后代与杖"],["所罗门诗篇","有","有","有","未列"],["昆兰材料","有","未列","未列","有"],["后来记载","有","有","未列","未列"]],"exchange")
    if name=="number":
        return '<div class="bigcount">97 <span>×</span> 2<sup>24</sup> <span>＝</span> 1,627,389,952<small>原来 31 题能够同时实现的真假组合数</small></div>'
    if name=="eight":return tdtable([["编号","要你接受的完整判断","阅读线索"]]+[[f"{i:02}",k,z] for i,(k,z) in enumerate(cfg["eight"],1)],"eight")
    if name=="grid":return '<div class="grid">'+"".join(f'<a class="{"main" if int(n) in old else ""}" href="#p{pages["q"+n]["page"]}"><b>{n}</b>{e(t)}</a>' for n,t in titles.items())+'</div><div class="muted">深色为旧 22 题，浅色为另 9 题。可点击题目跳转。</div>'
    if name=="contents":
        keys="why circle fourrules alias9 costly request9 loop9 backup9 savings finitebridge eleven reuse9 price9 atlas82 return10 alias10 name10 erasure river atlas firstseven whole101 readcards log7 verify".split()
        return '<div class="contents">'+"".join(toc_link(k) for k in keys)+"</div>"
    if name=="receipt":
        if stats.get("status")!="PASS":return '<div class="alert">内部校排稿，等待全量复查通过。</div>'
        parts=[["项目","本次复验范围或结果"],["具名定理与引理",f'{stats["theorems"]:,} 项，{stats["modules"]} 个本册模块'],
            ["含实际导入的前置模块",f'{stats["whole"]["PROJECT_MODULES"]} 个模块，重放 {stats["whole"]["REPLAYED_SAFE_CONSTANTS"]:,} 个安全声明'],
            ["源码与字段",f'{len(stats["fields"])} 类数据结构未夹带证明字段，新增逻辑公理 0 条'],
            ["经文与表格",f'{stats["references"]["literals"]} 条带出处的文本逐字相符，{stats["references"]["examples"]} 项表格检查通过'],
            ["故意写错的对照题",f'{len(stats["rejected"])} 题全部拒绝，更正后全部通过']]
        return tdtable(parts,"receipt")
    raise ValueError(name)

def admit(tag,section,title,body,refs,kind="essay"):
    ensure(tag not in pages,tag)
    pages[tag]={"id":tag,"part":section,"title":title,"body":body,"refs":refs,"page":len(pages)+1,"kind":kind}
def parse():
    for segment in read(DOC/"读本.md").strip().lstrip("@").split("\n@"):
        head,*lines=segment.splitlines()
        tag,section,title,*refs=head.split("|")
        lines=[v for v in lines if v.strip()]
        add=lines.pop() if lines[-1] in ("%cards","%ledger","%atlaspages","%tablepages82") else ""
        admit(tag,section,title,lines,refs[0].split() if refs else [],"cover" if tag=="cover" else "essay")
        if add in ("%atlaspages","%tablepages82"):
            current=add=="%tablepages82"
            group="Screen.ByQuestion." if current else "Rooted.Local."
            chart=rows("新局部" if current else "局部")
            ensure(len(chart)==23 and set(int(a[0]) for a in chart)==(old|{5}),"new chart")
            for entry in chart:
                n,title,pf,*_=entry
                label=("附带结果" if n=="05" else "原 22 题")
                admit(("s" if current else "r")+n,("82" if current else "83")+" 项逐题　/　"+label,titles[n],entry,[group+pf,group+"exact"],"revised")
        if add=="%cards":
            for n,title,q,p,y,l,h in allq:
                part="旧 22 题" if int(n) in old else "另 9 题"
                admit("q"+n,"逐题推导　/　"+part,title,[n,q,p,y,l,h],["Focus.small"+n,"Focus.need"+n],"question")
        if add=="%ledger":
            # Keep page boundaries aligned with the topics.
            ranges=[(1,13,"共同根据与祈祷"),(16,25,"造物、名字与荣耀"),(26,35,"关系、使命与受孕"),(36,48,"两种本性与代表资格"),(49,59,"交付、十架与安葬"),(60,70,"死亡、见证与生命"),(71,81,"得荣、审判与王位"),(82,90,"圣灵、敬拜与称主"),(91,101,"说话、传授与合一"),(102,111,"差遣、洗礼与复起"),(112,118,"等候与新创造")]
            ids=[]
            for i,(a,b,title) in enumerate(ranges,1):
                items=[r for r in rates if a<=int(r[0])<=b]
                ids.extend(items)
                admit("l"+str(i),"附录　/　输入原句",title,items,["Plain.ready","FinalAudit.check","Refund.answer"],"ledger")
            ensure(ids==rates,len(ids))
            update=[r for r in latest if r[-1]=="改读"]
            ensure(len(update)==23,len(update))
            for i,(a,b,h) in enumerate([(0,8,"孩子、使命和本性"),(8,16,"生命、王权和圣灵"),(16,23,"敬拜、言说和新创造")],1):
                admit("n"+str(i),"附录　/　88 项版",h,update[a:b],["CloseRead.balance","CloseRead.difference"],"narrow")
    ensure(len(allq)==31 and list(titles)==list(minima),len(titles))
    return pages

def ledger(pg):
    labels={"contained":"内","context":"补","extra":"外","-":"—"}
    t=[["编号","类","这项究竟要求什么","对照","31 题","22 题"]]
    for r in pg["body"]:
        n,id,kind,title,term,full,base,short,folio,*_=r
        src=refname(prior[int(n)-1][3])
        display=title if n!="71" else "按所采读法，升天的是道所指的那一位"
        t.append([f'<a href="研究台.html#input/{n}">{int(n):02}</a>',kind,e(display),e(src),labels[full],labels[short]+(" *" if r[11]!="-" else "")])
    caption='<p class="guide">列出全表 107 项的用语。最后两列分别把它与 31 题及 90 项版的旧 22 题对照。</p>'
    change=''.join(f'<p class="change"><b>* {r[0]}　</b>{e(r[10])}</p>' for r in pg["body"] if r[11]!="-")
    detail='<p class="keyline">内　目标本身能推出　　补　还要背景　　外　额外要求　　—　未选</p>'
    if pg["id"]=="l11":
        change+='<div class="call">编号里的空位　初表移出的 11 项为 02、07、09、14、15、20、43、76、95、96、104。研究台保留初版及改写记录。注意恢复旧要求时要补的 11 项是另一份清单。</div>'
    return caption+tdtable(t,"ledgergrid")+detail+change

def narrower(pg):
    labels={"contained":"内","context":"补","extra":"外","-":"—"}
    t=[["编号","类","改用这一句","对读","新表"]]
    for n,k,kind,title,f,status,ref,tag in pg["body"]:
        src="、".join(refname(r) for r in ref.split("; "))
        t.append([f'<a href="研究台.html#input/{n}">{int(n):02}</a>',kind,e(title),e(src),labels[status]])
    h='<p class="guide">在 90 项版上换用以下三页共 23 句，停用 19 和 87。其余 65 项沿用，含 64、70 的换用说法。这里的编号仍是初始编号。</p>'
    if pg["id"]=="n1":
        after="19　不再要求受孕与分娩两份记录里的孩子为同一个对象。用 18 与 36 在受孕记录上对齐名字，另在分娩记录中核查母亲、童女、先后和来源。"
    elif pg["id"]=="n2":
        after="87　不再要求从父发出者全都彼此相同。第 86 项的两个关系要同时满足。它在 85、88 给定以后，仍然等于原来的第 24 题。"
    else:
        after="新表有 63 项为“内”，3 项为“补”，22 项为“外”。给齐 88 项后，若还想恢复旧 90 项的全部强度，可按“少两行”一节补回十八处原来的要求。"
    return h+tdtable(t,"ledgergrid narrowgrid")+'<div class="call">'+after+'</div>'

def card(pg):
    n,q,p,y,l,h=pg["body"]
    primary,extra=minima[n]
    def bar(xs,title):
        toks=" ".join(f'<a href="#p{next(p["page"] for p in pages.values() if p["kind"]=="ledger" and slot[i] in p["body"])}">{int(i):02}</a>' for i in xs)
        return f'<div><b>{title} {len(xs)} 项</b><span>{toks}</span></div>'
    amounts={c:sum(slot[key][2]==c for key in primary) for c in "文理解信"}
    desc="　·　".join(f'{t} {amounts[k]}' for k,t in zip("文理解信",["文本","原理","解释","信仰"]) if amounts[k])
    foot=bar(primary,"最短")
    if extra: foot+=bar(extra,"另路")
    return f'<p class="lead">{e(q)}</p><h3>顺着理由走</h3><p>{inline(p)}</p><p>{inline(y)}</p><h3>哪些话要先相信</h3><p>{inline(l)}</p><div class="alert">{inline(h)}</div><div class="route">{foot}<aside>首条路线　{desc}</aside><small>从 107 项中单独求此题，未计 A0。编号可跳到卷末清单。</small></div>'

def revised(pg):
    n,title,pf,base,lean,proof,warning,exclusive=pg["body"]
    current=pg["id"][0]=="s"
    detail={r[0]:r for r in rows("辨认" if current else "起点")}
    keys=base.split()
    goals=rows("新局部" if current else "局部")
    uses=lambda j:[r[0] for r in goals if j in r[3].split() and r[0]!=n]
    ask=next(v[2] for v in allq if v[0]==n)
    ask={
        "03":"任意两个不同情境，父的本体能否分辨？若别处能提供某项机会，它是否也能提供？",
        "12":"在所生孩子的记录里，能说明母亲、童贞、先后与来源吗？另在受孕记录里，所指者能认作道吗？",
        "14":"每次只查第零级和任意两级需要，如何得到一位能承担每一级的中保？",
        "16":"能否认出断气栏和安葬栏的同一人，确认安葬和为罪的解释，并推出范围内每个人得医治且至少有一例？",
        "24":"保惠师从父而来，又受耶稣差遣。什么条件才能把他认作圣灵，并保证没有另一位同时具备这两种关系？"
    }.get(n,ask)
    if current and n=="20": ask="耶稣审判所论的每个人，且其中确有不同的活者与死者吗？"
    if current and n=="14": ask="一批一批地找人，如何得到同一位能承担每一级需要的中保？"
    t=[["项","类","这一题具体用到的判断","对读","共用的别题"]]
    for i in keys:
        _,_,kind,desc,_,_,ref,_=detail[i]
        src="、".join(refname(r) for r in ref.split("; ")) if i not in ("57","58") else "可 15 四幕"
        targets=" ".join(f'<a href="#p{pages[pg["id"][0]+j]["page"]}">{j}</a>' for j in uses(i)) or "—"
        t.append([f'<a href="研究台.html#compare/{i}">{int(i):02}</a>',kind,e(desc),e(src),targets])
    count=len(keys)
    density="short" if count<=6 else "medium" if count<=8 else "long" if count<=11 else "tight"
    note=""
    if n in ("01","25"): note="另知有一个情境，少 22。"
    if n=="20": note="另知有两个人，少 98。"
    if n=="05": note="附带得到，不在原 22 题内。"
    atlas="atlas82" if current else "atlas"
    tag=f'<div class="rinfo"><b>最少 {count} 项</b>　{note}<a href="#p{pages[atlas]["page"]}">返回{82 if current else 83} 项逐题</a></div>'
    return f'<div class="topic {density}"><p class="lead">{e(ask)}</p>'+tag+tdtable(t,"rlist")+'<h3>怎样推到这一步</h3><p>'+e(proof)+'</p><div class="alert">'+e(warning)+'</div></div>'

def cover():
    art='''<svg viewBox="0 0 620 276" class="coverart" role="img" aria-label="两条证据路径在同一身份问题交会">
    <g fill="none" stroke="#d7bc84" stroke-width="1.25">
    <circle cx="420" cy="137" r="123"/><circle cx="420" cy="137" r="96" opacity=".45"/>
    <path d="M15 214 L165 65 L290 153 L420 137 H601 M15 214 L165 214 L290 153 M165 65 L420 137 M420 14 V260"/>
    <path d="M15 214 L290 153 L601 137" stroke-dasharray="4 6"/>
    </g><g fill="#12383c" stroke="#ecd49f" stroke-width="2">'''
    for x,y in [(15,214),(165,65),(165,214),(290,153),(420,137),(601,137)]:
        art+=f'<circle cx="{x}" cy="{y}" r="6"/>'
    return art+'''</g><circle cx="420" cy="137" r="3" fill="#efd99e"/></svg>'''

def body(pg):
    if pg["kind"]=="revised":return revised(pg)
    if pg["kind"]=="question":return card(pg)
    if pg["kind"]=="ledger":return ledger(pg)
    if pg["kind"]=="narrow":return narrower(pg)
    if pg["kind"]=="cover":
        return '''<div class="coverlabel"><b>道与证明</b><span>第五册　/　身份、选择与再来</span></div><div class="covertitle">认出基督</div>
        <div class="subtitle">怎样避开循环论证，重新审查<br>二十二条原来必须直接接受的教义</div>'''+cover()+'''
        <div class="coverquestion">怎样避免先假定耶稣是基督？<br>有了圣灵，为何还盼望子再来？</div>
        <div class="coverend"><span>2026 年 12 月 28 日</span><span>Lean 4　·　中文读本</span></div>'''
    lines=pg["body"]
    content=[]
    i=0
    while i<len(lines):
        v=lines[i];i+=1
        if v.startswith("="):
            group=[[inline(a) for a in v[1:].split("|")]]
            while i<len(lines) and lines[i].startswith("="):
                group.append([inline(a) for a in lines[i][1:].split("|")]);i+=1
            ensure(len(set(map(len,group)))==1,group)
            content.append(tdtable(group))
        elif v.startswith("%"):content.append(graphic(v[1:]))
        elif v.startswith("-"):
            group=[v[1:]]
            while i<len(lines) and lines[i].startswith("-"):
                group.append(lines[i][1:]);i+=1
            content.append("<ol>"+"".join("<li>"+inline(x)+"</li>" for x in group)+"</ol>")
        else:
            code=v[0]
            styles={">":("p","lead"),"#":("h3",""),"+":("div","call"),"!":("div","alert"),"~":("p","muted")}
            el,cl=styles.get(code,("p",""))
            text=inline(v[1:] if code in styles else v)
            content.append(f'<{el} class="{cl}">{text}</{el}>')
    return "".join(content)

def page(pg):
    k=pg["id"];n=pg["page"]
    if k=="cover":return '<article class="cover" id="p1" data-key="cover">'+body(pg)+'</article>'
    proofs=[]
    for item in pg["refs"]:
        ensure("Basis."+item in trace,(k,item))
        proofs.append(f'<a href="研究台.html#proof/{item}">{item}</a>')
    pf='　·　'.join(proofs)
    if not proofs: pf='道与证明　/　第五册'
    title=e(pg["title"])
    if pg["kind"] in ("question","revised"):title=f'<i>{k[1:]}</i>'+title
    return f'''<article id="p{n}" data-key="{k}" class="{pg["kind"]}">
    <header><div><b>道与证明</b><span>05</span>认出基督</div><div>{pg["part"]}</div></header>
    <section class="body"><h2>{title}</h2>{body(pg)}</section>
    <footer><div>{pf}</div><a class="num" href="#p3">{n:02}</a></footer></article>'''

def render():
    nav='''<nav><div><a href="#p1" class="brand">道与证明　/　第五册</a><a href="#p3">目录</a><a href="#p'''+str(pages["atlas82"]["page"])+'''">逐题</a>
      <a href="研究台.html" class="study">打开研究台</a><a href="../研究进度.html">进度</a><a href="../output/pdf/认出基督.pdf">PDF</a></div></nav>'''
    return '''<!doctype html><html lang="zh-CN"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
    <meta name="description" content="结合三位一体查再来，从答话、选择与使命查验身份，重审二十二道旧题中的前提。">
    <title>认出基督　·　道与证明 第五册</title><style>'''+read(DOC/"纸面.css")+"</style></head><body>"+nav+'<main>'+"\n".join(page(v) for v in pages.values())+"</main></body></html>"

def setup(draft=False):
    global stats,trace,reference
    stats=load(VER/"result.json")
    if draft:
        trace=load(HERE/".lake/pre.json")
        reference=load(HERE/".lake/refs-pre.json")
    else:
        ensure(stats["status"]=="PASS","Verification not complete")
        import verify
        ensure(load(VER/"inputs.json")==verify.manifest(),"Stale verification")
        trace=load(VER/"trace.json")
        reference=load(VER/"references.json")
        ensure(len(trace)==stats["theorems"],"Incorrect index")
    pages.clear()
    parse()
    ensure(old==set(load(VER/"result.json")["finite"]["patterns"]["prior"]) if not draft else len(old)==22,"Different target set")

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--draft",action="store_true")
    ap.add_argument("--check",action="store_true")
    args=ap.parse_args()
    setup(args.draft)
    html=render()
    ensure(not re.search(r"\{\{\w+\}\}",html),"Unresolved page")
    p=HERE/(".lake/book-pre.html" if args.draft else "开始阅读.html")
    if args.check: ensure(html==read(p),"Changed reader")
    else: save(p,html)
    print("reader",len(pages),"pages",len(html),"characters",len(trace),"theorems")
if __name__=="__main__":
    main()
