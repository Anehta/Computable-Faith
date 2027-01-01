;(() => {
'use strict'
const $=id=>document.getElementById(id)
const C=CredoCore,D=JSON.parse($('booklet').textContent)
const VOL_NAMES=D.books,M=D.guides,V=D.versions,E=M.en.text
const guideIds=Object.keys(M),versionIds=Object.keys(V)
const guideCount=new Set(guideIds.map(k=>k.split('-')[0])).size
const bibleCount=new Set(versionIds.map(k=>V[k].language)).size
const S={lang:'en',picture:1,id:'',view:'first',other:'',reveal:false,king:false,exception:false,testimony:false,
         selector:'',limit:80,manualBible:false}
let L=E,O=null
/* CREDO_WIDGETS */
const tag=(_,id)=>code(id)
/* CREDO_PICTURES */
const currentVersion=()=>V[S.id]
const bibleTag=m=>m.writing==='Hans'?'zh-Hans':m.writing==='Hant'?'zh-Hant':m.language+'-'+m.writing
const label=m=>`<bdi lang="${attr(bibleTag(m))}" dir="auto">${esc(m.name[0])}</bdi>`
const startOf=m=>Math.max(1,m.readings.findIndex(Boolean)+1)
const badge=(n)=>`<span dir="ltr" class="brief-count">${n}</span>`
const lessonKey=n=>n===1?'loveTitle':'book'+n
const pair=(first,second)=>second && first!==second ? first+'+'+second : first
const comparisonTitle=()=>M[S.lang].compare?esc(M[S.lang].compare):'＋ '+text('languageOfGuide')
const iconButton=(a,k,i)=>button(a,icon(i),'icon-button',actionTitle(k))
function address(key,title='') {
  const r=C.readRef(key)
  const names=new Map()
  for (const lang of [S.lang,S.other]) {
    const t=M[lang]?.bookNames[r.code]
    if (t && !names.has(t)) names.set(t,lang)
  }
  if (title && title!==r.code && !names.has(title)) names.set(title,bibleTag(currentVersion()))
  if (!names.size) names.set(r.code,'en')
  const labels=[...names].map(([name,lang])=>`<bdi lang="${attr(lang)}" dir="auto">${esc(name)}</bdi>`)
  return `<span class="study-address">${labels.join(' · ')} <bdi dir="ltr">${esc(r.part)}</bdi></span>`
}
function intro() {
  const v=currentVersion(),i=S.picture-1
  const row=v.readings[i]
  if (!row) return `<div class="unavailable">
    <p>${icon('book')} ${text('loveRead')}</p>
    <div class="refs">${D.defaults[i].map(k=>address(k)).join(' · ')}</div>
    ${button('chooseBible',text('selectVersion')+icon('down'),'button outline')}
  </div>`
  const [key,title,values]=row
  const r=C.readRef(key),language=bibleTag(v)
  const link=v.edition ? C.externalURL(v.edition,key,D.order) : ''
  const header=address(key,title)
  const caption=S.id==='source'?text('sourceText')+' · 简体中文':
      `<bdi dir="auto" lang="${attr(language)}">${esc(v.title)}</bdi>${bibleCredit(S.id,v)}`
  return `<figure class="opening-reading" data-version="${attr(S.id)}" data-ref="${attr(key)}">
    <div class="verse-title">${icon('book')} ${link?external(link,header):header}</div>
    <blockquote class="verses" dir="${v.rtl?'rtl':'ltr'}" lang="${attr(language)}">
    ${values.map((line,j)=>`<p><sup dir="ltr">${Number(r.first)+j}</sup> ${esc(line)}</p>`).join('')}
    </blockquote><figcaption>${caption}</figcaption></figure>`
}
function discussionCard(n) {
  const study=pictureLessons[n]
  const start=n===1?['loveCall','loveStory','loveChoice']:study.lead
  const question=n===1?['loveAsk','lovePoint']:study.prompts
  const art=n===1?`<div class="scenes">${sharingScene(true)}${sharingScene(false)}</div>`:
    `<div id="picture-activity">${illustrate(n)}</div>`
  const prompt=n===1?['loveQuestion','group4']:['group1','group2']
  const opening=currentVersion().readings[n-1]
  if (opening?.[0]==='PRO 3:5') prompt.push('group3','limit','faith')
  if (n===1 && opening && !D.defaults[0].includes(opening[0])) prompt.unshift('group1','group2')
  const anchor=opening && !D.defaults[n-1].includes(opening[0]) ?
    `<div class="brief-anchor">${icon('book')} ${D.defaults[n-1].map(k=>address(k)).join(' · ')} ${text('loveRead')}</div>`:''
  return `<div class="study-card">
    ${anchor}
    ${reading(start)}
    ${art}
    ${reading(question)}
    <div class="brief-reflection">${icon('cross')}${reading(prompt)}</div>
  </div>`
}
function render(top=true) {
  const lang=M[S.lang],v=currentVersion(),n=S.picture
  L=lang.text
  O=S.other ? M[S.other].text : null
  const root=document.documentElement
  root.lang=S.lang
  root.dir=lang.rtl?'rtl':'ltr'
  root.dataset.script=lang.script
  const proof=D.proof && (S.lang===D.proof.id||S.other===D.proof.id)
  document.title='Credo · '+(proof?'✎ Draft · ':'')+raw('readTogether')+' · '+n+' · '+v.name[0]
  $('skip').innerHTML=text('skip')
  const picker=(a,k,i,value,count)=>button(a,
    `<span class="picker-key">${icon(i)} ${text(k)} ${badge(count)}</span>
     <span class="picker-value">${value} ${icon('down')}</span>`,'brief-picker')
  $('header').innerHTML=`<div class="wrap mast">
     <a class="wordmark" href="#${routeTag()}/${pictureRoute(1)}">${icon('brand')}Credo</a>
     <div class="brief-name">${text('readTogether')}${D.noncommercial?'<small dir="ltr"><span lang="en">Noncommercial<span class="long-nc"> use only</span></span> <span class="long-nc">·</span> <span lang="zh-Hans">仅供非商业使用</span></small>':''}</div>
     <div class="brief-tools">${iconButton('print','print','print')}${iconButton('download','download','download')}</div>
    </div>
    <div class="wrap brief-choices">
    ${picker('chooseGuide','languageOfGuide','world',native(S.lang),guideCount)}
    ${picker('chooseBible','languageOfBible','book',label(v),bibleCount)}
    </div>
    <div class="wrap brief-compare">
      ${button('chooseOther',icon('compare')+comparisonTitle()+(O?' · '+native(S.other):''),'link-button')}
      ${O?iconButton('clearOther','close','close'):''}
    </div>`
  const guides=[lang,M[S.other]].filter(Boolean)
  const warning=guides.some(m=>['machine','assisted'].includes(m.method))
  const gaps=guides.some(m=>Object.keys(m.text).length<Object.keys(E).length)
  const local=proof?`<aside class="group-proof">
      <strong dir="ltr">✎ <span lang="en">Local draft</span> · <span lang="zh-Hans">本地试读稿</span> · ${code(D.proof.id)} · ${numeral(D.proof.count+' / '+D.proof.total)}</strong>
      ${reading(gaps?['review','readEn']:['review'])}
    </aside>`:''
  const note=local+(warning?`<div class="quality">${icon('info')}<div>${reading(gaps&&!proof?['draft','readEn']:['draft'])}</div></div>`:'')
  $('main').innerHTML=`<div class="wrap">
    ${pictureTabs()}
    <article class="brief-study">
      <div class="brief-left">
        <div class="eyebrow">${numeral(n)} · ${text(VOL_NAMES[n-1])}</div>
        <h1>${text(lessonKey(n))}</h1>
        ${secondary([lessonKey(n)])}
        ${intro()}
      </div>
      <div class="brief-right">${note}${discussionCard(n)}</div>
    </article>
    ${pictureFooter()}
   </div>`
  document.querySelectorAll('.picture-tabs a').forEach(a=>{
    if (!v.readings[Number(a.dataset.picture)-1]) {
      a.classList.add('no-reading')
      a.setAttribute('aria-label',a.getAttribute('aria-label')+' · '+raw('noVerse'))
    }
  })
  const nc=D.noncommercial?`<div class="brief-license" dir="ltr">
    <span lang="zh-Hans">非商业版 · 仅供非商业使用</span> · <span lang="en">Noncommercial edition · Noncommercial use only</span>
    ${external('https://creativecommons.org/licenses/by-nc-nd/4.0/','CC BY-NC-ND 4.0')}
   </div>`:''
  $('footer').innerHTML=`<div class="wrap">
      ${nc}
      <div class="spread"><span>${text('sourceBible')}</span>
        <div class="row">${button('download',icon('download')+text('download'),'underlined')} ${button('print',icon('print')+text('print'),'underlined')}</div></div>
      ${details(text('credits'),
        `<div dir="ltr" lang="en" class="brief-credits"><p>Credo · ${guideIds.length} study guides · ${versionIds.length} Scripture selections. Each passage is shown with its own source and licence. The guide may contain machine translation. Check the verse numbers with your Bible.</p>
        ${external('https://ebible.org/Scriptures/','eBible.org')}
        ${details('OpenBible.info · MIT',`<pre>${esc(D.credit)}</pre>`)}
        ${details('Noto · SIL Open Font License 1.1',`<pre>${esc(D.fonts)}</pre>`)}</div>`)}
    </div>`
  if (top) {window.scrollTo(0,0);$('main').focus({preventScroll:true})}
  $('main').dataset.ready=routeTag()+'/'+pictureRoute(S.picture)
}
function setLocation(lang,id,n,other=S.other) {
  location.hash=pair(lang,other)+'/'+pictureRoute(n,id)
}
function navigate(first=false) {
  if (location.hash==='#main') {
    history.replaceState(null,'','#'+routeTag()+'/'+pictureRoute(S.picture))
    $('main').focus()
    return
  }
  $('dialog').close()
  const route=location.hash.slice(1)||(first&&D.first?D.first:'')
  const [languages,kind,item,part]=route.split('/')
  const [tag,second]=languages.split('+')
  const lang=Object.hasOwn(M,tag)?tag:'en'
  S.other=Object.hasOwn(M,second) && second!==lang ? second : ''
  S.guidePair=pair(lang,S.other)
  const direct=kind==='first'&&Object.hasOwn(V,item)
  const id=direct?item:(M[lang].pick||M.en.pick||V.engwebp&&'engwebp'||versionIds[0])
  const pic=direct?part:item
  S.picture=/^[1-5]$/.test(pic)?Number(pic):direct&&part?1:
    (!direct&&first?startOf(V[id]):1)
  S.lang=lang
  S.id=id
  if (first) S.manualBible=!!direct
  const normalized='#'+routeTag()+'/'+readerRoute()
  if (location.hash!==normalized) {try {history.replaceState(null,'',normalized)} catch {}}
  render()
}
function showChoices(kind) {
  S.selector=kind
  const title=kind==='other'?comparisonTitle():text(kind==='guide'?'languageOfGuide':'selectVersion')
  const d=$('dialog')
  d.className='language'
  d.innerHTML=`<div class="dialog-head"><h2 id="dialog-title">${title} ${badge(kind==='bible'?versionIds.length:guideIds.length-(kind==='other'?1:0))}</h2>${iconButton('close','close','close')}</div>
     <div class="dialog-body">
       ${search('findLang','','find')}
       <div class="options" id="choices"></div>
     </div>`
  choices(true)
  d.showModal()
  $('find').focus()
}
function choices(reset=false) {
  const bible=S.selector==='bible',query=$('find').value.trim()
  const names=bible?V:M, selected=bible?S.id:S.selector==='other'?S.other:S.lang
  const official=bible?M[S.lang].pick:null, hits=[]
  if (reset) {S.limit=80;$('choices').scrollTop=0}
  for (const [id,m] of Object.entries(names)) {
    if (S.selector==='other' && id===S.lang) continue
    const tags=bible?[m.language,...m.name,m.title,m.writing,id]:[id,m.native,m.en,m.zh,...m.aliases]
    if (query&&!match(tags.join(' '),query)) continue
    const rank=query&&tags.some(t=>C.fold(t)===C.fold(query))?0:
      id===selected?1:id===official?2:bible&&m.readings[S.picture-1]?3:4
    hits.push([id,rank,bible?m.name[0]:m.native])
  }
  hits.sort((a,b)=>a[1]-b[1]||a[2].localeCompare(b[2]))
  $('choices').innerHTML=`<div class="option-grid">${hits.slice(0,S.limit).map(([id])=>{
    const m=names[id]
    const title=bible?label(m):native(id)
    const hint=bible?`<bdi dir="auto">${esc(m.title)}</bdi> · ${esc(id)}`:esc(m.en)+' · '+esc(id)
    const chapters=bible?`<small class="in-book" dir="ltr">${icon('book')} ${m.readings.map((v,i)=>v?i+1:'–').join(' · ')}</small>`:''
    return button('select',title+`<small dir="auto">${hint}</small>`+chapters,'option'+(selected===id?' selected':''),`data-id="${attr(id)}"`)
  }).join('')||text('empty')}</div>${hits.length>S.limit?button('more',text('more')+' · '+hits.length,'button outline'):''}`
}
function choose(id) {
  const bible=S.selector==='bible'
  if (!Object.hasOwn(bible?V:M,id)) return
  if (S.selector==='other') {
    $('dialog').close()
    setLocation(S.lang,S.id,S.picture,id)
    return
  }
  const lang=bible?S.lang:id
  const target=bible?id:(!S.manualBible&&M[lang].pick?M[lang].pick:S.id)
  if (bible) S.manualBible=true
  const pic=V[target].readings[S.picture-1]?S.picture:startOf(V[target])
  $('dialog').close()
  setLocation(lang,target,pic,lang===S.other?S.lang:S.other)
}
function download() {
  // Keep the selected guides, English fallback and a single Bible edition.
  const guides={}
  for (const id of new Set(['en',S.lang,S.other].filter(Boolean))) guides[id]={...M[id],zh:'',pick:S.id}
  const noncommercial=!!currentVersion().licenseCode?.includes('-NC')
  const data={...D,first:routeTag()+'/'+readerRoute(),guides,versions:{[S.id]:currentVersion()},noncommercial}
  if (data.proof && !Object.hasOwn(guides,data.proof.id)) delete data.proof
  const copy=document.documentElement.cloneNode(true)
  keepFonts(copy.querySelector('style'),data)
  for (const id of ['main','header','footer','dialog']) {
    const el=copy.querySelector('#'+id)
    el.replaceChildren()
    el.removeAttribute('open')
    el.removeAttribute('data-ready')
  }
  copy.querySelector('#booklet').textContent=JSON.stringify(data).replaceAll('<','\\u003c').replaceAll('>','\\u003e')
  const a=document.createElement('a')
  a.download='Credo-'+routeTag()+'-'+S.id+(data.proof?'-draft':'')+(noncommercial?'-NC':'')+'.html'
  const url=URL.createObjectURL(new Blob(['<!doctype html>\n',copy.outerHTML],{type:'text/html;charset=utf-8'}))
  a.href=url
  a.click()
  setTimeout(()=>URL.revokeObjectURL(url),6000)
}
document.addEventListener('click',e=>{
  const b=e.target.closest('button[data-act]')
  if (!b) return
  switch (b.dataset.act) {
    case 'chooseBible':showChoices('bible');break
    case 'chooseGuide':showChoices('guide');break
    case 'chooseOther':showChoices('other');break
    case 'clearOther':setLocation(S.lang,S.id,S.picture,'');break
    case 'close':$('dialog').close();break
    case 'select':choose(b.dataset.id);break
    case 'more':S.limit+=120;choices();break
    case 'download':download();break
    case 'print':window.print();break
    case 'bookToggle':
      if (!['reveal','king','exception'].includes(b.dataset.key)) break
      S[b.dataset.key]=!S[b.dataset.key]
      updatePicture()
      $(b.id)?.focus({preventScroll:true})
      break
  }
})
document.addEventListener('change',e=>{
  if (e.target.id==='testimony') {
    S.testimony=e.target.checked
    updatePicture()
    $('testimony').focus({preventScroll:true})
  }
})
document.addEventListener('input',e=>{if (e.target.id==='find') choices(true)})
$('dialog').addEventListener('click',e=>{if (e.target===$('dialog')) $('dialog').close()})
window.addEventListener('hashchange',()=>navigate())
navigate(true)
})()
