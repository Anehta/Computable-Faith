"""Compose the illustrated third book and its entirely local proof reader."""
from __future__ import annotations
from html import escape
import argparse
import json
import re
from pathlib import Path
from hashlib import sha256

import lookup
from draw import DRAW,cover
from verify import ROOT,VER,ensure,manifest

DOC = ROOT/"docs"
HTML = ROOT/"开始阅读.html"
PDF = ROOT.parent/"output/pdf/存在的内在结构.pdf"
CH = ["开篇　先看本轮结果","一　我们怎么走到这里","二　存在与变化","三　有没有同一位","四　为什么会有三","五　从我到别人","六　时间与再现","七　怎样知道以后","八　回到基督"]
TIGHT = set()
AIRY = set("answer why setup blank rebuild alone every finite colors support stairs three scope guest desk reports coding words pace cycle weak fresh cap bounds shift joint zero oldthree oldday limits results audit onward".split())
HISTORY_COUNT = 30
QUOTE = "如果在所有符合你设定的公理的可能世界里，某个结论都必然成立，那么这个结论就是这些公理的逻辑后果。"

def read(path):
    return path.read_text("utf8")


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def load():
    r=json.loads(read(VER/"result.json"))
    ensure(r["status"]=="PASS" and r["comparison"],"Run the full comparison first")
    ensure(manifest()==json.loads(read(VER/"inputs.json")),"Changed proof inputs")
    trace=json.loads(read(VER/"trace.json"))
    entries={k.removeprefix("Eidos."):dict(v) for k,v in trace.items()}
    for k,e in r["comparison"]["index"].items():
        entries[k]={**e,"foundations":r["comparison"]["foundations"][k],"uses":[]}
    pairs = [v.split("\t",1) for v in read(DOC/"逐条白话.txt").splitlines() if v.strip()]
    gloss = dict(pairs)
    ensure(set(gloss)==set(entries) and len(pairs)==len(entries),"Missing a theorem explanation")
    ensure(len(set(gloss.values()))==len(gloss),"Repeated explanation")
    files={e["path"]:read(ROOT/e["path"]) for e in entries.values()}
    for key,row in entries.items():
        row["uses"]=[n.removeprefix("Eidos.") for n in row["uses"]]
        row["plain"]=gloss[key]
        ensure(len(re.findall("[一-鿿]", row["plain"]))>=10,"Short gloss "+key)
        src=files[row["path"]].splitlines()
        start=row["line"]-1
        end=start+1
        while end<len(src) and (not src[end].strip() or src[end][0].isspace() or
                                src[end].startswith(("    ","|","where","  "))):
            end+=1
        row["stop"]=end
        ensure(src[start].startswith("theorem ") and key.endswith(src[start].split()[1]),key)
    body=read(DOC/"正文.txt")
    for key,n in {"named":r["theorems"],"safe":r["kernel"]["REPLAYED_SAFE_CONSTANTS"],
                  "compare":r["comparison"]["theorems"],"wrong":len(r["rejected"]),
                  "worlds":r["finite"]["worlds"]["families"],"tables":r["finite"]["tables"]["total"],
                  "runs":r["finite"]["clocks"]["readings"],"laws":r["finite"]["clocks"]["laws"],
                  "crosssafe":r["comparison"]["kernel"]["REPLAYED_SAFE_CONSTANTS"]}.items():
        body=body.replace("{{"+key+"}}",f"{n:,}")
    chunks=re.split(r"(?m)^# ",body)[1:]
    pages=[]
    for i,part in enumerate(chunks):
        head,*lines=part.strip().splitlines()
        sid,chap,title=head.split("|")
        ensure(re.fullmatch("[a-z]+",sid),sid)
        pages.append(dict(sid=sid,ch=int(chap),title=title,lines=lines,num=2 if i==0 else i+3))
    ensure(len(pages)>30 and len({p["sid"] for p in pages})==len(pages),"Page list")
    groups=lookup.organise(entries,pages)
    return r,entries,files,pages,groups


