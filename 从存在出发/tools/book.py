"""Compose the illustrated second book and its entirely local proof reader."""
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
PDF = ROOT.parent/"output/pdf/从存在到基督.pdf"
CH = ["开篇　先说答案","一　只保留存在","二　从共同走向唯一","三　谁在传递消息",
      "四　消息与本人","五　回到基督","附录　怎样读，怎样查"]
TIGHT = {"gift"}
AIRY = set("answer rule chairs rooms source read identity rosters table recording forever quiz close".split())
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
    entries={k.removeprefix("Arche."):dict(v) for k,v in trace.items()}
    for k,e in r["comparison"]["index"].items():
        entries[k]={**e,"foundations":r["comparison"]["foundations"][k],"uses":[]}
    pairs = [v.split("\t",1) for v in read(DOC/"逐条白话.txt").splitlines() if v.strip()]
    gloss = dict(pairs)
    ensure(set(gloss)==set(entries) and len(pairs)==len(entries),"Missing a theorem explanation")
    ensure(len(set(gloss.values()))==len(gloss),"Repeated explanation")
    files={e["path"]:read(ROOT/e["path"]) for e in entries.values()}
    for key,row in entries.items():
        row["uses"]=[n.removeprefix("Arche.") for n in row["uses"]]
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
                  "graphs":r["finite"]["graph"]["graph_cases"]}.items():
        body=body.replace("{{"+key+"}}",f"{n:,}")
    chunks=re.split(r"(?m)^# ",body)[1:]
    pages=[]
    for i,part in enumerate(chunks):
        head,*lines=part.strip().splitlines()
        sid,chap,title=head.split("|")
        ensure(re.fullmatch("[a-z]+",sid),sid)
        pages.append(dict(sid=sid,ch=int(chap),title=title,lines=lines,num=2 if i==0 else i+3))
    ensure(len(pages)==34 and len({p["sid"] for p in pages})==34,"Page list")
    groups=lookup.organise(entries,pages)
    return r,entries,files,pages,groups


def fmt(s):
    out=escape(s)
    out=re.sub(r"\*\*([^*]+)\*\*",r"<strong>\1</strong>",out)
    return re.sub(r"\[\[(\w+) ([^]]+)\]\]",r'<a href="#\1">\2</a>',out)


def opening():
    return ('<section class="sheet cover" id="cover"><div class="imprint"><span>道与证明　第二册</span>'
            '<span>形式化研究　／　中文通读本</span></div><div class="front">'
            '<h1>从存在到<span>基督？</span></h1><div class="sub">只承认有东西存在，我们能往前走多远</div>'
            '<div class="art">'+cover()+'</div>'
            '<div class="intro">两本日记，写到第二日一字不差。<br>第三日那一格，凭什么写下“他活着”？</div>'
            '<p class="tagline">先读故事，再看推理　·　附 Lean 4 形式化验证</p></div>'
            '<div class="bottom"><a href="#answer">先读答案　02</a><a href="#index">全书目录　03</a>'
            '<span>2026　／　12</span></div></section>')


def wrap(key,chap,num,title,content,refs):
    flavor="compact" if key in TIGHT else "spacious" if key in AIRY else ""
    flavor+=(" readerguide" if key.startswith("ref") else "")
    if key.startswith("ref"):
        count=content.count('class="entry"')
        flavor+=" shortnotes" if count<=8 else f" notes{count}"
    return (f'<section id="{key}" class="sheet {flavor}"><header class="running">'
            '<a href="#cover"><i class="sign"></i>从存在到基督？</a>'
            f'<strong>{chap}</strong></header><div class="content"><h1>{title}</h1>{content}</div>'
            f'<footer>{refs}<div class="folio"><span>道与证明　卷二<i>／</i><a href="#index">目录</a><i>／</i><a href="#lookup">证明白话索引</a></span>'
            f'<strong>{num:02d}</strong></div></footer></section>')


def toc(pages):
    a=['<blockquote class="intro">如果你只想知道结论，先看第 2、9、31、32 页。想亲自试着推一遍，可以从空杯子读起。</blockquote><div class="contents">']
    for j in [1,2,3,4,5,6]:
        a.append(f'<article class="chapter"><h2>{CH[j]}</h2>')
        for p in pages:
            if p["ch"]!=j:
                continue
            a.append(f'<a href="#{p["sid"]}"><span>{p["title"]}</span><span>{p["num"]:02d}</span></a>')
        a.append("</article>")
    a.append('</div><div class="guide"><p><strong>先读中文。</strong> 绿框先讲意思，再给简写。橙框提醒你哪一步容易多推。</p>'
             '<p><strong>正文到第 36 页。</strong> 第 10 页起逐项增加假设。点页脚的英文名，或翻到 <a href="#lookup">第 37 页</a> 查证明的中文意思。</p></div>')
    return wrap("index","阅读指引",3,"目录","".join(a),"")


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
        if line.startswith("> "):a.append('<blockquote class="intro">'+fmt(txt)+'</blockquote>')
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
    ensure(refs,p["sid"])
    foot='<div class="refs"><span>LEAN 4</span>'+"".join(refs)+'</div>'
    return wrap(p["sid"],CH[p["ch"]],p["num"],p["title"],"".join(a),foot)


def compose():
    _,proofs,files,pages,groups=load()
    page_html=[article(p,proofs) for p in pages]
    page_html.insert(1,toc(pages))
    page_html.insert(0,opening())
    page_html.append(wrap("lookup","附录　按题目查",37,"每条证明说了什么",lookup.directory(groups),""))
    for g in groups:
        body,nav=lookup.page(g,proofs)
        page_html.append(wrap(g["sid"],"逐条查阅　／　"+("两册对照" if g["num"]>=70 else "独立研究"),
                              g["num"],g["title"],body,nav))
    opts=''.join(f'<option value="{p["sid"]}">{p["num"]:02d}　{escape(p["title"])}</option>' for p in pages)
    nav=('<nav aria-label="本册导航"><a class="home" href="#cover">从存在到基督？</a>'
         '<a href="#index">目录</a><a href="../研究报告.html">上册</a><button type="button" id="math" aria-pressed="false">只读中文</button>'
         '<button type="button" id="prooflist">查证明</button>'
         '<a href="../output/pdf/从存在到基督.pdf">PDF</a>'
         '<select id="jump" aria-label="跳至指定页"><option value="">跳到某一页</option><option value="lookup">37　证明白话索引</option>'+opts+'</select></nav>')
    d='<dialog id="dialog" class="modal" aria-labelledby="caption"><header><strong id="caption"></strong><button type="button" id="closeDialog">关闭</button></header><div id="inside"></div></dialog>'
    payload=json.dumps({"proofs":proofs,"files":files},separators=(',',':'),ensure_ascii=False).replace("<",r"\u003c")
    doc=('<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><title>从存在到基督？ · 道与证明 第二册</title>'
         '<meta name="viewport" content="width=device-width,initial-scale=1"><style>'+read(DOC/"排版.css")+
         '</style></head><body>'+nav+'<main>'+"\n".join(page_html)+'</main>'+d+
         '<script type="application/json" id="theorems">'+payload+'</script><script>'+read(DOC/"实验.js")+
         '</script></body></html>\n')
    ensure(QUOTE in doc and "{{named}}" not in doc,"Missing plain definition")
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
