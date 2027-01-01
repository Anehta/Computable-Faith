"""End-to-end checks of the *delivered* offline reader, its calculations,
Chinese captions, database, PDF and local links. Requires Playwright + Chromium
and PyMuPDF. Lean is checked separately with verify.py.
"""
from collections import Counter
import csv
import json
from pathlib import Path
import re
from urllib.parse import unquote

import pymupdf
from book import ROOT, PARENT, HTML, PDF, VER, generate, digest, layout, must, read, DOC
from localbrowser import chromium

WIDTHS=(1440,1100,975,831,800,390,320)
OUT=VER/"报告检查.json"


def table(s):
    with (VER/(s+".tsv")).open("r",encoding="utf-8-sig",newline="") as f:
        return list(csv.reader(f,delimiter="\t"))[1:]


def count_pdf(p):
    p.emulate_media(media="print")
    p.evaluate("document.fonts.ready")
    rows=layout(p)
    must(len(rows)==76 and all(x["gap"]>=10 and not x["offside"] for x in rows),rows)
    toc=p.evaluate("data.pages")
    headers=p.evaluate('$$(".index a").map(x=>Number(x.hash.substring(2)))')
    must(len(headers)==16 and sorted(set(headers))==headers,headers)
    norm=lambda s:re.sub(r"\s+","",s)
    with pymupdf.open(PDF) as doc:
        must(len(doc)==len(toc)==76,"PDF pages")
        pages=doc.get_toc()
        must(all(1<=item[2]<=len(doc) for item in pages),pages)
        clean=0
        links=0
        words=0
        for ix,page in enumerate(doc,1):
            must(abs(page.rect.width-595)<1 and abs(page.rect.height-842)<1,ix)
            text=page.get_text()
            must("�" not in text and "□" not in text and "\x00" not in text,ix)
            head=norm(toc[ix-1][1])
            must(head in norm(text),(ix,head,text[:90]))
            must(any(norm(item[1])==head and item[2]==ix for item in pages),("Outline",ix,head))
            if ix>1:
                must(f"{ix:02d}" in [x.strip() for x in text.splitlines()],("Folio",ix))
            for block in page.get_text("blocks"):
                x0,y0,x1,y1=block[:4]
                must(x0>-2 and x1<page.rect.width+2 and y0>-2 and y1<page.rect.height+2,block)
            nav=page.get_links()
            expected=([3] if ix>1 else [])+(headers if ix==3 else [])
            must([t["page"]+1 for t in nav]==expected,("Destinations",ix,nav))
            must(all(t["kind"] in [1,4] for t in nav),("Nonlocal links",ix))
            words+=len(norm(text))
            links+=len(nav)
            clean+=1
        must("可能世界" in doc[3].get_text(),"Plain language")
        must("29" in doc[27].get_text() and "24" in doc[30].get_text(),"Minimum")
        must("878" in doc[74].get_text() and "44" in doc[74].get_text(),"Count in PDF")
        for i,terms in [(43,["33","44","23"]),(46,["2,352"]),(47,["J0018","J1194"]),
                        (48,["J2281","J2283"]),(50,["44","48","52","57"]),(56,["N3150","N4901"]),(57,["5,040","22"]),(58,["48","52","56","61"]),(70,["Z023","216","160"]),(71,["Z043","Z200","33"]),(72,["44","48","N4901","N5021"]),(73,["11","749"]),(75,["95,956","213,900","296"])]:
            must(all(t in norm(doc[i-1].get_text()) for t in terms),("Missing data",i))
    p.emulate_media(media="screen")
    return dict(pages=clean,outline=len(pages),pdf_links=links,pdf_characters=words,
                footer_gap_min_px=min(x["gap"] for x in rows[1:]),pdf_sha256=digest(PDF))


def goto(p,route):
    p.evaluate("""r=>{history.replaceState(null,"","#"+r);show()}""",route)


