"""End-to-end checks for the offline book, PDF, source notes and eight experiments and progress log."""
from __future__ import annotations
from collections import Counter
from itertools import product
import re
import unicodedata
import json

import pypdf
import pymupdf

import book
from localbrowser import chromium
from verify import VER, digest, dump, ensure

WIDTHS = [1440, 1024, 768, 390, 320]
LABS = ["scene","trio","care","state","wheel","bound","hidden","line"]


def squeeze(s):
    return "".join(unicodedata.normalize("NFKC",s).split())


def expected(p):
    book.prepare_print(p)
    bad=book.layout(p)
    ensure(not bad,bad)
    data=p.evaluate("""() => {
      let sections=[...document.querySelectorAll('section.sheet')];
      let ids=[...document.querySelectorAll('[id]')].map(el=>el.id);
      if(new Set(ids).size!==ids.length)throw new Error('Repeated id');
      return sections.map((s,i)=>{
        const key=s.id, title=s.querySelector('h1').textContent;
        const text=s.textContent+[...s.querySelectorAll('ol')].map(ol=>
          [...ol.children].map((_,j)=>String(j+1)+'.').join('')).join('');
        let targets={};
        for(let a of s.querySelectorAll('a[href]')){
          const h=a.getAttribute('href'),id=h.slice(1);
          if(!h.startsWith('#'))throw new Error('External PDF link '+h);
          const block=document.getElementById(id).closest('.sheet');
          targets[id]=sections.indexOf(block);
        }
        const plain=[...s.querySelectorAll('.plainbox')].map(e=>{
          if(!e.matches(':has(> .explain:first-child + .symbols:last-child)'))throw new Error('Explain first '+key);
          return e.querySelector('.explain').innerText;
        });
        const gloss=[...s.querySelectorAll('.entry')].map(e=>
          [e.id,e.querySelector('[data-proof]').dataset.proof,e.querySelector('p').textContent]);
        return {key,title,text,targets,plain,gloss};
      });
    }""")
    ensure(data[3]["key"]=="why" and book.QUOTE in data[3]["text"],"Check the definition")
    return data


def pdf_checks(p,entries):
    data=expected(p)
    count=len(data)
    ensure(count==92,"Printed page count")
    reader=pypdf.PdfReader(str(book.PDF))
    dest={n.removeprefix("/"):reader.get_destination_page_number(d)
          for n,d in reader.named_destinations.items()}
    actual={k:v for row in data for k,v in row["targets"].items()}
    ensure(actual==dest and min(dest.values())>=0,"PDF destinations")
    links=glyphs=0
    checked=set()
    with pymupdf.open(book.PDF) as doc:
        toc=doc.get_toc()
        head=[(squeeze(t),n) for level,t,n in toc if level==1]
        ensure(head==[(squeeze(x["title"]),i+1) for i,x in enumerate(data)],"Check PDF bookmarks")
        ensure(count==len(doc)==len(reader.pages),"PDF pages")
        for n,(page,d) in enumerate(zip(doc,data),start=1):
            ensure(abs(page.rect.width-595)<1 and abs(page.rect.height-842)<1,f"A4 {n}")
            txt=squeeze(page.get_text())
            ensure("file:///" not in txt and "\ufffd" not in txt,n)
            missing=Counter(squeeze(d["text"]))-Counter(txt)
            extra=Counter(txt)-Counter(squeeze(d["text"]))
            ensure(not (missing or extra),(n,"Printed text mismatch",missing,extra))
            if n==4:
                ensure(squeeze(book.QUOTE) in txt,"Missing plain language definition")
            for summary in d["plain"]:
                ensure(len(re.findall("[一-鿿]",summary))>=15 and squeeze(summary) in txt,(n,summary))
            for ref,k,plain in d["gloss"]:
                e=entries[k]
                ensure(k not in checked and e["anchor"]==ref and e["bookpage"]==n
                       and e["plain"]==plain and squeeze(plain) in txt,(n,k,plain))
                checked.add(k)
            for word in page.get_text("words"):
                ensure(word[0]>39 and word[1]>25 and word[2]<557 and word[3]<820,(n,word))
            for span in page.get_texttrace():
                ensure(all(ch[1]!=0 for ch in span["chars"]),(n,"Missing glyph",span["font"]))
                glyphs+=len(span["chars"])
            got={}
            for a in page.get_links():
                links+=1
                name=a.get("nameddest")
                ensure(name in dest and "uri" not in a and a.get("page")==dest[name],(n,a))
                got[name]=a["page"]
            ensure(got==d["targets"],(n,got,d["targets"]))
    plain=sum(len(x["plain"]) for x in data)
    ensure(checked==set(entries) and plain==40,(len(checked),plain))
    return {"pages":count,"bookmarks":len(toc),"links":links,"destinations":len(dest),
            "glyphs_checked":glyphs,"formula_explanations":plain,"theorem_notes":len(checked),
            "definition_page":4,"pdf_bytes":book.PDF.stat().st_size,"pdf_sha256":digest(book.PDF)}