def fmt(s):
    out=escape(s)
    out=re.sub(r"\*\*([^*]+)\*\*",r"<strong>\1</strong>",out)
    return re.sub(r"\[\[(\w+) ([^]]+)\]\]",r'<a href="#\1">\2</a>',out)


def opening():
    return ('<section class="sheet cover" id="cover"><div class="imprint"><span>道与证明　第三册</span>'
            '<span>形式化研究　／　中文通读本</span></div><div class="front">'
            '<h1>存在的<span>内在结构</span></h1><div class="sub">只从“有”出发，能否必然认出基督？</div>'
            '<div class="art">'+cover()+'</div>'
            '<div class="intro">一种共同的性质，能不能指向同一位？<br>有限几天的记录，什么时候足以推出永远？</div>'
            '<p class="tagline">研究进度与白话推导　·　附 Lean 4 逐条查阅</p></div>'
            '<div class="bottom"><a href="#answer">先读答案　02</a><a href="#index">全书目录　03</a>'
            '<span>2026　／　12</span></div></section>')


def wrap(key,chap,num,title,content,refs):
    flavor="compact" if key in TIGHT else "spacious" if key in AIRY else ""
    flavor+=(" readerguide" if key.startswith("ref") else "")
    if key.startswith("ref"):
        count=content.count('class="entry"')
        flavor+=" shortnotes" if count<=8 else f" notes{count}"
    return (f'<section id="{key}" class="sheet {flavor}"><header class="running">'
            '<a href="#cover"><i class="sign"></i>存在的内在结构</a>'
            f'<strong>{chap}</strong></header><div class="content"><h1>{title}</h1>{content}</div>'
            f'<footer>{refs}<div class="folio"><span>道与证明　卷三<i>／</i><a href="#index">目录</a><i>／</i><a href="#lookup">证明白话索引</a></span>'
            f'<strong>{num:02d}</strong></div></footer></section>')


def toc(pages):
    a=['<blockquote class="intro">想看证明是怎么一步步改出来的，请从第 6 页读起。只想试一个反例，可以先翻到转盘那一页。</blockquote><div class="contents">']
    for j in range(1,len(CH)):
        a.append(f'<article class="chapter"><h2>{CH[j]}</h2>')
        for p in pages:
            if p["ch"]==j:
                a.append(f'<a href="#{p["sid"]}"><span>{p["title"]}</span><span>{p["num"]:02d}</span></a>')
        a.append("</article>")
    a.append('</div><div class="guide"><p>页脚的英文名能直接跳到白话解释。附录从 <a href="#lookup">第 '+str(len(pages)+3)+' 页</a> 开始。离线阅读页另附实验与完整源码。</p></div>')
    return wrap("index","阅读指引",3,"目录","".join(a),"")


def journal(first,last):
    import progress
    data=progress.load()
    ensure(0<first<=last<=HISTORY_COUNT<=len(data),"History range")
    records=[]
    summaries=read(DOC/"进度摘录.txt").strip().splitlines()
    ensure(len(summaries)==HISTORY_COUNT,"History size")
    for row in data[first-1:last]:
        i=row["id"]
        tm=row["when"][11:16]
        headline,detail=summaries[i-1].split("|")
        records.append(f'<li><span><b>{i:02d}</b>　{tm}</span><div><strong>{escape(headline)}</strong>　{escape(detail)}</div></li>')
    return '<ul class="journal">'+"".join(records)+'</ul>'