def walk(p):
    ev=p.evaluate
    click=lambda q:p.locator(q).first.click()
    p.locator("#pages").select_option("18")
    p.wait_for_function('location.hash==="#p18"')
    click("#next")
    p.wait_for_function('location.hash==="#p19"')
    click("#prev")
    p.wait_for_function('location.hash==="#p18"')
    click("#p18 .refs a")
    p.wait_for_function('view==="proof" && proofId==="Word.uncreated"')
    p.locator("#findP").fill("Court.")
    must(ev('$$(".findrow").length>5'),"Proof query")
    click('[data-action=chooseProof][data-x="Court.stillFree"]')
    must(ev('$("#bodyP").textContent.startsWith("theorem stillFree")'),"Proof details")
    click('[data-action=proof][data-x="SelfReport.noDiscount"]')
    must(ev('proofId==="SelfReport.noDiscount"'),"Proof suggestions")
    click('[data-tab=titles]')
    p.wait_for_function('view==="titles"')
    check='[data-check=title][data-id="H.realized"]'
    p.locator(check).uncheck()
    must(ev('$("#tresult .answer").dataset.done==="false"'),"No right without fulfilment")
    click('[data-action=tadd]')
    must(p.locator(check).is_checked(),"Restore shortest route")
    click('[data-action=tmode][data-x=titles]')
    click('[data-action=tpick][data-x=self]')
    p.locator('[data-check=title][data-id="Q.correct"]').uncheck()
    must(ev('$("#tresult .answer").dataset.done==="false"'),"Self-report not sufficient")
    click('[data-tab=menu]')
    p.wait_for_function('view==="menu"')
    p.locator('[data-check=old][data-id="W.noSelf"]').uncheck()
    must(ev('$("#oldresult .answer").dataset.done==="false"'),"P82")
    click('[data-action=ofill]')
    must(ev('$("#oldresult .answer").dataset.done==="true"'),"P82 fix")
    p.locator("#plans").select_option("0")
    must(ev("oldSet.size===29"),"P01")
    click('[data-action=opick][data-x=twenty]')
    must(ev('oldSet.size===20&&$("#oldresult .answer").dataset.done==="false"'),"20")
    click('[data-tab=detail]')
    p.wait_for_function('view==="detail"')
    p.locator("#z3").uncheck()
    must(ev('$("#dresult .answer").dataset.done==="true"'),"One missing time step")
    p.locator("#z2").uncheck()
    must(ev('$("#dresult .answer").dataset.done==="false"'),"Inconsistent ordering")
    click('[data-action=dset][data-x=all]')
    must(ev('$("#dresult .answer").dataset.done==="true"'),"All the details")
    click('[data-tab=bible]')
    p.wait_for_function('view==="bible"')
    p.locator("#findQ").fill("K08")
    must(ev('qId==="K08"&&!$("#caseText input").checked'),"K08 unused")
    p.locator("#bank").select_option("allOne")
    must(ev('$("#caseText input").checked'),"Keep K08 for models")
    p.locator("#findQ").fill("")
    p.locator("#fieldQ").select_option("否定")
    must(ev('qId==="T05"&&$$("#qlist .findrow").length===1'),"Single negative target")
    p.locator("#fieldQ").select_option("门徒生活")
    must(ev('$$("#qlist .findrow").length===25'),"Practice")
    p.locator("#fieldQ").select_option("")
    p.locator("#bank").select_option("shortest")
    p.locator("#findQ").fill("C01")
    must(ev('qId==="C01"'),"C01")
    p.locator('[data-slot="C01.1"] input').uncheck()
    must(ev('$("#nselected").textContent==="528"&&$("#caseText .decision").textContent==="未决"'),"Actual removal")
    click('[data-action=resetQ]')
    must(ev('$("#caseText .decision").textContent==="肯定"'),"Restored")
    click('[data-tab=cost]')
    p.wait_for_function('view==="cost"')
    must(ev('$$("[data-cost]").map(d=>d.dataset.cost)')==["49,525","46,527","45,529"],"Three readings")
    p.locator("#cap").select_option("23")
    must(ev('$("#costresult").textContent.includes("没有可行")'),"Too few")
    p.locator("#protect").check()
    p.locator("#cap").select_option("29")
    p.locator("#target").select_option("mine")
    must(ev('$$("[data-cost]").map(d=>d.dataset.cost)')==["40,525","37,527"],"No direct 17 and 18")
    click("#costresult details summary")
    click('#costresult a[href*="shared"]')
    p.wait_for_function('view==="bible"&&bank==="shared"')
    must(ev("selected.size===525&&external().length===2"),"Shared links")
    click('[data-tab=book]')
    p.wait_for_function('view==="book"')
    return True


