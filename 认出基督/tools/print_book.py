"""Typeset the exact editable reader. Produce a portable PDF and page images."""
from __future__ import annotations
import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import pymupdf as fitz
from pypdf import PdfReader
import report
from localbrowser import chromium

from report import HERE,ROOT,PDF,ensure,save
TMP=ROOT/"tmp/pdfs/book5"
LAYOUT="""()=>[...document.querySelectorAll("article")].map(a=>{
 let d=e=>e.getBoundingClientRect(),b=a.querySelector("section"),f=a.querySelector("footer")||a.lastElementChild;
 return {key:a.dataset.key,text:a.innerText,id:a.id,
 links:[...a.querySelectorAll("a[href]")].map(el=>el.getAttribute("href")),
 numbers:[...a.querySelectorAll("ol>li")].map(el=>[[...el.parentElement.children].indexOf(el)+1,el.innerText]),bottom:Math.round(d(a).bottom-d(f).bottom),gap:Math.round(b?d(f).top-d(b).bottom:0),
 excess:Math.max(0,a.scrollWidth-a.clientWidth,...[...a.querySelectorAll("table,td,th,p,h2,h3,aside,footer")].map(x=>x.scrollWidth-x.clientWidth))}})"""

def han(s):return re.sub(r"[^\u4e00-\u9fff]","",s)
def compact(s):return ''.join(s.split())
def h(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def image_pages(path,draft):
    folder="trial" if draft else "release"
    out=TMP/folder
    out.mkdir(exist_ok=True,parents=True)
    bin=shutil.which("pdftoppm")
    with tempfile.TemporaryDirectory(prefix='page-',dir=TMP) as folder:
        work=Path(folder)
        if bin:
            subprocess.run([bin,"-png","-r","110",str(path.resolve()),str(work/"p")],check=True)
        else:
            with fitz.open(path) as doc:
                for i,p in enumerate(doc,1):p.get_pixmap(dpi=110).save(work/f"p-{i:02}.png")
        images=sorted(work.glob("p-*.png"),key=lambda p:int(p.stem.split("-")[-1]))
        for i,p in enumerate(images,1):
            ensure(p.stat().st_size>4096,("render",i))
            shutil.copyfile(p,out/f"p-{i:02}.png")
        return len(images)

def make(draft=False,images=True):
    TMP.mkdir(exist_ok=True,parents=True)
    report.setup(draft)
    book=HERE/(".lake/book-pre.html" if draft else "开始阅读.html")
    text=report.render()
    if draft:save(book,text)
    ensure(text==report.read(book),"Regenerate reader before PDF")
    path=TMP/"input.pdf"
    with chromium() as ctx:
        p=ctx.new_page()
        errors=[]
        p.on("pageerror",lambda z:errors.append(str(z)))
        p.emulate_media(media="print")
        p.goto(book.as_uri())
        p.evaluate("document.fonts.ready")
        # Internal page references and external sources survive; avoid machine-specific file URLs.
        p.evaluate('''()=>{for(const a of document.links){
          let v=a.getAttribute("href")
          if(v&&!v.startsWith("#")&&!v.startsWith("https:")){a.dataset.nolink=v}
        }for(const a of document.querySelectorAll("[data-nolink]"))a.removeAttribute("href")}''')
        splits=p.evaluate(r"""()=>[...document.querySelectorAll("th,td,a")].filter(x=>{
          const t=x.innerText.trim()
          if (!(x.tagName==="TH"||(x.tagName==="TD"&&t.length<=4)||/^\d+$/.test(t))) return false
          const r=document.createRange()
          r.selectNodeContents(x)
          const ys=[...r.getClientRects()].map(a=>a.top)
          return ys.length>1&&Math.max(...ys)-Math.min(...ys)>8
        }).map(x=>[x.closest("article")?.id,x.innerText])""")
        ensure(not splits,("Wrapped heading or number",splits[:6]))
        layout=p.evaluate(LAYOUT)
        for entry in layout:
            ensure(entry["bottom"]>=42 and entry["excess"]<=1,{k:v for k,v in entry.items() if k!="text"})
        ensure(not errors,errors)
        p.pdf(path=str(path),format="A4",prefer_css_page_size=True,print_background=True,display_header_footer=False,
            margin={s:"0" for s in ("top","bottom","left","right")},tagged=True)
    out=TMP/("trial.pdf" if draft else "publication.pdf")
    with fitz.open(path) as file:
        ensure(len(file)==len(report.pages),(len(file),len(report.pages)))
        toc=[];last=""
        for g in report.pages.values():
            name=g["part"].split("　")[0]
            if name!=last:
                toc.append([1,name,g["page"]]);last=name
            label=(g["id"][1:]+"　" if g["kind"] in ("question","revised") else "")+g["title"]
            toc.append([2,label,g["page"]])
        file.set_toc(toc)
        file.set_metadata({**file.metadata,"title":"认出基督　·　道与证明 第五册",
             "author":"道与证明 · 本地研究记录","subject":"从二十二道教义到耶稣的身份、三位一体与再来，附 Lean 4 证明索引"})
        file.save(out,garbage=4,deflate=True)
    r=PdfReader(out)
    ensure(len(r.pages)==len(layout),len(r.pages))
    issues=[]
    texts=[]
    with fitz.open(out) as file:
        internal=external=chars=0
        sources=set()
        for i,(p,entry) in enumerate(zip(file,layout,strict=True)):
            txt=p.get_text()
            texts.append(txt)
            if "\ufffd" in txt or "\x00" in txt:issues.append(("bad glyph",i+1))
            for link in p.get_links():
                if link["kind"]==fitz.LINK_GOTO:
                    ensure(0<=link["page"]<len(file),link);internal+=1
                elif link["kind"]==fitz.LINK_URI:
                    ensure(link["uri"].startswith("https://"),(i,link));external+=1
                    sources.add(link["uri"])
                elif link["kind"]==fitz.LINK_NAMED:
                    internal+=1
                else: issues.append((i+1,str(link)[:160]))
            # Compare every nonblank character, including digits, code and list markers.
            expected_text=compact(entry["text"])
            for number,line in entry["numbers"]:
                line=compact(line)
                ensure(line and expected_text.count(line)==1,("Ambiguous list text",i+1))
                expected_text=expected_text.replace(line,str(number)+"."+line)
            if expected_text!=compact(txt):issues.append(("text order",i+1))
            chars+=len(expected_text)
            targets=set()
            for link in p.get_links():
                if link.get("uri"): targets.add(link["uri"])
                elif "page" in link and 0<=link["page"]<len(layout):
                    targets.add("#"+layout[link["page"]]["id"])
                else: issues.append(("unresolved target",i+1))
            if targets!=set(entry["links"]):
                issues.append(("link target",i+1,sorted(targets^set(entry["links"]))[:5]))
            # Preserve the Chinese-only diagnostic for missing and extra glyphs.
            from collections import Counter
            expected=Counter(han(entry["text"]));seen=Counter(han(txt))
            if expected!=seen:
                issues.append((i+1,"".join((expected-seen).elements())[:150],"".join((seen-expected).elements())[:150]))
            for x0,y0,x1,y1,*_ in p.get_text("blocks"):
                if x0<0 or y0<0 or x1>p.rect.width+.4 or y1>p.rect.height+.4:
                    issues.append((i+1,x0,y0,x1,y1))
        ensure(internal>220 and external>=15,(internal,external))
        ensure(len(file.get_toc())>len(layout),len(file.get_toc()))
    for key in ["return10","dated10","unity10","text10","pledges10","clock10","places10","alias10","needed10","times10","short10","person10","name10","calendar10","log7","cover","why","storynine","cut","alias9","error9","request9","loop9","paired9","backup9","savings","eleven","atlas82","s20","s16","log6","answerword","erasure","debt","river","license","twelve","core","r16","groupfault","weight","fouracts","whole101","next"]:
        i=report.pages[key]["page"]-1
        needle=han(report.pages[key]["title"])
        ensure(needle in han(r.pages[i].extract_text()),("pypdf",i))
    save(TMP/"problems.json",json.dumps(issues,ensure_ascii=False,indent=2))
    save(TMP/"text.txt","\n\f".join(texts))
    print("PDF",out,len(layout),internal,external,"links",len(issues),"issues",str(issues[:3])[:380],flush=True)
    if images:
        num=image_pages(out,draft)
        ensure(num==len(layout),("image_count",num))
    if not draft:
        ensure(not issues,issues[:3])
        PDF.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(out,PDF)
        result={"pages":len(layout),"sha256":h(PDF),"reader":h(book),"internal_links":internal,"external_links":external,
          "ordered_text":True,"nonspace":chars,"link_targets":True,"bookmarks":len(toc),
          "unique_sources":len(sources),"full_chinese_check":True,"fit":True,"chapters":{x["id"]:x["page"] for x in report.pages.values()},
          "rendered":len(layout) if images else 0}
        save(report.VER/"pdf.json",json.dumps(result,ensure_ascii=False,indent=2)+"\n")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--draft",action="store_true")
    args=parser.parse_args()
    make(args.draft)