def article(p,proofs):
    a=[];refs=[];items=[];rows=[]
    def flush():
        if items:
            a.append("<ol>"+"".join(f"<li>{fmt(i)}</li>" for i in items)+"</ol>")
            items.clear()
        if rows:
            width=len(rows[0])
            ensure(all(len(x)==width for x in rows),rows)
            def cols(row,t):
                return "<tr>"+"".join(f"<{t}>{fmt(v)}</{t}>" for v in row)+"</tr>"
            style="six" if width>=5 else ""
            a.append(f'<table class="{style}"><thead>'+cols(rows[0],"th")+"</thead><tbody>"+
                     "".join(cols(row,"td") for row in rows[1:])+"</tbody></table>")
            rows.clear()
    for l in p["lines"]:
        line=l.strip()
        if not line:continue
        if line.startswith("+ "):
            if rows:flush()
            items.append(line[2:]);continue
        if line.startswith("|"):
            if items:flush()
            rows.append(line[1:].split("|"));continue
        flush()
        txt=line[2:]
        if line.startswith("^ "):a.append(journal(*map(int,txt.split("-"))))
        elif line.startswith("> "):a.append('<blockquote class="intro">'+fmt(txt)+'</blockquote>')
        elif line.startswith("## "):a.append(f'<h2>{fmt(line[3:])}</h2>')
        elif line.startswith("? "):a.append(f'<aside>{fmt(txt)}</aside>')
        elif line.startswith("~ "):a.append(f'<div class="follow">{fmt(txt)}</div>')
        elif line.startswith("! "):
            plain,formula=txt.split("|")
            ensure(len(re.findall("[一-鿿]",plain))>=15 and formula,txt)
            a.append(f'<div class="plainbox"><div class="explain">{fmt(plain)}</div>'
                     f'<div class="symbols">{fmt(formula)}</div></div>')
        elif line.startswith("% "):
            key,cap=txt.split("|")
            a.append(f'<figure data-plate="{key}">{DRAW[key]()}<figcaption>{fmt(cap)}</figcaption></figure>')
        elif line.startswith("& "):
            lab,caption=txt.split("|")
            a.append(f'<button class="play" type="button" data-lab="{lab}">动手试　{fmt(caption)}</button>')
        elif line.startswith("@ "):
            for name in txt.split():
                ensure(name in proofs,"Unknown proof "+name)
                proofs[name].setdefault("pages",[]).append([p["sid"],p["title"],p["num"]])
                refs.append(f'<a href="#proof/{name}" data-proof="{name}">{name}</a>')
        else:a.append(f'<p>{fmt(line)}</p>')
    flush()
    ensure(refs or p["sid"].startswith("progress"),p["sid"])
    foot='<div class="refs"><span>LEAN 4</span>'+"".join(refs)+'</div>'
    if not refs:foot='<div class="refs historynote">研究手记　／　编号与本地《研究进度》一一对应</div>'
    return wrap(p["sid"],CH[p["ch"]],p["num"],p["title"],"".join(a),foot)


def compose():
    _,proofs,files,pages,groups=load()
    page_html=[article(p,proofs) for p in pages]
    page_html.insert(1,toc(pages))
    page_html.insert(0,opening())
    page_html.append(wrap("lookup","附录　按题目查",len(pages)+3,"每条证明说了什么",lookup.directory(groups),""))
    for g in groups:
        body,nav=lookup.page(g,proofs)
        page_html.append(wrap(g["sid"],"逐条查阅　／　"+("跨册对照" if g["names"][0].startswith("Calibration.") else "独立研究"),
                              g["num"],g["title"],body,nav))
    opts=''.join(f'<option value="{p["sid"]}">{p["num"]:02d}　{escape(p["title"])}</option>' for p in pages)
    nav=('<nav aria-label="本册导航"><a class="home" href="#cover">存在的内在结构</a>'
         '<a href="#index">目录</a><a href="../研究进度.html">研究进度</a><a href="../从存在出发/开始阅读.html">第二册</a><button type="button" id="math" aria-pressed="false">只读中文</button>'
         '<button type="button" id="prooflist">查证明</button>'
         '<a href="../output/pdf/存在的内在结构.pdf">PDF</a>'
         '<select id="jump" aria-label="跳至指定页"><option value="">跳到某一页</option><option value="lookup">证明白话索引</option>'+opts+'</select></nav>')
    d='<dialog id="dialog" class="modal" aria-labelledby="caption"><header><strong id="caption"></strong><button type="button" id="closeDialog">关闭</button></header><div id="inside"></div></dialog>'
    payload=json.dumps({"proofs":proofs,"files":files},separators=(',',':'),ensure_ascii=False).replace("<",r"\u003c")
    doc=('<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><title>存在的内在结构 · 道与证明 第三册</title>'
         '<meta name="viewport" content="width=device-width,initial-scale=1"><style>'+read(DOC/"排版.css")+
         '</style></head><body>'+nav+'<main>'+"\n".join(page_html)+'</main>'+d+
         '<script type="application/json" id="theorems">'+payload+'</script><script>'+read(DOC/"实验.js")+
         '</script></body></html>\n')
    ensure(QUOTE in doc and "{{named}}" not in doc and not re.search(r"\{\{[a-z]+\}\}",doc),"Missing plain definition")
    return doc


