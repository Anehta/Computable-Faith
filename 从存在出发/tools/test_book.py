"""End-to-end checks for the offline book, PDF, source notes and six experiments."""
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
LABS = ["count", "graph", "roads", "vote", "delay", "shifts"]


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
    ensure(data[3]["key"]=="rule" and book.QUOTE in data[3]["text"],"Check the definition")
    return data


def pdf_checks(p,entries):
    data=expected(p)
    count=len(data)
    ensure(count==72,"Printed page count")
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
    ensure(checked==set(entries) and plain==26,(len(checked),plain))
    return {"pages":count,"bookmarks":len(toc),"links":links,"destinations":len(dest),
            "glyphs_checked":glyphs,"formula_explanations":plain,"theorem_notes":len(checked),
            "definition_page":4,"pdf_bytes":book.PDF.stat().st_size,"pdf_sha256":digest(book.PDF)}


def graph_answer(mask):
    # Reachability by a stack search, independent of the browser's matrix closure.
    vertices=set(range(3))
    edges=[(x,y) for x in range(3) for y in range(3) if x!=y]
    nexts=[set() for _ in range(3)]
    neighbors=[set() for _ in range(3)]
    for index,(x,y) in enumerate(edges):
        if mask&(1<<index):
            nexts[x].add(y)
            neighbors[x].add(y)
            neighbors[y].add(x)
    def explore(links,x):
        pending=list(links[x])
        reached=set()
        while pending:
            i=pending.pop()
            if i not in reached:
                reached.add(i)
                pending.extend(links[i]-reached)
        return reached
    past=[explore(nexts,i) for i in range(3)]
    reach=[s|{i} for i,s in enumerate(past)]
    stops=all(i not in s for i,s in enumerate(past))
    joins=all(reach[a]&reach[b] for s in nexts for a in s for b in s)
    connected=vertices==({0}|explore(neighbors,0))
    unique=len([j for j in vertices if not nexts[j] and all(j in s for s in reach)])==1
    return "".join(str(int(b)) for b in (stops,joins,connected,unique))


def vote_answer(rule,mask):
    grid=[[mask >> (3*i+j)&1 for j in range(3)] for i in range(3)]
    if rule>=0:
        return 2*str(grid[rule][rule])
    rows=sum(sum(r)>1 for r in grid)>1
    cols=sum(sum(c)>1 for c in zip(*grid))>1
    return str(int(rows))+str(int(cols))