def proofs(p):
    goto(p,"proof")
    items=p.evaluate(r"""()=>{searchP="";proofUpdate(true);
      const checked=[],fails=[];
      for(const el of $$("#plist button")){
        const id=el.dataset.x;
        proofContent(id);
        const t=getProof(id),body=$("#bodyP").textContent;
        if(!body.startsWith("theorem "+id.split(".").at(-1))||!body.includes(":=")||
          !data.files[t.path].split("\n").slice(t.line-1).join("\n").startsWith(body)||
          $("#statement").textContent!==t.statement||$("#proofText h2").textContent!==t.note||
          !t.note.match(/[\u4e00-\u9fff]/)||t.uses.some(k=>!data.trace[k])||body.includes("\ntheorem "))fails.push(id);
        else checked.push("Canon."+id)
      }
      const hrefs=$$("#reader .refs a").map(x=>x.hash.split("/")[1]);
      for(const id of hrefs)if(!getProof(id))fails.push(id);
      return [checked,fails,hrefs.length]
    }""")
    trace=json.loads(read(VER/"trace.json"))
    must(not items[1] and len(items[0])==len(trace)==878 and set(items[0])==set(trace),(len(items[0]),items[1]))
    must(all((ROOT/x["path"]).is_file() for x in trace.values()),"Bad proof path")
    return dict(theorem_notes=len(trace),opened_proofs=len(items[0]),proof_links=items[2])