LAYOUT="""() => [...document.querySelectorAll('section.sheet')].map(e=>{
  const r=e.getBoundingClientRect(),f=e.querySelector('footer,.bottom').getBoundingClientRect();
  const b=e.querySelector('.content,.front').getBoundingClientRect();
  const lost=Math.round(r.bottom-f.bottom-13*96/25.4);
  const space=lost<0?lost:Math.round(f.top-b.bottom);
  const bad=[...e.querySelectorAll('h1,h2,table,svg,td,th,p,aside,blockquote,.symbols,.refs,.explain,li')].filter(x=>
    x.scrollWidth>x.clientWidth+1 || x.getBoundingClientRect().right>r.right-62);
  return {id:e.id,gap:space,bad:bad.map(x=>x.textContent.slice(0,25))};
})"""


def open_book(c,errors):
    page=c.new_page()
    page.on("pageerror",lambda e: errors.append(str(e)))
    page.on("request",lambda r: errors.append(r.url) if r.url.startswith(("http://","https://")) else None)
    page.emulate_media(media="print")
    page.goto(HTML.as_uri())
    page.evaluate("document.fonts.ready")
    return page


def layout(p,log=False):
    checks=p.evaluate(LAYOUT)
    if log:
        print(" ".join(f"{k['id']}={k['gap']}" for k in checks))
    return [k for k in checks if k["gap"]<0 or k["bad"]]


def prepare_print(p):
    p.evaluate("""() => {
      window.bookNotes=Object.fromEntries(Object.entries(JSON.parse(document.querySelector('#theorems').textContent).proofs).map(([k,v])=>[k,v.anchor]));
      document.querySelectorAll('nav,.play,dialog,script').forEach(e=>e.remove());
      document.body.classList.remove('hide');
      for (const a of document.querySelectorAll('a[data-proof]')) {
        const data=window.bookNotes;
        if(a.closest('footer') && data) a.setAttribute('href','#'+data[a.dataset.proof]);
        else a.removeAttribute('href');
      }
    }""")


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--layout",action="store_true")
    ap.add_argument("--pdf",action="store_true")
    ap.add_argument("--check",action="store_true")
    opt=ap.parse_args()
    html=compose()
    if opt.check:
        ensure(HTML.read_bytes()==html.encode("utf8"),"Regenerate the HTML file")
    else:
        HTML.write_text(html,"utf8",newline="\n")
    if opt.layout or opt.pdf:
        from localbrowser import chromium
        with chromium() as c:
            errors=[]
            page=open_book(c,errors)
            prepare_print(page)
            out=layout(page,True)
            if out:print("Out of bounds",out)
            if opt.pdf:
                ensure(not (errors or out),(errors,out))
                PDF.parent.mkdir(parents=True,exist_ok=True)
                PDF.write_bytes(page.pdf(print_background=True, prefer_css_page_size=True,outline=True,tagged=True))
                print(PDF.name,PDF.stat().st_size,digest(PDF))


if __name__=="__main__":
    main()