def exercise(p):
    """Operate the actual controls. Compare every small case to a separate Python calculation."""
    got=p.evaluate("""() => {
      function start(name){document.querySelector('[data-lab='+name+']').click()}
      const result={},set=(k,v)=>{
        const el=$(k);el.value=String(v);
        if(el.value!==String(v))throw new Error('Missing choice '+k+v);
        el.dispatchEvent(new Event(el.type==='range'?'input':'change'));
      };
      function change(attr,target,bits){
        for(let i=0;i<bits;i++){
          const button=inside.querySelector('[data-'+attr+'="'+i+'"]');
          const v=button.getAttribute('aria-pressed')==='true';
          if(v!==Boolean(target&(1<<i)))button.click();
        }
      }
      start('graph');
      result.graph=Array.from({length:64},(_,i)=>{change('edge',i,6);return $('test').dataset.code});
      start('vote');
      result.vote=[-1,0,1,2].map(rule=>{
        set('ruleChoice',rule);
        return Array.from({length:512},(_,i)=>{change('cell',i,9);return $('voteGrid').dataset.verdict});
      });
      set('ruleChoice',-1);$('again').click();
      result.reset=$('voteGrid').dataset.verdict;
      start('delay');result.delay=[];
      for(const s of [0,2,3])for(const k of [9,2,3])for(const d of [0,1]){
        set('sent',s);set('born',k);set('device',d);
        result.delay.push($('history').dataset.feasible==='true');
      }
      start('roads');result.roads=[0,1].map(v=>{
        set('reroute',v);
        return [...$('walks').querySelectorAll('tbody tr')].map(row=>row.cells[0].textContent);
      });
      start('shifts');result.shifts=[];
      for(const fixed of [1,0])for(const canB of [1,0]){
        set('fixed',fixed);set('canB',canB);
        result.shifts.push([...$('answers').querySelectorAll('tbody tr')].map(r=>r.cells[1].textContent+r.cells[2].textContent));
      }
      start('count');result.count=[];
      for(let i=1;i<=12;i++)for(let j=1;j<=12;j++)for(let k=1;k<=12;k++){
        set('one',i);set('two',j);set('depth',k);
        const msg=$('result').textContent;
        result.count.push(msg.startsWith('能分出') ? 1 : msg.includes('分不出') ? 0 : -1);
      }
      dialog.close();return result;
    }""")
    ensure(got["graph"]==[graph_answer(i) for i in range(64)],"Graph switches")
    ensure(got["vote"]==[[vote_answer(r,i) for i in range(512)] for r in [-1,0,1,2]]
           and got["reset"]=="10","Voting switches")
    ensure(got["delay"]==[bool(d or s==0 or s>=b) for s,b,d in product([0,2,3],[9,2,3],[0,1])],"Delayed answers")
    ensure(got["shifts"]==[["乙乙"],[],["甲乙","甲丙","乙乙","乙丙"],["甲丙"]],got["shifts"])
    ensure(len(got["roads"][0])==3 and len(got["roads"][1])==5,got["roads"])
    for ways,expected in zip(got["roads"],[{"甲乙","乙丙","甲丙"},{"甲乙","乙丙","甲丙","乙","甲乙丙"}]):
        ensure({"".join(c for c in way if c in "甲乙丙") for way in ways}==expected,ways)
    ensure(got["count"]==[int(i!=j and d>min(i,j)) for i,j,d in product(range(1,13),repeat=3)],"Chair count")
    return {"graph":64,"vote":2048,"delay":18,"shifts":4,"roads":2,"count":1728}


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
            if(!dialog.open||dialog.scrollWidth>dialog.clientWidth+1||inside.scrollWidth>inside.clientWidth+1)issues.push(k);
            dialog.close();
          }
          return issues;
        }""",LABS)
        ensure(not overflow,(w,overflow))
    p.locator('#math').click()
    ensure(p.locator('.symbols:visible,.refs:visible').count()==0 and
           p.locator('.explain:visible').count()==26,"Chinese reading mode")
    p.locator('#math').click()
    ensure(p.locator('.symbols:visible').count()==26,"Restore formulas")
    p.locator('#prooflist').click()
    ensure(p.locator('#matches .choice').count()==len(entries),"Proof index")
    p.locator('#term').fill("第三日")
    hits=p.locator('#matches .choice').count()
    ensure(hits>=5,hits)
    p.locator('#term').fill("Comparison.exact17")
    p.locator('#matches .choice').click()
    ensure(p.locator('#caption').inner_text()=="Comparison.exact17","Proof caption")
    p.locator('#whole summary').click()
    ensure("theorem exact17" in p.locator('#activeSource').text_content(),"Visible proof")
    p.locator('#browse').click()
    ensure(p.locator('#term').input_value()=="Comparison.exact17","Retain search")
    p.keyboard.press("Escape")
    p.set_viewport_size({"width":1440,"height":900})
    p.goto(book.HTML.as_uri()+"#proof/Comparison.exact17")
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
    p.locator('#jump').select_option('rule')
    p.wait_for_function("location.hash==='#rule'")
    p.locator('#rule .refs a').first.click()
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
    ensure(not errors,errors)
    result.update(status="PASS",network_requests=0)
    dump(VER/"报告检查.json",result)
    print(json.dumps(result,ensure_ascii=False))


if __name__=="__main__":
    main()