def exercises(p):
    parts={}
    goto(p,"titles")
    parts["titles"]=p.evaluate("""()=>{
      let tested=0,modes={};
      const check=positive=>{
        titleUpdate();
        let [chr,title,right,faith]=$$("#tresult .status").map(x=>x.classList.contains("pass"));
        let done=$("#tresult .answer").dataset.done==="true";
        if(done!==positive||faith||done!==(chr&&title&&(!["personal","solo"].includes(titleMode)||right)))throw Error(titleMode+" "+[...named].join(" "));
        tested++;
      };
      for(let mode of ["titles","named","personal","solo"]){
        titleMode=mode;named=new Set();titleView();check(false);
        const rows=titleRows();
        modes[mode]=[rows.length,Math.min(...rows.map(r=>r.length))];
        for(const [i,row] of rows.entries()){
          named=new Set(row);check(true);
          for(const k of row){named.delete(k);check(false);named.add(k)}
        }
        document.querySelector('[data-action=tpick][data-x=all]').click();
        if(named.size!==$$('[data-check=title]').length)throw Error("mode blocks");
        check(true)
      }
      return {modes,tested}
    }""")
    must(parts["titles"]["modes"]==dict(titles=[6,5],named=[12,4],personal=[12,5],solo=[1,7]),"Modes")
    goto(p,"menu")
    parts["plans"]=p.evaluate("""()=>{
      let deleted=0;
      for(const [i,r] of c.routes.entries()){
        oldSet=new Set(r);oldUpdate();
        if(misses(oldSet).length||$("#plans").value!==String(i)||$("#oldresult .answer").dataset.done!=="true")throw Error("Plan "+i);
        for(const k of r){
          oldSet.delete(k);
          if(!misses(oldSet).length||c.routes.some(a=>has(oldSet,a)))throw Error("Redundant "+i+" "+k);
          oldSet.add(k);deleted++
        }
      }
      return {routes:c.routes.length,deleted,missing:gaps53.length,common:c.routes.reduce((a,r)=>a.filter(k=>r.includes(k)),c.menu).length}
    }""")
    must([parts["plans"][k] for k in ["routes","missing","common"]]==[84,41,24],parts["plans"])
    goto(p,"detail")
    parts["seven"]=p.evaluate("""()=>{
      let allowed=0;
      for(let i=0;i<128;i++){
        detailBits=Array.from({length:7},(_,b)=>!!(i&(1<<b)));detailUpdate();
        const [, ,a,b,c]=detailBits,valid=(a||b)&&(b||c);
        if(($("#dresult .answer").dataset.done==="true")!==valid)throw Error("Seven "+i);
        if(valid){
          const [x,y,z,t]=$$("#dresult .ticks strong").map(el=>Number(el.innerText));
          if(!(x<z&&y<t&&x<t&&a===(x<y)&&b===(y<z)&&c===(z<t)))throw Error("Moments "+i);
          allowed++
        }
      }
      return [allowed,128-allowed]
    }""")
    must(parts["seven"]==[80,48],"Details")
    goto(p,"cost")
    costs=p.evaluate("""()=>{
      let checks=[];
      for(let b of [false,true])for(let n=23;n<=31;n++)for(let goal of Object.keys(goals)){
        const r=combinations(n,b,goal);
        for(let s of r){
          if(s.direct>n||(b&&(s.offer.includes("t17")||s.offer.includes("t18")))||
             s.direct!==countDirect(s.offer)||s.num!==(525+2*s.r+2*s.u))throw Error("Bad cost");
          let replacement=[...(s.r?["L.overlap","L.change","L.warning"]:[]),...(s.u?["t09"]:[])];
          if(!eq(c.routes[s.n],[...s.offer,...replacement]))throw Error("Bad exchange");
          if(goal==="fix"&&s.fixes.length!==6)throw Error("Fixes")
        }
        checks.push([b,n,goal,r.map(x=>[x.total,x.num])])
      }return checks
    }""")
    rows=table("扩充目标")
    for b,n,g,values in costs:
        options=[(int(r[dict(old=5,early=5,named=6,mine=7,fix=8)[g]])+(5 if g=="early" else 0),int(r[4]))
                 for r in rows if r[:2]==[str(b),str(min(29,n))]]
        want={a for a in options if not any(z[0]<=a[0] and z[1]<=a[1] and a!=z for z in options)}
        must({tuple(x) for x in values}==want,("Costs",b,n,g,values,want))
    parts["price_settings"]=len(costs)
    return parts