def exercise(p):
    cases = p.evaluate("""() => {
      let all={};
      function collect(key,fn){
        document.querySelector('[data-lab='+key+']').click();
        all[key]=[];
        fn(()=>{},x=>all[key].push(x));
        dialog.close();
      }
      const change=id=>$(id).dispatchEvent(new Event('input',{bubbles:true}));
      collect('scene',(_,save)=>{
        for(let mask=0;mask<512;mask++){
          for(let i=0;i<3;i++)for(let j=0;j<3;j++)$('s'+i+j).checked=!!(mask>>(i*3+j)&1);
          change('s00');save($('sceneRoles').dataset.summary)
        }
      })
      collect('trio',(_,save)=>{
        for(let k=2;k<=4;k++)for(let t=1;t<=2;t++){
          $('people').value=k;$('kindOf').value=t;change("people");save(+$("permitted").dataset.total)
        }
      })
      collect("care",(_,save)=>{
        for(let k=0;k<4;k++)for(let t=0;t<3;t++){
          $('policy').value=k;$('classes').value=t;change("classes");save(+$("careTable").dataset.equal)
        }
      })
      collect("state",(_,save)=>{
        for(let i=0;i<256;i++){
          for(let j=0;j<4;j++)$('to'+j).value=(i>>(6-2*j))&3;
          change("to0");save($("machineLab").dataset.check)
        }
      })
      collect("wheel",(_,save)=>{
        for(let t=0;t<10;t++){
          $('cut').value=t;change("cut");save(+$("lamps").dataset.diff)
        }
      })
      collect("bound",(_,save)=>{
        for(let k=1;k<=6;k++)for(let m=1;m<=9;m++)for(let n=1;n<=14;n++){
          $('dark').value=k;$('seen').value=m;$('capN').value=n;change("seen");save($("boundsOut").dataset.verdict)
        }
      })
      collect("hidden",(_,save)=>{
        for(let t=0;t<=6;t++)for(let b=0;b<2;b++){
          $('pastCut').value=t;$('reveal').value=b;change("reveal");save(+$("twoStates").dataset.distinct)
        }
      })
      collect("line",(_,save)=>{
        for(let k=1;k<=5;k++)for(let m=0;m<=6;m++)for(let t=0;t<16;t++){
          $('qk').value=k;$('qm').value=m;$('dayAt').value=t;change('dayAt');save($('lineOut').dataset.values)
        }
      })
      return all;
    }""")
    def scene(mask):
        w=[mask>>(i*3)&7 for i in range(3)]
        if 0 in w:return "empty"
        p=[s for s in range(8) if all(s&i for i in w)]
        # By the individual characterization, only a sole attendee can bear everything.
        bears=sum(b for b in (1,2,4) if b in w)
        always=w[0]&w[1]&w[2]
        return f"{len(p)},{bears},{always},{always & bears}"
    def state(f):
        a,b=f[0],f[f[0]]
        past=len({0,a,b})
        ng=0 if 0 in [a,b] else 2**(4-past)
        states=[]
        x=0
        while x not in states:
            states.append(x)
            x=f[x]
        fresh=states.index(x)>2
        return f"{ng},{2**(4-len(states)) if fresh else 0},{int(not fresh)}"
    targets={
        "scene":[scene(i) for i in range(512)],
        "trio":[0,1,1,1,0,1],
        "care":[int(k!=2 or i==2) for k in range(4) for i in range(3)],
        "state":[state(f) for f in product(range(4),repeat=4)],
        "wheel":[5 if t>=5 else -1 for t in range(10)],
        "bound":["open" if n>=k+m else "forever" if n>=k+2 else "impossible"
                 for k,m,n in product(range(1,7),range(1,10),range(1,15))],
        "hidden":[int(t>=3) for t in range(7) for _ in range(2)],
        "line":[f"{2*k+m+2 if m else k+4},{k+m+1 if t>k+m else -1}"
                for k,m,t in product(range(1,6),range(7),range(16))]}
    ensure(set(targets)==set(cases),cases.keys())
    for k,a in cases.items():
        ensure(len(a)==len(targets[k]),k)
        for i,z in enumerate(a):
            ensure(z==targets[k][i],(k,i,z,targets[k][i]))
    return {k:len(a) for k,a in cases.items()}

def progress_checks(ctx,errors):
    import progress
    progress.render(check=True)
    records=progress.load()
    p=ctx.new_page()
    p.on("pageerror",lambda e:errors.append(str(e)))
    p.on("request",lambda r:errors.append(r.url) if r.url.startswith(("https://","http://")) else None)
    p.goto(progress.HTML.as_uri())
    p.set_default_timeout(4000)
    for w in WIDTHS:
        p.set_viewport_size({"width":w,"height":900})
        ensure(p.evaluate("document.documentElement.scrollWidth<=innerWidth && document.querySelectorAll('article').length")==len(records),("progress",w))
    for k in ['已编译','反例','已复验','修订']:
        p.locator("#kind").select_option(k)
        ensure(p.locator("article:visible").count()==sum(v["kind"]==k for v in records),k)
    p.locator("#kind").select_option("")
    p.locator("#q").fill("四格转盘")
    ensure(p.locator("article:visible").count()>0,"progress search")
    p.locator("#discover a[href='#e21']").click()
    ensure(p.locator("#e21").is_visible() and p.locator("#q").input_value()=="","reset search")
    p.locator("#order").click()
    ensure(p.locator("#cards article").first.get_attribute("id")=="e01","progress order")
    u=p.evaluate("Array.from(document.links,e=>e.getAttribute('href'))")
    for path in u:
        if path.startswith("#"):
            ensure(p.locator(path).count()==1,path)
        else:
            f,_,h=path.partition("#")
            ensure((progress.ROOT/f).is_file(),f)
            if h:
                src=(progress.ROOT/f).read_text("utf8")
                ensure(f'id="{h}"' in src or f"id='{h}'" in src or h.startswith("proof/"),path)
    p.close()
    return {"entries":len(records),"links":len(u),"file_sha256":digest(progress.HTML)}


