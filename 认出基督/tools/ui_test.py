"""Exercise the released reader and its offline companion, with no network."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
from urllib.parse import unquote
import report
import desk
from report import HERE, ROOT, VER, PDF, save, ensure
from localbrowser import chromium

def h(p): return sha256(p.read_bytes()).hexdigest()

TESTS=r"""()=>{
  const ok=(x,m)=>{if(!x)throw Error('Failed '+m)};
  const results={};
  let n=0,goal=0,neg=0;
  for(let i=0;i<(1<<11);i++){
    const z=Object.fromEntries(Array.from({length:11},(_,k)=>[k+1,i>>k&1?1:-1]));
    let x=sxCalc(z);
    let legal=+(z[10]===1||z[11]===1);
    ok(x.n===legal&&x.y===+(i===2047),'response '+i);
    n+=x.n;goal+=x.yes;neg+=x.no;
  }
  ok(n===1536&&goal+neg===3071,'Simeon');
  results.simeon=[2048,n,goal+neg];
  for(let j=1;j<=11;j++){
    const v=sxSet('all');v[j]=0;
    const x=sxCalc(v);ok(x.n===2&&x.yes===2&&x.no===1,'omission '+j);
  }
  let x=tValues(new Set()),y=tValues(new Set(titleBase)),v=tValues(new Set(titleFull));
  ok(x.all===8388608&&x.bare===128&&x.full===1&&y.all===128&&y.cost===17&&y.bare===128&&v.cost===24,'prices');
  let forced=0;
  for(let i=0;i<23;i++){
    const s=new Set(titleFull);s.delete(i+1);
    const z=tValues(s);ok(z.all===2&&z.full===1,'drop '+i);
    forced+=+(z.bare===1);
  }
  ok(forced===16&&[1,4,5,7,8,9].every(j=>titleBase.includes(j)),'16');
  results.title=[x.all,x.bare,x.full,forced];
  const loopChecks=Object.entries(presets).map(([k])=>analyze(fresh(k)));
  ok(loopChecks[0].swaps.some(x=>x.j==='n1'&&x.eq&&!x.prior),'H3');
  ok(!loopChecks[1].derivable&&!loopChecks[2].derivable&&loopChecks[2].deleted===1&&!loopChecks[3].derivable,'withdrawal');
  ok(loopChecks[4].derivable&&loopChecks[5].derivable&&!loopChecks[6].derivable&&loopChecks[7].conflict.includes('crown'),'labels');
  ok(parseRules('n0 -> n2\nn2 → bare').rows.length===2&&parseRules('xyz -> bare').error[0]===1,'user rules');
  results.presets=loopChecks.length;
  let rolesCount=0,joined=0,treeCount=0;
  for(let i=0;i<(1<<13);i++){
    const s=new Set(titleFull.slice(0,13).filter(k=>i>>(k-1)&1));
    const a=three(s).filter(r=>!r[1].length).length;
    rolesCount+=2**(3-a);
    const t=new Set([...s].map(x=>x-1));
    if(components(person,0,t).length===1&&components(job,10,t).length===1){
      joined++;treeCount+=+(t.size===6);
    }
  }
  ok(rolesCount===59415&&joined===2912&&treeCount===375,'three offices '+rolesCount+' '+joined+' '+treeCount);
  results.office=[8192,rolesCount,joined,treeCount];
  ok(possibilities.length===97&&spectrumOf({}).total===1627389952,'all');
  let old=spectrumOf(choices(oldNs));
  ok(old.total===192&&old.yes.length===1&&old.yes[0]===5,'22');
  ok(spectrumOf({5:-1,6:1,13:1}).total===0,'contradiction');
  let sum=0;
  for(let i=0;i<128;i++){
    const v=Object.fromEntries(ix7.map((k,n)=>[k,i>>n&1?1:-1]));
    sum+=spectrumOf(v).total;
  }
  ok(sum===1627389952,'spectrum');results.spectrum=[128,97,sum];
  ok(unions(allN)[0].length===107&&unions(oldNs)[0].length===94,'prices');
  ok(unions([6]).map(x=>x.length).join()==='11,14'&&unions([28]).map(x=>x.length).join()==='8,8','alternatives');
  const widths=[0,1,2,3,4].map(k=>D.cards.filter(x=>x.tags[k]!=='-').length);
  ok(widths.join()==='107,94,90,77,88'&&D.cards.filter(x=>x.changed).length===23,'card versions');
  results.comparison=widths;
  const blank=blanks(masksOf(schemes.base));
  ok(bins.size===4140&&bins.hit===260&&blank.num===882&&blank.robust===1,'samples');
  results.senses=[bins.size,bins.hit,blank.num];
  const badRefs=[], links=new Set(),holder=document.createElement('div');
  function scan(s){
    holder.innerHTML=s;
    holder.querySelectorAll('a[href]').forEach(a=>links.add(a.getAttribute('href')));
  }
  for(const n of indexKeys){
    const d=idx[n];
    ok(d.uses.every(o=>idx[o])&&d.statement&&d.path,'index '+n);
    scan(proofText(n));
  }
  const pure=vCalc({}),packed=vCalc(voiceSet("gap"));
  ok(pure.num===2147483648&&pure.forced===2616833&&!pure.can,'31 checks');
  ok(packed.num===4&&packed.forced===3&&!packed.can,'two payoffs');
  ok(vCalc(voiceSet('loop')).prior&&!vCalc(voiceSet('loop')).can,'back-reference');
  let cuts=[0,0,0,0];
  for(let i=1;i<=31;i++){
    let fail=voiceSet("all");fail[i]=-1;
    ok(vCalc(fail).can,'one fault');
    for(let j=1;j<i;j++){
      fail[j]=-1;
      const pair=(i===31||i>=20)&&j<=3;
      ok(vCalc(fail).can!==pair,'pair '+[i,j]);
      if(pair)cuts[2]++;
      for(let k=1;k<j;k++){
        fail[k]=-1;
        const tri=i>=20&&j>=12&&j<20&&k>=4&&k<12;
        ok(vCalc(fail).can===!(i>=20&&(k<=3||tri)),'triple '+[i,j,k]);
        if(tri)cuts[3]++;fail[k]=1;
      }
      fail[j]=1;
    }
  }
  ok(cuts[2]===36&&cuts[3]===768,'cuts');
  for(const ids of linesV){
    for(let q=0;q<2**ids.length;q++){
      const z=Object.fromEntries(vAll.map(n=>[n,-1]));
      ids.forEach((k,i)=>z[k]=q>>i&1?1:-1);
      const r=vCalc(z);
      ok(r.num===1&&r.can===(q===2**ids.length-1)&&r.forced===+r.can,'single path '+q);
    }
  }
  results.voices=[pure.num,pure.forced,cuts[2],cuts[3],8192];
  let works=0,least=0;
  for(let i=0;i<128;i++){
    const s=new Set(seqVoice(0,7).filter(j=>i>>j&1)),z=mCompute(s);
    ok((z.ways.length>0)===(z.neg.length===0)&&z.worlds.includes(z.must),'six cases '+i);
    if(!z.neg.length){works++;if(s.size===3)least++}
  }
  ok(works===39&&least===3&&mCompute(new Set(mOptions.old[1])).fixed.length===4,'paths');
  ok(oilChoices([0,0]).length===4&&oilChoices([1,-1]).length===1,'oil');
  results.moves=[128,64,works,least];
  ok(x17.length===17&&oldNs.length===22&&D.versions.map(cmpTags).map(t=>t.join(',')).join('|')==='84,65,2,17|101,75,2,24|101,76,2,23|83,68,3,12|82,69,2,11','versions');
  ok(Object.keys(D.versions[1]).filter(x=>!(x in D.versions[2])).join()==='46'&&Object.keys(D.versions[2]).filter(x=>!(x in D.versions[1])).join()==='20','trade');
  results.versions=D.versions.map(cmpTags);
  let adequate=0;
  for(let i=0;i<32768;i++){
    const selected=groupN.filter((t,a)=>i>>a&1),z=fourTest(new Set(selected));
    ok(z.missing.length===0?((i&31)===31):((i&31)!==31&&z.lose.length===4&&z.pass.every((r,j)=>r>=0&&!(selected[j]>>z.lose[r]&1))),'four needs '+i);
    if(!z.missing.length)adequate++;
  }
  ok(adequate===1024,'all four');results.needs=[32768,adequate];
  for(const n of seqVoice(1,118))for(let k=0;k<5;k++)scan(cmpCard(n,k));
  ok(Object.values(D.versions).flatMap(x=>Object.values(x)).every(r=>r[6].every(k=>D.verses[k])),'missing citation');

  const count17=[0,0,0,0,0,0];
  for(let m=0;m<131072;m++){
    const z=decideJ(m);
    [z.spirit,z.fire,z.spirit&&z.fire,z.joined,z.title,z.spirit&&z.fire&&!z.joined].forEach((q,i)=>count17[i]+=+q);
    ok(z.title===jPlan.some(p=>(p&m)===p),'mission '+m);
    ok(!decideJ(m,true).title,'borrowed criterion '+m);
  }
  ok(count17.join()===newF.jordan.counts.join(),'mission counts');
  ok(jPlan.every(m=>newF.jordan.minimal.includes(m))&&jPlan.length===7,'mission paths');
  ok(D.jordan.every(r=>r.refs.every(k=>D.verses[k])),'J refs');
  results.mission=count17;
  let checksL=0;
  for(const h of newF.rooted.selections){
    const item={questions:new Set(h.core.map(Number)),removed:new Set(),world:h.world,people:h.people};
    let z=localCalc(item);
    ok(z.list.length===83&&z.gained.length===23,'atlas all');
    for(const k of h.core){
      item.questions.delete(+k);
      ok(localCalc(item).list.length<83,'core minus '+k);
      item.questions.add(+k);
    }
    item.questions=new Set(oldNs);
    for(const k of z.list){
      item.removed=new Set([k]);
      const result=localCalc(item);
      const affected=oldAtlas.filter(r=>(h.world&&h.people?r.less:r.items).includes(k)
        && !(h.world&&k===22&&[1,25].includes(r.n)) && !(h.people&&k===98&&r.n===20)).map(r=>r.n);
      ok(result.present.size===82&&oldAtlas.every(r=>result.gained.includes(r.n)!==affected.includes(r.n)),'drop '+k);
      checksL++;
    }
  }
  ok(oldAtlas.every(r=>r.pf in idx&&r.less.join()===localItems(r,true,true).join()),'atlas dependencies');
  results.drop=checksL;
  let groupN8=0,groupT=0;
  for(const [word,number] of Object.entries(newF.groups.detail)){
    let hit=0;
    for(let m=0;m<64;m++){
      const z=eCuts(m,word.split('').map(Number));
      ok(z.cost>=0&&z.cost<=2&&(z.cost!==0)===(m!==0),'fault cut '+word);
      hit+=+(z.cost>1);groupT++;
    }
    ok(number===hit,'groups '+word);groupN8+=hit;
  }
  ok(groupT===3328&&groupN8===1117,'groups total');results.errors=[groupT,groupN8];
  let tested8=0;
  for(let a=0;a<=10;a++)for(let b=0;b<=10;b++)for(let c=0;c<=10;c++){
    const xs=[a,b,c];
    for(const high of [false,true]){
      const r=wRows(xs,high);
      ok(xs.every((n,i)=>r.filter(s=>s[i]==='1').length===n),'wrong margins');
      ok(r.filter(s=>s==='111').length===wrange(xs)[+high],'wrong extremes');
      tested8++;
    }
  }
  results.bounds=tested8;
  for(const s of D.jordan)scan(cat(s.refs,cite));
  for(const k of Object.keys(D.versions[3]))scan(seeItem(+k));

  {
    ok(entry9.length===22&&new Set(entry9).size===22,'choice inputs');
    for(let loan of [false,true])for(const drop of [...entry9,'']){
      const z=choose9({allow:new Set(entry9.filter(k=>k!==drop)),loan});
      ok(z.ok===(!loan&&!drop),'single deletion '+drop);
    }
    for(const k of ['court','well'])ok(cite9(k).every(x=>D.verses[x]),'scene');
    ok(seqVoice(55,10).every(x=>D.verses['MRK 14:'+x]),'trial');
    ok(D.stages.every(r=>r.refs.every(k=>D.verses[k])),'attestation sources');
    let edits=0;
    for(const p of marks9)for(const t of marks9)for(const i of [0,1,2,3]){
      for(let opt of [[0,p],[0,p,p&~(1<<i)],marks9]){
        const z=editQuery({spoken:p,truth:t,target:i,allow:new Set(opt)});
        const expected=opt.filter(r=>pos9.some((_,j)=>((p&~t&~r)>>j&1)===1)&&!pos9.some((_,j)=>((p&t&~r|r&~t&~p)>>j&1)===1));
        ok([...new Set(expected)].join()===z.better.join(),'edit remedies');
        ok(!z.chosen||!z.gaps.length===z.cover,'withdraw one');
        edits++;
      }
    }
    let courts=0;
    for(let r=0;r<=16;r++)for(let g=0;g<=10;g++)for(let c=0;c<=10;c++)for(let e=0;e<=10;e++){
      const z=courtMath9({risk:r,gain:g,cap:c,err:e});
      const candidates=seqVoice(0,c+1).filter(b=>g+b>=r);
      ok(z.yes===!!candidates.length&&z.no===candidates.some(b=>b<=e)&&z.sure===!!(candidates.length&&candidates[0]>0),'court choice');
      courts++;
    }
    const f=sealAll9.slice(-10);
    let yes=0;
    for(let flags=0;flags<1024;flags++){
      const end=f.filter((_,i)=>flags>>i&1);
      const z=sealTest9(new Set([...shared9,...end]));
      if(z.ok)yes++;
      for(const m of shared9)ok(!sealTest9(new Set([...shared9.filter(k=>k!==m),...end])).ok,'shared required');
    }
    ok(yes===259&&yes===newF.paired.authorities.ends,'two alternative routes');
    let walks=0;
    for(let e=0;e<64;e++)for(let m=0;m<64;m++){
      const items=seqVoice(0,6);
      const a=walk9({edges:new Set(items.filter(i=>e>>i&1)),valid:new Set(items.filter(i=>m>>i&1)),root:true,authorized:true,performed:true,effect:true});
      const closed=marks9.some(v=>v&1&&!(v&8)&&edge9.every(([i,j],k)=>!(v>>i&1)||!(e&m&1<<k)||v>>j&1));
      ok(a.original!==closed&&a.original===a.effective,'reachable by preserved links');
      walks++;
    }
    for(const [i,t] of pSets9.entries()){
      const z=pairs9(new Set(t));
      ok(z.count===1&&z.cuts.length===1&&t.includes(z.cuts[0]),'one route '+i);
      for(const j of t)ok(!pairs9(new Set(t.filter(x=>x!==j))).count,'irreducible '+i);
    }
    for(const key of Object.keys(pCost9)){
      const a=new Set(pCost9[key]),b=pairs9(a);
      ok(!pairs9(new Set([...a].filter(k=>!b.cuts.includes(k)))).count,'blockers '+key);
      if(b.cuts.length>1)for(const i of a)ok(pairs9(new Set([...a].filter(k=>k!==i))).count>0,'any one '+key);
      if(b.cuts.length>2)for(const i of a)for(const j of a)ok(pairs9(new Set([...a].filter(k=>k!==i&&k!==j))).count>0,'any two '+key);
    }
    ok(pairs9(new Set(pCost9.all)).count===10&&pCost9.minus.length===45&&!pairs9(new Set(pCost9.minus)).count,'48 paths');
    for(let i=0;i<131072;i++){
      const r=jPlan.some(m=>(m&i)===m);
      ok(r===decideJ(i).title,'role paths '+i);
    }
    ok(chart9.every(r=>r.pf in idx&&r.less.join()===localItems(r,true,true).join()),'current documents');
    for(const h of newF.screen.selections){
      const a={...h,questions:new Set(h.core.map(Number)),removed:new Set(),title:false};
      const result=scCalc9(a);
      ok(result.list.length===82&&result.gained.length===23,'82 core '+h.core.length);
      for(const k of a.questions){
        const less=scCalc9({...a,questions:new Set([...a.questions].filter(n=>n!==k))});
        ok(less.list.length<82,'core deletion '+k);
      }
      for(const k of result.list){
        const g={...a,questions:new Set(oldNs),removed:new Set([k])},p=scCalc9(g);
        const hit=chart9.filter(r=>r.n!==5&&localItems(r,h.world,h.people).includes(k)).map(r=>r.n);
        ok(hit.join()===p.missing.join(),'missing '+k);
      }
    }
    for(const k of Object.keys(D.versions[4]))scan(scSource9(+k,sc9));
    for(const a of [[[],true,23],[[15,16],false,18],[[15,16],true,35],[oldNs,false,83],[oldNs,true,96]]){
      const z=scCalc9({...sc9,questions:new Set(a[0]),title:a[1]});
      ok(z.price===a[2],'combined totals '+a[2]);
    }
    results.current={edits,courts,walks,seal:yes,shared:shared9.length,routes:pSets9.length,chart:chart9.length,losses:4*82};
  }
  D.cards.forEach(x=>scan(inputCard(x)));
  q31.forEach(q=>scan(questionCard(q)));
  for(const k of Object.keys(presets))scan(loopResult(fresh(k)));
  for(const v of links)if(v.startsWith('#proof/')&&!idx[v.slice(7)])badRefs.push(v);
  ok(!badRefs.length,badRefs.join());
  {
    const hits=[0,0,0,0,0];
    ok(hopes10.length===12&&hopes10.every((r,i)=>r.n===i+1),'hope order');
    ok(Object.keys(D.htexts).length===24&&Object.values(D.htexts).every(k=>D.verses[k]),'24 hope passages');
    for(let v=0;v<4096;v++){
      let gaps=cost10(v);
      for(let delay of [0,8,10000]){
        const r=counter10(v,delay);
        ok(r.result.every((x,i)=>x===!gaps[i].length),'hope costs '+v);
        if(delay===8)r.result.forEach((x,i)=>hits[i]+=+x);
        if(v===4095)ok(r.day===delay+1,'wait');
      }
    }
    ok(hits.join()==='256,128,8,2,1'&&hits.join()===newF.hope.counts.join(),'hope counts');
    ok(need10.map(s=>s.length).join()==='4,5,9,11,12','hope lengths');
    ok(!counter10(sets10.meet).encounter&&counter10(sets10.home).encounter&&!counter10(sets10.home).here,'two destinations');
    results.hope={masks:4096,checks:12288,hits,verses:24};
  }
  results.proofs=indexKeys.length;
  results.verses=Object.keys(D.verses).length;
  results.links=[...links];
  return results;
}"""

def run(draft=False):
    report.setup(draft)
    if draft:
        companion=HERE/".lake/desk-pre.html"
        reader=HERE/".lake/book-pre.html"
        save(reader,report.render())
        save(companion,desk.generate(True))
    else:
        companion=HERE/"研究台.html"
        reader=HERE/"开始阅读.html"
        ensure(report.read(reader)==report.render(),"reader out of date")
        ensure(report.read(companion)==desk.generate(False),"desk out of date")
    errors,online,seen=[],[],set()
    tmp=ROOT/"tmp/pdfs/book5/ui"
    tmp.mkdir(parents=True,exist_ok=True)
    def inspect(url):
        if not url.startswith("file:"):online.append(url)
    with chromium() as ctx:
        p=ctx.new_page()
        p.on("pageerror",lambda e:errors.append(str(e)))
        p.on("request",lambda e:inspect(e.url))
        base=companion.as_uri()
        p.goto(base)
        ev=p.evaluate
        def nav(tag):
            p.goto(base+"#"+tag)
            p.wait_for_function("z=>route.join('/')===z",arg=tag if "/" in tag else tag+"/")
        def click(a,b):
            p.locator(f'button[data-op="{a}"][data-val="{b}"]').first.click(timeout=4500)
        def check(q,s):
            value=p.locator(q).first.inner_text()
            ensure(s in value,(q,s,value[:115]))
        def box(k):
            p.locator(k).first.click(timeout=5000)
        def collect():
            seen.update(ev("Array.from(document.links,x=>x.getAttribute('href'))"))
        t=ev(TESTS)
        seen.update(t.pop("links"))
        ids=ev("tabs.map(x=>x[0])")
        n=len(report.trace)
        ensure(n==t['proofs'],n)
        print("Interactive logic",t,flush=True)
        ensure(ev("route[0]")==ids[0]=="hope","default route")
        for width in (1440,1024,390,320):
            p.set_viewport_size(dict(width=width,height=930))
            for k in ids:
                nav(k)
                dim=ev("""()=>[document.documentElement.scrollWidth-innerWidth,document.querySelectorAll('h1').length,
                    document.querySelector('#tabs [aria-current]').getAttribute('href'),
                    [...document.querySelectorAll('.result,.row,.panel,pre,h2,.intro')].filter(x=>x.clientWidth>0&&x.scrollWidth>x.clientWidth+2).map(x=>[x.className,x.textContent.slice(0,35)])]""")
                ensure(dim==[0,1,"#"+k,[]],(width,k,dim))
                collect()
                if width in (1440,390) and k in ("hope","choice","screen","seal","source","paired","edit","court","jordan","local","exam","weight","sight","simeon","loop","proof","title","cost","input","moves","voices","four","compare","separate"):
                    p.screenshot(path=str(tmp/f"{width}-{k}.png"))
            if width==390:
                nav("simeon")
                click("jump","left")
                ensure(ev("Math.abs(document.querySelector('#sxform').getBoundingClientRect().top-65)<20"),"conditions")
                click("jump","right")
                ensure(ev("Math.abs(document.querySelector('#sxout').getBoundingClientRect().top-65)<20"),"answer")
                click("jump","top")
        p.set_viewport_size(dict(width=1320,height=880))
        nav("hope")
        check("#hStory","在别处相见")
        click("hSet","unity");check("#hOutcome","尚不能合上")
        for i in range(5):
            click("hAdd",str(i))
            ensure(ev("document.querySelectorAll('.hsteps .hit').length")==i+1,"hope additions")
        check("#hOutcome","五个结果都有保证")
        click("hSet","all");check("#hopeTally","12 / 12")
        for k in range(1,13):
            selector=f'[data-op="hRule"][value="{k}"]'
            box(selector)
            check("#hopeTally","11 / 12")
            check("#hOutcome","还缺 "+str(k).zfill(2))
            if k==11: check("#hStory","在别处相见")
            if k==12: check("#hStory","可以从未见到")
            box(selector)
        p.locator("#hDelay").select_option("10000");check("#hStory","第 10001 日")
        for i,need in enumerate([4,5,9,11,12]):
            click("hMin",str(i))
            check("#hopeTally",str(need)+" / 12")
            ensure(ev("document.querySelectorAll('.hsteps .hit').length")==i+1,"hope exact")
        for k in ["today","later","meet","home","unity","none","all"]:
            click("hSet",k);collect()
        ensure(ev("document.querySelectorAll('#app blockquote').length")==24,"hope collation")
        ensure("未列入这次抽查" not in ev("document.querySelector('#app').textContent"),"hope verses")
        nav("choice");check("#answer9","两种身份判断都还可能")
        click("q9preset","whole");check("#answer9","只剩肯定答案")
        click("q9preset","loan");check("#answer9","借来的")
        box("#q9loan");check("#answer9","只剩肯定答案")
        click("q9site","well");check("#site9","约 4")
        box('[data-op="q9input"][value="W3"]');check("#answer9","真诚地认错")
        click("q9preset","only");check("#answer9","还缺 13 项")
        click("q9preset","gap");click("q9site","court");collect()
        nav("edit");check("#editOut9","有可能说错")
        click("editAllow","1");check("#editOut9","每种真相")
        click("editMode","dim");check("#editOut9","有可能说错")
        box('[data-op="editAlt"][value="1"]');check("#editOut9","每种真相")
        p.locator("#target9").select_option("1");check("#editOut9","没有发言")
        click("editMode","all");check("#editOut9","每种真相");collect()
        nav("court");check("#courtOut9","能够推出确信")
        click("courtRisk","6");check("#courtOut9","只容许真")
        click("courtPreset","9");check("#courtOut9","解释不通")
        p.locator("#trial9risk").focus()
        p.keyboard.press("Home");check("#courtOut9","连确信也不能保证");collect()
        nav("seal");check("#sealOut9","仍然可真可假")
        click("sealMode9","act");check("#sealOut9","凭授职")
        click("sealMode9","trust");check("#sealOut9","凭消息")
        click("sealMode9","short");check("#sealOut9","仍然可真可假")
        click("sealEnd9","0");click("sealEnd9","1");check("#sealOut9","两条路各自")
        box('[data-op="sealInput9"][value="E08"]');check("#sealOut9","共同部分差 E08")
        click("sealVenue9","well");collect()
        nav("source");check("#sourceOut9","找不到合格原件")
        click("sourcePreset9","path");check("#sourceOut9","效力待查")
        click("sourcePreset9","lost");check("#sourceOut9","找不到合格原件")
        box('[data-op="same9"][value="2"]');check("#sourceOut9","效力待查")
        box('[data-op="flag9"][value="effect"]');check("#sourceOut9","另有生效理由");collect()
        nav("paired");check("#pOut9","任撤两项")
        click("pPreset9","both");check("#pOut9","任撤一项")
        click("pPreset9","saying");check("#pOut9","撤一项就可能")
        click("pPreset9","all");ensure(ev("pairs9(pState9).count===10"),"ten routes")
        click("pDrop9","");check("#pOut9","没有完整推导")
        ensure(ev("pState9.size===45"),"45 observations")
        box('[data-op="pInput9"][value="48"]');check("#pOut9","撤一项就可能");collect()
        nav("screen");check("#scOut9","给齐时共计 18 项")
        click("drop9","51");ensure(ev("scCalc9(sc9).missing.join()==='15'"),"drop occurrence")
        click("restore9","")
        box('[data-op="scScope"][value="title"]');check("#scOut9","给齐时共计 35 项")
        click("scPreset","just");check("#scOut9","给齐时共计 23 项")
        click("scPreset","joint");check("#scOut9","给齐时共计 96 项")
        click("scPreset","all");check("#scOut9","给齐时共计 83 项")
        click("drop9","46");ensure(ev("scCalc9(sc9).missing.length===11"),"eleven")
        click("scPreset","core")
        ensure(ev("sc9.questions.size===16&&scCalc9(sc9).list.length===82"),"16/82")
        box('[data-op="scScope"][value="people"]')
        ensure(ev("scCalc9(sc9).list.length===81"),"81 without 98")
        click("scPreset","core")
        ensure(ev("sc9.questions.size===17&&scCalc9(sc9).list.length===82"),"17/82")
        nav("screen/01")
        box('[data-op="scScope"][value="world"]')
        ensure(ev("scCalc9(sc9).list.length===4"),"reclaim 22");collect()
        nav("jordan");check("#jout","两种行动已能")
        click("jEdge","use");check("#jout","条件成立时可推出")
        click("jEdge","loan");check("#jout","不能再把这笔")
        click("jMode","river");check("#jout","用圣灵施洗")
        click("jMode","short");check("#jout","用了 7 项")
        box('[data-op="ji"][value="11"]');check("#jout","火洗和称号都还不能")
        click("jFill","1024");check("#jout","条件成立时可推出")
        box("#jback");check("#jout","不能再把这笔")
        for k in range(7):
            click("jPath",str(k));check("#jout","条件成立时可推出")
            ensure(ev("J===jPlan["+str(k)+"]"),"wrong preset")
        click("jMode","rest");collect()
        nav("local");check("#lout","合用最少项数")
        ensure(ev("localCalc(entryUI).list.length===19&&localCalc(entryUI).bonus.join()==='5'"),"15+16")
        click("lFlip","51");check("#lout","有 1 题失去保证")
        ensure(ev("localCalc(entryUI).missing.join()==='15'"),"missing event")
        click("lRestore","");click("lMode","core")
        ensure(ev("entryUI.questions.size===16&&localCalc(entryUI).list.length===83"),"core wanted")
        box('[data-op="lscope"][value="people"]')
        ensure(ev("localCalc(entryUI).list.length===82"),"one fewer")
        click("lMode","core")
        ensure(ev("entryUI.questions.size===17&&localCalc(entryUI).list.length===83"),"core wanted +1")
        click("lMode","all");click("lFlip","36")
        ensure(ev("localCalc(entryUI).missing.length===11"),"lost 11")
        click("lRestore","");box('[data-op="lscope"][value="people"]')
        click("lMode","none");box('[data-op="lq"][value="1"]')
        box('[data-op="lscope"][value="world"]')
        ensure(ev("localCalc(entryUI).list.length===4"),"four without world")
        click("lMode","all");collect()
        nav("exam");check("#eOut","可以推出")
        click("eMode","same");check("#eOut","仍都可以")
        click("eMode","full");check("#eOut","仍都可以")
        p.locator('[data-op="eGroup"][data-i="4"]').select_option("5")
        check("#eOut","可以推出")
        p.locator("#eMax").select_option("2");check("#eOut","仍都可以")
        click("eMode","peter");check("#eOut","仍都可以")
        check("#eOut","46 / 64");collect()
        nav("sight");check("#sOut","仍不够")
        click("sPick","x");check("#sOut","足以推出")
        click("sChange","4");check("#sOut","256")
        box('[data-op="sMsg"][value="1"]');check("#sOut","足以推出");collect()
        nav("weight");check("#wOut","变成 1 比 3")
        click("wPreset","second");check("#wOut","变成 7 比 1")
        click("wPreset","eight");check("#wOut","变成 4 比 2")
        p.locator("#prior").select_option("1-3");check("#wOut","变成 4 比 6")
        click("wPreset","zero");check("#wOut","排除否定")
        p.locator('input[data-op="wInput"]').first.fill("1");check("#wOut","不会三列全过");collect()
        nav("compare/46");check("#cmpCard","有限的需要")
        p.locator("#cmp-what").select_option("changes");check("#cmpRows","6 项")
        click("cmpReset","")
        p.locator("#cmp-mark").select_option("extra");check("#cmpRows","11 项")
        click("cmpReset","");click("cmpEdition","3")
        nav("compare/78");check("#cmpCard","应另加这一项")
        p.locator("#cmp-what").select_option("changes");check("#cmpRows","11 项")
        click("cmpReset","")
        nav("voices");check("#voOut","仍有两种可能")
        click("vo","3:1");check("#voOut","可以推出")
        click("vo","3:2");check("#voOut","回头借用")
        click("vo","31:1");check("#voOut","可以推出")
        click("vPreset","loop");check("#voOut","结论不再必然")
        click("vPreset","read");check("#voOut","书中这样归给他")
        click("vPreset","say");check("#voOut","确实这样说过")
        click("vPreset","none");check("#voOut","仍有两种可能")
        click("vPreset","baby");check("#voOut","可以推出")
        click("vPreset","gap");click("locateV","3");collect()
        ensure(ev("document.activeElement.dataset.val.startsWith('3:')"),"go to missing item")
        ensure("未列入这次抽查" not in ev("document.querySelector('#app').textContent"),"voice verses")
        nav("compare/86");check("#cmpCard","等价")
        p.locator("#cmp-mark").select_option("extra");check("#cmpRows","12 项")
        click("cmpEdition","0");check("#cmpRows","17 项")
        click("cmpEdition","1");check("#cmpRows","24 项")
        click("cmpEdition","2");check("#cmpRows","23 项")
        click("cmpReset","");check("#cmpRows","118 项")
        p.locator("#cmpQuery").fill("受生者");check("#cmpRows","道是受生者")
        nav("compare/20");check("#cmpCard","恢复");collect()
        nav("separate");check("#sepOut","4,194,304")
        click("sepMode","no");check("#sepOut","否定 22 题")
        click("sep","1:0");check("#sepOut","2 种原题填法")
        click("sepMode","empty");collect()
        nav("four");check("#fourOut","反例")
        click("nmode","four");check("#fourOut","能推出第 14 题")
        box('[data-op="needSet"]');check("#fourOut","反例")
        click("nmode","all");check("#fourOut","能推出第 14 题");collect()
        nav("moves");check("#moveOut","不同的用法")
        click("mMode","all");check("#moveOut","能走到终点")
        click("mMode","early");box('[data-op="mEdge"][value="6"]');check("#moveOut","反例")
        click("oil","0:1");click("oil","1:-1");check("#oout","仍有分歧")
        click("oil","1:1");check("#oout","一致认可");collect()
        ensure("未列入这次抽查" not in ev("document.querySelector('#app').textContent"),"royal verses")
        nav("simeon")
        click("sxMode","remove");check("#sxout","可无人")
        click("sx","10:1");check("#sxout","耶稣是唯一")
        box('[data-op="sxMeet"]');check("#sxout","完全一致")
        click("sxMode","none");check("#sxout","1,536")
        click("sxMode","fail");check("#sxout","不能同时成立");collect()
        click("sxMode","all")
        nav("loop");check("#loopResult","等价前提")
        click("preset","remove");check("#loopResult","两种答案")
        click("preset","ring");check("#loopResult","两种答案")
        click("preset","collide");check("#loopResult","矛盾")
        click("clear","")
        p.locator("#loopTarget").select_option("bare")
        p.locator("#custom").fill("n2 -> bare\nbare -> n2")
        check("#loopResult","两种答案")
        p.locator("#custom").fill("-> n2\nn2 -> bare")
        check("#loopResult","可以推出");collect()
        p.locator("#custom").fill("??? -> bare")
        check("#loopResult","请先改正")
        nav("title")
        click("txMode","gap");check("#tout","还没有授称")
        box('[data-op="tx"][value="23"]');check("#tout","可以推出")
        click("txMode","full");check("#tout","三职齐备")
        box('[data-op="sol"][value="0"]');check("#solResult","还不能")
        box('[data-op="sol"][value="1"]');check("#solResult","都有正面理由")
        nav("roles")
        click("roleMode","six");check("#roleResult","缺 06")
        click("roleMode","all");check("#roleResult","三项都可")
        click("tieMode","none");check("#roleResult","没有接通")
        click("tieMode","tree");check("#roleResult","两组都已接通")
        nav("spectrum")
        click("specMode","zero");check("#specResult","1,627,389,952")
        click("specMode","bad");check("#specResult","没有一致")
        click("specMode","old");check("#specResult","192");collect()
        nav("cost/06");click("costMode","one");check("#costResult","11 项")
        click("costMode","all");check("#costResult","107 项")
        click("costMode","old");check("#costResult","88 项");collect()
        nav("input/86");check("#app","两重关系")
        p.locator("#filterVersion").select_option("4")
        p.locator("#filterMark").select_option("selected")
        check("#cards","88 项")
        p.locator("#filterMark").select_option("extra")
        check("#cards","22 项")
        p.locator("#filterText").fill("受托者")
        check("#cards","受托者")
        nav("sense")
        click("scheme","mixed");check("#senseResult","尚不能")
        click("scheme","base");check("#senseResult","882")
        nav("bible/必看见主所立的基督")
        check("#app","他得了圣灵的启示")
        p.locator("#needle").fill("LUK 2:28")
        check("#quoteRows","西面就用手")
        nav("proof/Simeon.exact");check("#app","Simeon.assurance")
        p.locator("#proofQuery").fill("CloseRead.issue86")
        check("#proofList","找到 1 项");collect()
        box('#proofList .list a')
        p.wait_for_function("chosenProof==='CloseRead.issue86'")
        check("#app","sourceSpirit")
        p.goto(reader.as_uri())
        ensure(ev("document.querySelectorAll('article').length")==len(report.pages),"reader pages")
        for width in [1440,390,320]:
            p.set_viewport_size(dict(width=width,height=860))
            gaps=ev("""()=>[document.documentElement.scrollWidth-innerWidth,
            [...document.querySelectorAll('article')].filter(a=>a.scrollWidth>a.clientWidth+2).map(x=>x.dataset.key)]""")
            ensure(gaps==[0,[]],("reader",width,gaps))
        ensure(ev("Array.from(document.links).every(a=>!a.getAttribute('href').startsWith('#')||document.getElementById(a.hash.slice(1)))"),"reader destination")
        p.set_viewport_size(dict(width=1360,height=900))
        for chapter in ("return10","alias10","name10","alias9","savings","atlas82","erasure"):
            destination="p"+str(report.pages[chapter]["page"])
            p.locator(f'#p3 a[href="#{destination}"]').click(timeout=4500)
            ensure(p.url.endswith("#"+destination),"contents page "+chapter)
        reader_links=ev("Array.from(document.links,x=>x.getAttribute('href'))")
        for href in reader_links:
            if href.startswith("研究台.html#"):seen.add(href[len('研究台.html'):])
        if not draft:
            for chapter in ("needed10","name10","erasure","alias9","s20","loop9"):
                destination="p"+str(report.pages[chapter]["page"])
                box(f'#{destination} a[href^="研究台.html#proof/"]')
                p.wait_for_function("route[0]==='proof'")
                ensure(ev("chosenProof")==report.pages[chapter]['refs'][0],"round trip "+chapter)
                box(f'#app a[href="开始阅读.html#{destination}"]')
                ensure(p.url.endswith("html#"+destination),p.url)
        ensure(not errors and not online,(errors[:10],online[:10]))
    for url in seen:
        if url.startswith('https://'):continue
        path,_,anchor=url.partition('#')
        if path=='开始阅读.html' and anchor:
            ensure(anchor.startswith('p') and 1<=int(anchor[1:])<=len(report.pages),url)
        elif path:
            if not draft: ensure((HERE/unquote(path)).is_file(),url)
        else:
            tab,_,extra=anchor.partition('/')
            ensure(tab in ids,url)
            if tab=="proof" and extra:ensure("Basis."+extra in report.trace,url)
            if tab in ("local","screen") and extra:ensure(int(extra) in {5}|set(report.cfg["was"]),url)
            if tab=="cost" and extra:ensure(1<=int(extra)<=31,url)
            if tab in ("input","compare") and extra:ensure(1<=int(extra)<=118,url)
    outcome=dict(status="PASS",offline=True,errors=errors,network=online,reader=h(reader),desk=h(companion),
        widths=[1440,1024,390,320],tabs=ids,checked_links=len(seen),reader_links=len(reader_links),
        checks=t,pages=len(report.pages))
    if not draft:
        outcome['pdf']=h(PDF)
        outcome['verification']=h(VER/"result.json")
        save(VER/"报告检查.json",json.dumps(outcome,ensure_ascii=False,indent=2)+"\n")
    print("PASS",len(seen),"link targets",len(ids),"tab checks",len(report.pages),"pages",flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--draft',action='store_true')
    run(ap.parse_args().draft)