def bible(p):
    goto(p,"bible")
    check=p.evaluate("""()=>{
      let answers={},counts={},opened=[],used=0,loss={},issues=[];
      for(let k of Object.keys(banks)){
        bank=k;selected=new Set(banks[k]);
        const bag=new Set([...selected,...external()]);
        counts[k]=selected.size;
        answers[k]=Object.keys(data.db).map(id=>[id,conclusion(id,bag)]);
        if(["shortest","alternate","shared","middle"].includes(k)){
          const fixed=answers[k].filter(([,s])=>s!=="未决");
          let necessary=0;
          for(let t of selected){
            bag.delete(t);
            if(fixed.some(([id,x])=>conclusion(id,bag)!==x))necessary++;
            bag.add(t)
          }
          loss[k]=necessary
        }
      }
      bank="shortest";selected=new Set(banks[bank]);qFilter=searchQ="";
      for(let id of Object.keys(data.db)){
        qId=id;bibleUpdate();
        if($("#caseText h2").textContent!==data.db[id].title||
          $$("#caseText .premise").length!==data.db[id].premises.length||
          !$("#caseText").textContent||$("#caseText").textContent.includes("undefined"))issues.push(id);
        opened.push(id);
        used+=$$("#caseText .premise").length
      }
      for(const [k,t] of Object.entries(T)){
        if(!t.name||!t.short||!t.limit||t.refs.some(r=>!data.refs[r])||(t.related||[]).some(r=>!data.db[r]))issues.push(k)
      }
      return {answers,counts,opened,used,loss,issues,banks}
    }""")
    expected={r[0]:r[4] for r in table("经文判定")}
    must(set(expected)==set(check["opened"]) and len(expected)==265,"Questions")
    must(Counter(expected.values())=={"肯定":232,"否定":1,"未决":32},"Answers")
    must(check["used"]==605 and not check["issues"],check["issues"])
    for k,answers in check["answers"].items():
        must(dict(answers)==expected,k)
    slots=table("经文前提")
    for k,i in dict(shortest=9,alternate=10,shared=11,middle=12,allOne=13,allTwo=14).items():
        must(set(check["banks"][k])=={r[0] for r in slots if r[i]=="1"},k)
    must(set(check["banks"]["filtered"])=={r[0] for r in slots if r[7]=="0"},"Filter")
    must(all(check["counts"][k]==v for k,v in check["loss"].items()),check["loss"])
    return dict(questions=len(check["opened"]),slots=check["used"],banks=check["counts"],
                lost_one_at_a_time=check["loss"],answers=Counter(expected.values()))


def joint(p):
    ev=p.evaluate
    goto(p,"joint")
    def preset(tag):
        p.locator(f'[data-action=jpreset][data-x="{tag}"]').click()
    def expect(n,done=True):
        must(ev('Number($("#jmin").innerText)')==n,n)
        must(ev('$("#janswer .answer").dataset.done')==str(done).lower(),n)
    preset("standard")
    expect(44)
    must(ev('$("#jplans").value==="J2281"&&$$("#jtest .key").length===80'),"Initial plan")
    for k in ["U","H.sole","H.purpose","W.noSelf","L.warning","t08"]:
        el=p.locator('[data-check=jtest][data-id="'+k+'"]')
        el.uncheck()
        expect(44,False)
        el.check()
        expect(44)
    p.locator("#ja0").uncheck()
    expect(44,False)
    p.locator('[data-action=jreset]').click()
    expect(44)
    preset("friend")
    expect(46)
    must(ev('$("#jplans").value==="J2283"'),"Andrew")
    preset("all")
    expect(33)
    must(ev('$("#jplans").length===2352&&$("#jplans").value==="J1194"'),"All plans")
    p.locator('#jplans').select_option("J0018")
    must(ev('countDirect([...jsel])===28'),"Alternative shortest plan")
    p.locator('[data-action=jclear]').click()
    expect(33,False)
    p.locator('[data-action=jall]').click()
    expect(33)
    preset("strong")
    expect(42)
    preset("backup")
    for k,n in [(1,48),(2,52),(3,57)]:
        p.locator("#jloss").select_option(str(k))
        expect(n)
    p.locator("#jloss").select_option("4")
    must(ev('$("#jtable").innerText.includes("没有足够")'),"No backup after four withdrawals")
    preset("none")
    must(ev('$("#jtable").innerText.includes("76")'),"No recognition step")
    goto(p,"joint/J2281")
    must(ev('$("#jplans").value==="J2281"'),"Local deep link")
    preset("standard")
    result=ev("""()=>{
      const lengths=[],price=[],main={},removed=[],shapes=[];
      for(let k=0;k<=4;k++){
        const plans=jAll(k);
        lengths.push(plans.length);
        shapes.push(jCells(k).length);
        let deletions=0;
        for(const r of plans){
          const bag=new Set(r.arr);
          if(!jCheck(bag,true,k).ok||jCheck(bag,false,k).ok)throw Error(r.num);
          for(const key of r.arr){
            bag.delete(key);
            if(jCheck(bag,true,k).ok)throw Error(r.num+" "+key);
            bag.add(key);deletions++
          }
          if(!k)main[r.num]=[r.arr.length+1,r.direct,c.all80.filter(t=>bag.has(t)).join(" ")]
        }
        removed.push(deletions);
        if(k===4)continue;
        for(const mode of ["plain","U","B"])for(const protect of [false,true])for(let cap=23;cap<=31;cap++){
          const rows=jFilter({...jInit(),mode,protect,k,cap});
          if(!rows.length)continue;
          const m=rows[0].arr.length+1;
          price.push([mode==="plain"?"普通":mode,k,cap,Number(protect),m,m-1,rows.filter(r=>r.arr.length+1===m).length])
        }
      }
      const singles=jWays.map((w,i)=>["U","B"].map(mode=>{
        const allow=jWays.map((q,n)=>i===n);
        return jFilter({...jInit(),mode,allow})[0].arr.length+1
      }));
      return {main,lengths,shapes,removed,price,singles}
    }""")
    source={r[0]:[int(r[4]),int(r[6]),r[10]] for r in table("全题方案")}
    must(result.pop("main")==source and len(source)==2352,"Check every minimal plan")
    price=[[r[0],*map(int,r[1:7])] for r in table("认人复核")]
    must(result.pop("price")==price and len(price)==208,"Compare each price")
    must(result["shapes"]==[28,30,20,5,0] and result["removed"][0]==95956,result)
    must(result["singles"]==[[44,42],[46,44],[46,44],[47,45]],result)
    return dict(**result,compared=len(source),budgets=len(price))