def web_checks(p,entries):
    p.emulate_media(media="screen")
    p.set_default_timeout(5500)
    for w in WIDTHS:
        p.set_viewport_size({"width":w,"height":900})
        ensure(p.evaluate("document.documentElement.scrollWidth<=innerWidth"),w)
        overflow=p.evaluate("""list=>{
          const issues=[];
          for(const k of list){
            document.querySelector('[data-lab='+k+']').click();
            const ids=Array.from(document.querySelectorAll('[id]'),e=>e.id);
            if(new Set(ids).size!==ids.length || !dialog.open||dialog.scrollWidth>dialog.clientWidth+1||inside.scrollWidth>inside.clientWidth+1)issues.push(k);
            dialog.close();
          }
          return issues;
        }""",LABS)
        ensure(not overflow,(w,overflow))
    p.locator('#math').click()
    ensure(p.locator('.symbols:visible,.refs:visible').count()==0 and
           p.locator('.explain:visible').count()==40,("Chinese reading mode",p.locator(".symbols:visible,.refs:visible").count(),p.locator(".explain:visible").count(),p.locator("body").get_attribute("class"),p.evaluate("dialog.open")))
    p.locator('#math').click()
    ensure(p.locator('.symbols:visible').count()==40,"Restore formulas")
    p.locator('#prooflist').click()
    ensure(p.locator('#matches .choice').count()==len(entries),"Proof index")
    p.locator('#term').fill("第三日")
    hits=p.locator('#matches .choice').count()
    ensure(hits>=3,hits)
    p.locator('#term').fill("Calibration.Joint.all_structure")
    p.locator('#matches .choice').click()
    ensure(p.locator('#caption').inner_text()=="Calibration.Joint.all_structure","Proof caption")
    p.locator('#whole summary').click()
    ensure("theorem all_structure" in p.locator('#activeSource').text_content(),"Visible proof")
    p.locator('#browse').click()
    ensure(p.locator('#term').input_value()=="Calibration.Joint.all_structure","Retain search")
    p.keyboard.press("Escape")
    p.set_viewport_size({"width":1440,"height":900})
    p.goto(book.HTML.as_uri()+"#proof/Calibration.Joint.all_structure")
    p.wait_for_selector("#dialog[open] #snippet")
    p.locator('#closeDialog').click()
    p.wait_for_function("!location.hash.startsWith('#proof/')&&!dialog.open")
    opened=p.evaluate("""() => {
      const found=[];
      for(const a of document.querySelectorAll('.entry a[data-proof]')){
        const k=a.dataset.proof,r=proofs[k];
        a.click();
        const block=$('snippet').cloneNode(true);
        block.querySelectorAll('b').forEach(e=>e.remove());
        const expected=files[r.path].split('\\n').slice(r.line-1,r.stop).join('\\n');
        if(!dialog.open||$('caption').textContent!==k||block.textContent!==expected||
           !expected.startsWith('theorem ')||!k.endsWith(expected.split(' ')[1])||
           inside.querySelector('.plainbox').textContent!==r.plain)throw new Error('Source '+k);
        found.push(k);
      }
      dialog.close();return found;
    }""")
    ensure(len(opened)==len(entries) and set(opened)==set(entries),"Proof panels")
    p.locator('#jump').select_option('why')
    p.wait_for_function("location.hash==='#why'")
    p.locator('#why .refs a').first.click()
    p.locator('#dialog .next a').click()
    p.wait_for_function("location.hash.startsWith('#note') && !dialog.open")
    return {"widths":WIDTHS,"opened_proofs":len(opened),"third_day_matches":hits,
            "experiments":exercise(p),"html_bytes":book.HTML.stat().st_size,"html_sha256":digest(book.HTML)}


def main():
    ensure(book.compose().encode("utf8")==book.HTML.read_bytes(),"Out-of-date HTML")
    entries=book.load()[1]
    errors=[]
    with chromium() as c:
        result=pdf_checks(book.open_book(c,errors),entries)
        result.update(web_checks(book.open_book(c,errors),entries))
        result["progress"]=progress_checks(c,errors)
    ensure(not errors,errors)
    result.update(status="PASS",network_requests=0)
    dump(VER/"报告检查.json",result)
    print(json.dumps(result,ensure_ascii=False))


if __name__=="__main__":
    main()
