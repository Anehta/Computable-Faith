"""Print the editable overview. Run with the same browser environment as volume V."""
from collections import Counter
from pathlib import Path
import hashlib,json,re,shutil,sys,subprocess
import pymupdf as pdf
import guide_source
from pypdf import PdfReader

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"认出基督/tools"))
from localbrowser import chromium

HTML=ROOT/"我们的形式化系统.html"
OUT=ROOT/"output/pdf/我们的形式化系统.pdf"
TMP=ROOT/"tmp/pdfs/intro"
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def han(s): return re.sub("[^一-鿿]","",s)

EXAMPLE=ROOT/"tools/导读示例.lean"
def compact(s): return "".join(s.split())

def main():
    if not __debug__:
        raise RuntimeError("Run with normal assertion checks enabled")
    audit="--audit" in sys.argv
    if audit and "--publish" in sys.argv: raise ValueError("Select one output mode")
    subprocess.run(["lean","-DwarningAsError=true",str(EXAMPLE)],cwd=ROOT,check=True)
    standalone=guide_source.verify()
    payload=guide_source.BUNDLE.read_bytes()
    TMP.mkdir(parents=True,exist_ok=True)
    trial=TMP/"guide.pdf"
    with chromium() as c:
        p=c.new_page()
        p.emulate_media(media="print")
        p.goto(HTML.as_uri())
        p.evaluate("document.fonts.ready")
        snippet=p.locator(".sample").inner_text()
        assert snippet in EXAMPLE.read_text("utf8")
        items=p.evaluate("""()=>[...document.querySelectorAll('article')].map(a=>{
          const rect=x=>x.getBoundingClientRect(),f=a.querySelector('footer')||a.lastElementChild,
              g=a.querySelector('section')||f;
          return {page:a.id,text:a.innerText, links:[...a.querySelectorAll("a")].map(e=>e.getAttribute("href")),
              numbers:[...a.querySelectorAll("ol>li")].map(e=>e.innerText),title:a.querySelector('h1,h2').innerText,
              space:Math.round(rect(f).top-rect(g).bottom),end:Math.round(rect(a).bottom-rect(f).bottom),
              over:Math.max(0,...[a,...a.querySelectorAll('td,.hscroll,h2')].map(e=>e.scrollWidth-e.clientWidth))}})""")
        print("layout",[(x["page"],x["space"],x["end"],x["over"]) for x in items],flush=True)
        assert all((x["page"]=="p1" or x["space"]>=12) and x["end"]>=42 and x["over"]<=1 for x in items)
        assert p.evaluate("Array.from(document.links).every(a=>!a.hash||document.getElementById(a.hash.slice(1)))")
        widths=[1440,1024,810,790,620,390,320]
        if not audit: p.pdf(path=str(trial),format="A4",prefer_css_page_size=True,print_background=True,tagged=True,outline=True)
        p.emulate_media(media="screen")
        for w in widths:
            p.set_viewport_size(dict(width=w,height=930))
            over=p.evaluate("""()=>[...document.querySelectorAll('article,.hscroll,pre')].filter(a=>a.scrollWidth>a.clientWidth+2).map(a=>[a.closest('article').id,a.scrollWidth-a.clientWidth])""")
            assert not over,(w,over)
    if audit:
        trial=OUT
    else:
        with pdf.open(trial) as d:
            d.set_metadata({**d.metadata, "title":"我们的形式化系统", "author":"道与证明",
                            "subject":"五册导读 · 公理、模型、反例与 Lean 4",
                            "keywords":"形式化证明, 基督, 三位一体, Lean 4"})
            d.embfile_add("Guide.lean",payload,filename="Guide.lean",ufilename="Guide.lean",
                desc="Lean 4.14.0 source, classroom examples and 48 project theorems")
            d.save(TMP/"guide-with-proof.pdf",deflate=True)
        trial=TMP/"guide-with-proof.pdf"
    checks=[]
    with pdf.open(trial) as d:
        assert d.embfile_names()==["Guide.lean"] and d.embfile_get("Guide.lean")==payload
        assert len(d)==len(items)==17
        full=PdfReader(str(trial))
        assert full.attachments["Guide.lean"][0]==payload
        inside=outside=chars=0
        bookmarks=len(d.get_toc())
        for j,page in enumerate(d):
            raw=page.get_text()
            expected=compact(items[j]["text"])
            for n,line in enumerate(items[j]["numbers"],1):
                line=compact(line)
                assert line and expected.count(line)==1
                expected=expected.replace(line,str(n)+"."+line)
            assert expected==compact(raw),("Incorrect text order",j+1)
            chars+=len(expected)
            destinations={l.get("uri") or "#p"+str(l["page"]+1) for l in page.get_links()}
            assert destinations==set(items[j]["links"]),("Incorrect link",j+1)
            exp=Counter(han(items[j]["text"]))
            actual=Counter(han(raw))
            if exp!=actual:checks.append([j+1,"".join((exp-actual).elements()),"".join((actual-exp).elements())])
            assert han(items[j]["title"]) in han(full.pages[j].extract_text()),j
            for l in page.get_links():
                if l.get("kind") in (pdf.LINK_GOTO,pdf.LINK_NAMED):
                    if "nameddest" in l: assert l["nameddest"]=="p"+str(l["page"]+1)
                    assert 0<=l["page"]<len(d)
                    inside+=1
                else:
                    assert l["uri"].startswith("https://"),l
                    outside+=1
            page.get_pixmap(dpi=108).save(TMP/("sheet-%02d.png"%(j+1)))
        for group in range(0,len(d),9):
            sheets=pdf.open()
            pg=sheets.new_page(width=1212,height=1710)
            for j in range(min(len(d)-group,9)):
                x=j%3*404
                y=j//3*570
                pg.show_pdf_page(pdf.Rect(x+3,y+3,x+401,y+567),d,j+group)
            pg.get_pixmap().save(TMP/("group%d.png"%(group//9)))
        print("links",inside,outside,"issues",checks,flush=True)
        assert not checks and inside>=22 and outside>=12
        assert len(d.get_toc())>=17
    if audit or "--publish" in sys.argv:
        OUT.parent.mkdir(exist_ok=True,parents=True)
        if not audit: shutil.copyfile(trial,OUT)
        data=dict(pages=len(items),source=sha(HTML),example=sha(EXAMPLE),lean="PASS",widths=widths,attachment=standalone,output=sha(OUT),internal=inside,external=outside,characters="PASS",rendered=len(items),bookmarks=bookmarks,nonspace=chars,ordered_text="PASS",targets="PASS")
        (ROOT/"verification/导读核验.json").write_text(json.dumps(data,indent=2)+"\n","utf8")
        print(OUT,sha(OUT))

if __name__=="__main__": main()