def extra_people(p):
    goto(p,"joint/N4901")
    ev=p.evaluate
    p.locator('[data-action=jpreset][data-x=wide]').click()
    must(ev('$("#jplans").value==="N4901"&&$$("#jtest .key").length===85&&$("#jmin").innerText==="48"'),"New scope")
    for k in ["G.fromFather","G.bySon","G.source","G.unbegotten","G.sender","U","L.rest"]:
        box=p.locator('[data-check=jtest][data-id="'+k+'"]')
        box.uncheck()
        must(ev('$("#janswer .answer").dataset.done==="false"'),k)
        if k=="G.sender":
            p.locator('[data-check=jtest][data-id=t22]').check()
            must(ev('$("#janswer .answer").dataset.done==="true"'),"Can reuse 22")
            p.locator('[data-check=jtest][data-id=t22]').uncheck()
        box.check()
        must(ev('$("#janswer .answer").dataset.done==="true"'),k)
    p.locator('[data-action=jpreset][data-x=split]').click()
    must(ev('$("#jplans").value==="N3150"&&$("#jmin").innerText==="44"'),"No 8,17,18 or B")
    p.locator('[data-action=jpreset][data-x=wideplus]').click()
    must(ev('$("#jmin").innerText==="52"'),"Loss with low direct cap")
    p.locator("#jwide").select_option("old")
    must(ev('$("#jmin").innerText==="48"&&$("#j08").disabled'),"Switch to 80")
    goto(p,"joint/N4903")
    must(ev('$("#jplans").value==="N4903"&&$("#jtotal").innerText==="5040"'),"All 5040")
    values=ev("""()=>{
      const deletions=[],cost=[],lists=[],parts=[],all={},order=[...c.all80,...c.five],risk=[];
      for(let k=0;k<=4;k++){
        const rows=jAll(k,true);
        parts.push(nCells(k).length);
        lists.push(rows.length);
        let removed=0;
        for(const r of rows){
          const bag=new Set(r.arr);
          if(!jCheck(bag,true,k,true).ok||jCheck(bag,false,k,true).ok)throw Error(r.num);
          for(const key of r.arr){
            bag.delete(key);
            if(jCheck(bag,true,k,true).ok)throw Error(r.num+" "+key);
            bag.add(key);removed++
          }
          if(!k)all[r.num]=[r.arr.length+1,r.direct,order.filter(t=>bag.has(t)).join(" ")]
        }
        deletions.push(removed);
        for(const mode of ["U","B"]){
          const choices=jFilter({...scope85(),mode,k});
          risk.push([k,mode,choices.length?choices[0].arr.length+1:null,choices.length])
        }
      }
      for(const no8 of [false,true])for(const b of [false,true])for(const protect of [false,true]){
        for(let cap=21;cap<=31;cap++){
          const rows=jFilter({...scope85(),mode:b?"noB":"all",no8,protect,cap});
          const min=rows.length?rows[0].arr.length+1:"无";
          cost.push([+no8,+b,+protect,cap,min,rows.filter(r=>r.arr.length+1===min).length,
            rows.length?rows[0].num:"",rows.length?rows[0].direct:""].map(String))
        }
      }
      return {deletions,cost,lists,parts,all,risk}
    }""")
    docs=json.loads(read(VER/"finite.json"))["joint"]["persons"]
    source={r[0]:[int(r[4]),int(r[5]),r[-1]] for r in table("位格方案")}
    must(values.pop("all")==source and len(source)==5040,"85 candidates, every plan")
    budget=values.pop("cost")
    must(budget==table("位格预算") and len(budget)==88,"85-candidate budget table")
    must(values["deletions"][0]==213900 and values["risk"]==docs["reserve"],values)
    return dict(**values,compared=len(source),budgets=len(budget))


