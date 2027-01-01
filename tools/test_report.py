"""Check the delivered report and PDF without resolving any remote links."""
from collections import Counter
import json
import unicodedata
from urllib.parse import unquote
import pymupdf
import pypdf
from localbrowser import chromium
import report
from project import ROOT, ensure,digest

def chars(txt):
    return Counter(s for s in unicodedata.normalize("NFKC",txt) if not s.isspace())

def run():
    styles=[1440,1024,768,390,320]
    refs={v[1] for v in report.refs().values()}
    doc=report.Study()
    reader=ROOT/"开始阅读.html"
    errors=[]
    with chromium() as c:
        p=report.open_page(c)
        p.on("pageerror",lambda e:errors.append(str(e)))
        ensure(report.check(p,False),"Print layout clipping")
        plain=p.locator(".eq .plain").all_text_contents()
        ensure(len(plain)==len(set(plain))==p.locator(".eq").count()==36,"Missing a plain explanation")
        ensure(all(sum('一'<=c<='鿿' for c in line)>=15 for line in plain),"Explanation is too thin")
        intro="如果在所有符合你设定的公理的可能世界里，某个结论都必然成立，那么这个结论就是这些公理的逻辑后果。"
        ensure(intro in p.locator("#layers").text_content(),"Missing the definition of consequence")
        info=p.evaluate("""() => [...document.querySelectorAll('section.sheet')].map(s=>{
          const clone=s.cloneNode(true);
          clone.querySelectorAll('svg title').forEach(t=>t.remove());
          return {key:s.id,txt:clone.textContent,title:s.querySelector("h1").textContent};
        })""")
        names=[i["key"] for i in info]
        ensure(len(info)==len(doc.pages)+3 and set(names)==doc.ids,"Wrong page set")
        ensure([i["title"] for i in info][3:]==[x["title"] for x in doc.pages],"Title mismatch")
        p.emulate_media(media="screen")
        for w in styles:
            p.set_viewport_size(dict(width=w,height=900))
            bad=p.evaluate("""() => [...document.querySelectorAll('.sheet')].filter(
                s=>s.scrollWidth>s.clientWidth+1).map(s=>s.id)""")
            ensure(not bad and p.evaluate("document.documentElement.scrollWidth<=innerWidth+1"),(w,bad))
        p.locator("#math").click()
        ensure(not p.locator(".formula:visible,.refs:visible").count()
               and p.locator(".eq .plain:visible").count()==len(plain),"Plain text toggle")
        p.locator("#math").click()
        ensure(p.locator(".eq .formula:visible").count()==len(plain),"Show formulas")
        hrefs=p.locator("a").evaluate_all("as => as.map(a=>a.getAttribute('href'))")
        page=c.new_page()
        page.goto(reader.as_uri())
        external=set()
        anchors=[]
        proofs=set()
        for url in hrefs:
            file,_,anchor=url.partition("#")
            file=unquote(file)
            if url.startswith("https://"):
                external.add(url)
            elif not file:
                ensure(anchor in doc.ids,url)
            else:
                loc=ROOT/file
                ensure(loc.is_file() and loc in (reader,report.PDF,ROOT/"从存在出发/开始阅读.html"),url)
                if anchor:
                    anchors.append(anchor)
                    if anchor.startswith("proof/"):proofs.add(anchor[6:])
        ensure(external==refs,"Missing bibliographic destination")
        check=page.evaluate("""items=>items.filter(item=>{
           const [k,i]=item.split('/').map(decodeURIComponent);
           if(!(k in titles))return true;
           if(!i)return false;
           switch(k){
             case 'proof':return !proofs[i];
             case 'focus':return !D.focus.some(e=>e.id===i);
             case 'number':return !numbers[i];
             case 'case':case 'basis':return !cases[i];
             case 'topic':return !D.articles.some(e=>e.id===i);
             case 'bible':{
                 const {c,lo,hi}=ranges(i);
                 return !fullIndex[c+':'+lo]&&!D.gaps[c+':'+lo] || !fullIndex[c+':'+hi]&&!D.gaps[c+':'+hi];
             }
             case 'tests':return !/^[01]{9}$/.test(i);
             default:return true;
           }
         })""",anchors)
        ensure(not check and not errors, (check,errors))
    pdf=report.PDF
    ensure(b"file:///" not in pdf.read_bytes(),"Printed PDF has a file URL")
    reader2=pypdf.PdfReader(pdf)
    ensure(len(reader2.pages)==len(info),"Mismatch in PDF pagination")
    ensure("邻舍" in reader2.metadata.title,"Missing title")
    names2={k.removeprefix("/"):reader2.get_destination_page_number(v) for k,v in reader2.named_destinations.items()}
    ensure(names2==dict(zip(names,range(len(names)))),"PDF anchors differ")
    internal=0
    uris=set()
    with pymupdf.open(pdf) as f:
        toc=f.get_toc()
        ensure([k[2] for k in toc if k[0]==1]==list(range(1,len(info)+1)),"Outline")
        for page,row in zip(f,info,strict=True):
            ensure(abs(page.rect.width-595.28)<1 and abs(page.rect.height-841.89)<1,"A4")
            text=page.get_text()
            if row["key"]=="layers":
                ensure(intro in "".join(text.split()),"Missing printed definition")
            ensure(chars(row["txt"])==chars(text),(row["key"],"Print text inventory differs",
                chars(row["txt"])-chars(text),chars(text)-chars(row["txt"])))
            ensure(all(g[1]!=0 for s in page.get_texttrace() for g in s["chars"]),"Missing font glyph")
            ensure(all(39<word[0] and word[2]<557 and 25<word[1] and word[3]<820
                       for word in page.get_text("words")),("Text outside margins",row["key"]))
            for link in page.get_links():
                if link.get("nameddest"):
                    internal+=1
                    ensure(names2[link["nameddest"]]==link.get("page"),link)
                else:
                    ensure(link.get("uri") in refs,link)
                    uris.add(link["uri"])
    ensure(uris==refs,"Missing printed references")
    result=dict(status="PASS",pages=len(names),plain_explanations=len(plain),screen_widths=styles,html_links=len(hrefs),proof_links=len(proofs),
                pdf_links=internal,unique_reference_urls=len(refs),bookmarks=len(toc),pdf_bytes=pdf.stat().st_size,
                pdf_sha256=digest(pdf),html_sha256=digest(report.HTML),reader_sha256=digest(reader))
    (ROOT/"verification/报告检查.json").write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf8")
    print(result)

if __name__=="__main__":run()