def cut_tests(p):
    ev=p.evaluate
    goto(p,"cuts/Z023")
    must(ev("zFocus===22 && zBan.has('t10') && zBan.has('W.via') && $('#zpanel .zstat').dataset.closed==='1'"),"Z023")
    p.locator('[data-action="zundo"][data-x="W.via"]').click()
    must(ev('$("#zpanel .zstat a").hash==="#joint/N2538"'),"through the Word")
    p.locator("#zadd").select_option("W.via")
    must(ev("zBan.size===2 && $('#zpanel .zstat').dataset.count==='0'"),"both")
    p.locator("#zgroup").select_option("213")
    must(ev("zBan.has('G.fromFather') && zBan.has('t08') && zBan.size===2"),"changed group")
    p.locator("#zadd").select_option("t01")
    must(ev("$('#zpanel .zstat').dataset.closed==='2' && !$('.zret a')"),"multiple losses")
    p.locator("[data-action=zbest]").click()
    must(ev("$('#zpanel .zstat').dataset.count==='8' && $('#zpanel .zstat a').hash==='#joint/N4901'"),"eight alternatives")
    p.locator("#zpanel .zstat a").click()
    p.wait_for_function('view==="joint" && pref.loaded==="N4901"')
    goto(p,"cuts")
    p.locator("[data-action=zfree]").click()
    must(ev("zBan.size===11 && $('#zpanel .zstat').dataset.count==='5040'"),"irrelevant")
    p.locator("[data-action=zclear]").click()
    must(ev("!zBan.size && $('#zadd').options.length===86"),"reset")
    out=ev("""()=>{
      const assert=(t,label)=>{if(!t)throw Error(label)};
      const results=[], xs=jAll(0,true);
      for(const row of xs){
        const set=new Set(row.arr);
        assert(c.lossGroups.every(s=>s.some(k=>set.has(k))),row.num)
      }
      for(const [n,group] of c.lossGroups.entries()){
        zFocus=n;zBan=new Set(group);zDraw();
        assert($("#zpanel .zstat").dataset.count==="0"&&$("#zpanel .zstat").dataset.closed==="1",zCode(n));
        const links=$$("#zpanel .zret a").map(a=>a.hash.split("/").pop());
        assert(links.length===group.length,zCode(n));
        group.forEach((k,j)=>{
          let ban=new Set(group);ban.delete(k);
          const row=xs.find(r=>zAllow(r,ban));
          assert(row&&row.num===links[j]&&row.num===c.returns[n][j]&&row.arr.includes(k),zCode(n)+k);
          results.push([zCode(n),k,[...ban].join(" "),row.num,String(row.arr.length+1),String(row.direct)])
        })
      }
      let seed=517241;
      const random=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296};
      let good=0;
      for(let i=0;i<250;i++){
        const p=(i%25)/140, omitted=new Set(zPool.filter(k=>random()<p));
        const {gone,left}=zDecide(omitted);
        assert((gone.length===0)===(left.length!==0),"selection "+i);
        if(left.length)good++;
      }
      assert(good>0&&good<250,"both outcomes");
      const used=uniq(c.lossGroups.flat());
      assert(used.length===74&&c.unused85.every(k=>!used.includes(k)),"classification");
      assert(c.common44.length===44 && c.eightChoices.length===8,"grid");
      assert(c.byHand.length===32 && c.trimmedGroups.length===47,"lower bounds");
      zChoose(199);
      return {cases:results,groups:c.lossGroups.length,plans:xs.length,samples:250,successes:good,byHand:[33,48]}
    }""")
    cases=out.pop("cases")
    must(cases==table("逐项恢复") and len(cases)==749,"all returns")
    return dict(**out,restorations=len(cases))


def screen(p):
    bad=[]
    for width in WIDTHS:
        p.set_viewport_size({"width":width,"height":830})
        for key in ["p4","titles","menu","detail","cost","joint","cuts","bible","proof","trail"]:
            goto(p,key)
            info=p.evaluate("""()=>{
              for(let s of $$("#studio details"))s.open=true;
              const scope=view==="book"?"#reader":"#studio";
              const root=document.documentElement;
              const beyond=[...document.querySelectorAll(scope+" :is(.page,table,td,th,article,.answer,pre,input,select,button,.keygroup,section)")].filter(x=>{
                 const b=x.getBoundingClientRect();
                 return b.width>0&&(b.x< -1||b.right>innerWidth+1)
              }).map(x=>x.tagName+" "+x.className).slice(0,5);
              return [root.scrollWidth-root.clientWidth,beyond]
            }""")
            if info[0]>1 or info[1]:
                bad.append((width,key,info))
    must(not bad,bad)
    goto(p,"trail")
    hrefs=p.evaluate("""()=>$$('a').map(a=>a.getAttribute('href')).filter(x=>x&&!x.startsWith("#"))""")
    for href in hrefs:
        path=(ROOT/unquote(href.split("#")[0])).resolve()
        must(path.is_relative_to(PARENT) and path.is_file(),href)
    p.set_viewport_size({"width":390,"height":820})
    goto(p,"titles")
    p.locator(".float-result").click()
    must(p.locator("#tresult .answer").bounding_box()["y"]<300,"Mobile button")
    return dict(widths=WIDTHS,file_links=len(set(hrefs)))


def main():
    must(generate(check=True)==76,"Generated HTML")
    errors=[]
    outside=[]
    with chromium() as ctx:
        ctx.on("request",lambda r:outside.append(r.url) if not r.url.startswith("file:") else None)
        p=ctx.new_page()
        p.set_default_timeout(6000)
        p.on("pageerror",lambda ex:errors.append(str(ex)))
        p.goto(HTML.resolve().as_uri())
        result=count_pdf(p)
        result["walk"]=walk(p)
        result.update(proofs(p))
        result["experiments"]=exercises(p)
        result["bible"]=bible(p)
        result["joint"]=joint(p)
        result["persons"]=extra_people(p)
        result["cuts"]=cut_tests(p)
        result.update(screen(p))
    must(not errors and not outside,(errors,outside))
    result.update(status="PASS",network_requests=0,html_sha256=digest(HTML),html_bytes=HTML.stat().st_size)
    OUT.write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n","utf8",newline="\n")
    print(json.dumps(result,ensure_ascii=False))


if __name__=="__main__":
    main()
