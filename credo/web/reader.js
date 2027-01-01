;(() => {
'use strict'
const $ = id => document.getElementById(id)
const get = id => JSON.parse($(id).textContent)
const C = CredoCore, D = get('edition'), B = get('bibles'), M = get('catalog')
const E = get('english'), Z = get('chinese'), KEYS = Object.keys(E)
const cache = new Map([['en',E],['zh-Hans',Z]])
const VOLUMES = ['one','two','three','four','five']
const VOL_NAMES = ['bookOne','bookTwo','bookThree','bookFour','bookFive']
const PP = new Map(D.p.map(p => [p.id,p]))
const QQ = new Map(D.q.map(q => [q.id,q]))
const CC = new Map(D.cases.map(q => [q.id,q]))
const extras = D.p.slice(D.old).map(p=>p.id)
const art = $('window').innerHTML
const currentPath = () => decodeURIComponentSafe(location.hash.slice(1)).split('/')
function decodeURIComponentSafe(text) { try { return decodeURIComponent(text) } catch { return '' } }
// A file opened from a new download can share browser storage with the full reader.
const prefix='credo.v1.'+(D.standalone&&D.first?[D.first,D.firstOther,D.firstBible,D.firstText,D.firstRoute].join('.')+'.':'')
const store = (k,v) => {try {localStorage.setItem(prefix+k,v)} catch {}}
const pref = k => {try {return localStorage.getItem(prefix+k) || ''} catch {return ''}}
const prefOr=(k,firstValue)=>{try {return localStorage.getItem(prefix+k)??firstValue??''} catch {return firstValue||''}}
const initialBible=prefOr('bible',D.firstBible)
const langs = Object.keys(M)
const trialModes = ['trial','title']
const namedRoutes = {home:'read',study:'guide',c:'caseTitle',p:'premises',q:'claims',trial:'try',
    title:'identity',books:'volumes',page:'readBook',first:'readTogether',bible:'myBible',sources:'sources',review:'helpTranslate'}
// A link, an exported reading copy or a saved choice can override English.
const initial = C.localeFor([pref('lang')].filter(Boolean), M, 'en')
const BINDEX = [...new Set([...Object.keys(B.titles),...Object.keys(B.directory),...Object.keys(B.web)])]
const offBibles=Object.entries(B.offline).filter(([id])=>$('verses-'+id))
const passageCache=new Map()
const bibleCodes=meta=>[meta?.iso,meta?.web,meta?.link,meta?.titles].filter(Boolean)
const offlineList=(key=BI())=>offBibles.filter(([,o])=>o.language===(key==='zho_tw'?'cmn':key))
const LOCAL = !D.standalone
const S = {
  lang: initial, other:'', view:'home', id:'', inputs:new Set(extras), title:new Set(D.routes.signs),
  love:true, same:false, cup:true, king:false, exception:false, testimony:false, updated:0, picture:1,
  answers:new Map(), query:{c:'',p:'',q:'',bible:''}, filter:{c:'all',p:'all',q:'all',bible:'all'},
  status:'all', translated:{c:false,p:false,q:false}, bible:BINDEX.includes(initialBible) ? initialBible : '', file:new Map(),
  selectedText:'',
  size:parseInt(pref('size'),10) || 100, reading:false, message:0, modal:'', verse:'JHN 13:34'
}
let L=E, O=null
/* CREDO_WIDGETS */
const nextLink = (route,key,style='button solid') => to(route,text(key)+icon('arrow'),style)
const tag = (view,id) => to(view+'/'+id,code(id),'tag')
const tags = (view,ids) => `<span class="tags">${ids.map(id=>tag(view,id)).join('')}</span>`
const title = (key, eyebrow, sub) => `<div class="section-head"><div class="eyebrow">${eyebrow||''}</div><h1>${text(key)}</h1>${secondary([key])}${sub||''}</div>`
const local = (k,label,fragment='')=>LOCAL ? external(D.links[k]+fragment,label,'out original-link') : ''
const localBox = (content)=>LOCAL ? `<div class="row sources">${content}</div>` : ''
const groupTitle = view => namedRoutes[view]
const notice = (msg,kind='')=>`<div class="note ${kind}">${icon('info')}<div>${msg}</div></div>`
const hr = `<div class="flourish" aria-hidden="true">${icon('star')}</div>`
function toast(message) {
  const box=$('toast')
  box.textContent=message
  box.hidden=false
  clearTimeout(S.message)
  S.message=setTimeout(()=>{box.hidden=true},3000)
}
async function unpack(element) {
  const data=$(element)
  const packed=await readPack(data)
  const bytes=Uint8Array.from(atob(packed),c=>c.charCodeAt(0))
  if (!window.DecompressionStream) throw Error('Please use a recent browser or open LANGUAGES.md.')
  return await new Response(new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'))).json()
}
async function loadLocale(id) {
  if (cache.has(id)) return cache.get(id)
  const list=await unpack('pack-'+id)
  if (!Array.isArray(list) || list.length!==KEYS.length) throw Error('Invalid language data')
  const dict=Object.fromEntries(KEYS.flatMap((k,i)=>list[i] ? [[k,list[i]]] : []))
  if (cache.size>=6) for (const key of cache.keys()) {
    if (!['en','zh-Hans',S.lang,S.other].includes(key)) {cache.delete(key);break}
  }
  cache.set(id,dict)
  return dict
}
function languageNotice(full=false) {
  const meta=M[S.lang]
  const hasGaps = meta.stats.count < meta.stats.total
  if (!['machine','assisted'].includes(meta.method) && !hasGaps) return full ? reading('languageNotice') : ''
  return `<div class="quality">${icon('info')}<div>${text('draft')} ${hasGaps?text('readEn'):''} ${full?text('review')+' '+text('compareAdvice'):button('compare',text('compare'),'link-button')}</div></div>`
}
function header() {
  $('skip').innerHTML=text('skip')
  const nav = [['home','read'],['c','caseTitle'],['p','premises'],['q','claims'],['trial','experiment'],['books','volumes'],['sources','sources']]
  const active = S.view==='title'?'trial':S.view==='page'?'books':S.view==='review'?'sources':['study','first'].includes(S.view)?'home':S.view
  const navlinks = nav.map(([v,k])=>`<a data-route="${v}" ${active===v?'aria-current="page"':''} href="#${S.lang}/${v}">${text(k)}</a>`).join('')
  $('header').innerHTML=`<div class="mast wrap">
    ${to('home',icon('brand')+'<span>Credo</span>'+(S.lang.startsWith('zh-')?'<em>'+text('studyName')+'</em>':''),'wordmark')}
    <div class="tools">
      ${button('bibleSelect',icon('book')+'<span>'+text('myBible')+'</span>','plain bible-button',actionTitle('myBible'))}
      ${button('compare',icon('compare')+(O?'<span>'+native(S.other)+'</span>':''),'plain compare-button'+(O?' active':''),actionTitle('compare'))}
      ${button('display','<span dir="ltr">A<span>a</span></span>','plain display-button',actionTitle('display'))}
      ${button('language',icon('world')+native(S.lang)+icon('down'),'language-select',actionTitle('choose'))}
      ${button('menu',icon('menu'),'plain menu-button',actionTitle('menu'))}
    </div>
  </div>
  <div class="navline"><nav id="nav" aria-label="${attr(raw('chapters'))}" class="wrap">${navlinks}</nav></div>`
  $('footer').innerHTML=`<div class="wrap foot">
    <div class="signature">${icon('brand')}<span>Credo</span></div>
    <div class="colophon">${text('sourceBible')}<br>${text('conditional')}${['machine','assisted'].includes(M[S.lang].method)?'<br>'+text('draft'):''}</div>
    <div class="foot-links">${to('sources',text('credits'))} ${button('language',text('language'),'link-button')} ${button('top',text('top'),'link-button')}</div>
  </div>`
  const current=$('nav').querySelector('[aria-current]')
  if (current && $('nav').scrollWidth > $('nav').clientWidth) {
    $('nav').scrollLeft=current.offsetLeft-$('nav').offsetLeft-($('nav').clientWidth-current.offsetWidth)/2
  }
}
const bibleOverride = () => (S.view==='first' && S.id) || S.bible
const BI = () => bibleOverride() || M[S.lang].titles || M[S.lang].link || M[S.lang].web || 'eng'
const bibleInfo = id => B.directory[id] || [B.other[id] || id,B.other[id] || id]
const bibleName = id => bibleInfo(id)[0]
// Guide spellings follow its script. An explicit Bible selection, including
// an alternate spelling used in search, keeps the directory's original names.
const guideNames = () => !bibleOverride() && M[S.lang].bookLabels
const bookName = (id,bible) => (!bible && guideNames()?.[B.order.indexOf(id)]) || C.bookName(B,id,bible || BI())
const studyBook = (id,lang) => {
  const m=M[lang]
  return (m?.bookLabels || B.titles[m?.titles])?.[B.order.indexOf(id)] || ''
}
function refName(ref,bible) {
  const parsed=C.readRef(ref)
  if (!parsed) return esc(ref)
  return `<bdi dir="auto">${esc(bookName(parsed.code,bible))} <bdi dir="ltr">${esc(parsed.part)}</bdi></bdi>`
}
const refLink = ref => button('verse',refName(ref),'ref',`data-ref="${attr(ref)}" title="${attr(ref)}"`)
const refs = list => list?.length ? `<div class="refs">${[...new Set(list)].map(refLink).join('')}</div>` : ''
function refTerms(ref) {
  const book=ref.slice(0,3)
  const names=new Set([bookName(book),studyBook(book,S.lang),studyBook(book,S.other),
    ...['eng','zho','zho_tw'].map(id=>bookName(book,id))])
  return [ref,...[...names].filter(Boolean).map(name=>name+' '+ref.slice(4))]
}
function allRefs(view,item) {
  return view==='c' ? [...new Set([...item.ps.flatMap(p=>p.refs),...item.compare])] : item.refs || []
}
function experimentTabs() {
  return `<div class="seg tabs">${trialModes.map(x=>to(x,text(namedRoutes[x]),S.view===x?'selected':'')).join('')}</div>`
}
function links(keys) {
  return `<div class="row">${keys.map(([route,label])=>nextLink(route,label,'underlined')).join('')}</div>`
}
function homeResult() {
  const all = new Set(extras)
  if (!S.love) all.delete('L03')
  const result = C.trial(D,all)
  return `<div class="love-steps">
    <div class="step"><span class="step-index">1</span><div><h3>${text('stepOne')}</h3>${lines('loveCall','lovePoint')}</div></div>
    <div class="step"><span class="step-index">2</span><div>
      <h3>${text('stepTwo')} ${tag('p','L03')}</h3>${reading('pL03')}
      ${button('love',icon(S.love?'minus':'plus')+text(S.love?'remove':'restore'),'button solid',`id="love-toggle" aria-controls="love-result"`)}
    </div></div></div>
    <div class="verdict ${S.love?'':'uncertain'}" id="love-result" aria-live="polite">
      <div class="overline">${text('guaranteed')}</div>
      <div class="big-value" dir="ltr"><b id="love-count">${result.count}</b> / ${D.q.length}</div>
      <h3>${tag('q','52')} ${text('q52')}</h3>
      ${reading('a52')}${status(S.love)}
      ${S.love?lines('loveReverse','loveEach'):lines('notFalse')}
      ${button('loveTrial',text('experiment')+icon('arrow'),'underlined')}
    </div>`
}
function home() {
  return `<section class="hero wrap">
    <div class="hero-text">
      <div class="verse-title">${icon('book')} ${refLink('JHN 13:34')}</div>
      <h1>${text('loveTitle')}</h1>${secondary(['loveTitle'])}
      <div class="lead">${reading('loveCall')}${reading('loveAsk')}</div>
      <div class="row">${button('jumpLove',text('exampleLink')+icon('arrow'),'button solid')}${nextLink('study','guide','quiet-link')}${to('first',icon('book')+text('readTogether'),'quiet-link')}</div>
      ${languageNotice()}
    </div>
    <div class="illustration">${art}</div>
  </section>
  <div class="band first-band"><div class="wrap inset">
    <div class="intro">${icon('lamp')}<div><h2>${text('guideTitle')}</h2>${lines('intro','studyHow')}</div></div>
    <div class="figures">
    ${[['c',D.cases.length,'caseTitle'],['p',D.p.length,'premises'],['q',D.q.length,'counted']].map(([route,n,k])=>to(route,'<b>'+numeral(n)+'</b><span>'+text(k)+'</span>')).join('')}
    </div>
  </div></div>
  <section class="wrap block" id="love" tabindex="-1">
    <div class="eyebrow">${icon('star')} ${text('activity')} · L03</div>
    <h2>${text('loveLabel')}</h2>
    <div class="lead narrow">${lines('loveStory','loveChoice','loveRule')}</div>
    <div class="love-layout" id="love-layout">${homeResult()}</div>
    ${notice(lines('givenOther','loveLimit'))}
    <div class="reflect">${icon('cross')}${reading('loveQuestion')}</div>
  </section>
  <section class="wrap block more-links">
    <h2>${text('further')}</h2>
    <div class="choices">${[['c/R09','example','tomb4'],['title','whyTitle','via1'],['books/1','book1','book1b']].map(([path,k,s],i)=>to(path,`<div class="roman">${['I','II','III'][i]}</div><h3>${text(k)}</h3>${reading(s)}${icon('arrow')}`,'choice')).join('')}</div>
  </section>
  <section class="wrap closing">${notice(lines('scope','limit','faith'))}${links([['study','what'],['sources','proofCode']])}</section>`
}
// The same command is heard in both scenes. Two possible actions follow.
// Use numbers, people and cups so a group can begin with its own Bible.
/* CREDO_PICTURES */
/* CREDO_LESSONS */
function firstLesson() {
  const small = keys => {
    const ok=keys.filter(k=>L[k])
    return ok.length?reading(ok):reading(keys)
  }
  return `<section class="wrap essay picture-lesson">
    <div class="spread">
      <div class="eyebrow">${icon('book')} ${text('readTogether')}</div>
      ${button('bibleSelect',icon('world')+'<bdi>'+esc(bibleName(BI()))+'</bdi>'+icon('down'),'button outline','data-return="first"')}
    </div>
    ${pictureTabs()}
    <h1>${text(S.picture===1?'loveTitle':'book'+S.picture)}</h1>${secondary([S.picture===1?'loveTitle':'book'+S.picture])}
    ${languageNotice()}
    <div id="picture-scripture" aria-live="polite" hidden></div>
    ${S.picture===1?`
    <div class="lesson">
      <div class="verse-title" id="love-verse">${icon('book')} ${refLink('JHN 13:34')}</div>
      ${small(['loveCall','loveStory'])}
      <div class="scenes">${sharingScene(true)}${sharingScene(false)}</div>
      ${small(['loveAsk'])}
      ${refs(['PRO 25:21','ROM 12:20'])}
    </div>
    <div class="lesson">
      <h2>${text('group')}</h2>
      ${small(['group1','group2'])}
      ${refs(['JAS 2:15-16','1JN 3:17-18'])}
      ${small(['lovePoint'])}
      ${refs(['LUK 10:33-35','LUK 10:36','LUK 10:37'])}
      <div class="reflect">${icon('cross')}${small(['loveQuestion','group4'])}</div>
    </div>
    ${links([['books/1','book1'],['c/J15','cJ15'],['bible','bookIndex']])}
    `:pictureStudy(S.picture)}
    ${pictureFooter()}
    ${reading('sourceBible','muted')}
  </section>`
}
function discussion() {
  return `<div class="reflection"><div class="eyebrow">${icon('book')} ${text('readTogether')}</div><h2>${text('group')}</h2>
     ${reading('groupIntro')}<ol>${[1,2,3,4].map(i=>`<li>${reading('group'+i)}</li>`).join('')}</ol></div>`
}
function numbered(n,k,more='') {
  return `<div class="number-row">${numeral(n)}<div>${reading(k)}${more}</div></div>`
}
function countSection() {
  return `<div class="count-section" id="counts"><h2>${text('counts')}</h2>
    ${numbered('A0 → 0', ['alone','countB'],tag('p','A0'))}
    ${numbered(D.old+' → '+D.oldQ,'oldCount',to('q',text('claims'),'underlined'))}
    ${numbered(D.p.length+' → '+D.q.length,['allintro','countA'],links([['p','premises'],['trial','try']]))}
    ${numbered(D.core+' → '+D.q.length,['shorter','recover','recoverLimit'],D.q.filter(q=>q.recover.length).map(q=>`<div class="derive" dir="ltr">${q.recover.map(id=>tag('q',id)).join(' + ')} → ${tag('q',q.id)}</div>`).join(''))}
    ${details(text('countsMore'),`${lines('minimum','countC','countD','countE')}
       <dl class="data-pairs"><div><dt>${text('possible')}</dt><dd>${D.candidates}</dd></div>
       <div><dt>${text('premises')}</dt><dd>${D.p.length}</dd></div>
       <div><dt>${text('countG')} · ${text('countI')}</dt><dd>${D.variants}</dd></div>
       <div><dt>${text('countH')}</dt><dd>${D.stricter}</dd></div></dl>${lines('historyHint','numbering')}`)}
  </div>`
}
function study() {
  return `<section class="wrap essay">
    ${title('guideTitle',text('guide'),reading(['intro','testAsk','studyHow'],'lead'))}
    ${languageNotice()}
    <div class="chapter"><h2>${text('what')}</h2>
      ${reading('premiseDef')}${reading('modelDef')}${reading('claimDef')}${reading('noDef')}
      ${notice(lines('notFalse','scope','limit'))}
    </div>
    <div class="chapter"><h2>${text('example')}</h2>${refs(['JHN 20:1-2'])}
      ${reading('tomb1')}<div class="pair"><div>${reading('tomb2')}</div><div>${reading('tomb3')}</div></div>
      ${lines('tomb4','tomb5')}${reading('tomb6')}
      ${links([['c/R09','cR09'],['c/R10','cR10']])}
    </div>
    <div class="chapter">${countSection()}</div>
    <div class="chapter"><h2>${text('whyFuture')}</h2>
      ${lines('future1','future2')}${tags('p',['F03','F04'])}
      ${lines('future3','future4')}${tags('p',['F08','F07','F11'])}
      ${reading('future5')}${notice(reading('return7'))}
      ${links([['q/40','q40'],['q/41','q41'],['trial','returnTitle']])}
    </div>
    <div class="chapter"><h2>${text('detailsMore')}</h2>
      ${[['G05','detailG'],['S01','detailS'],['S03','detailA'],['R05','detailR'],['L03','detailL']].map(([id,k])=>`<div class="reason">${tag('p',id)} ${reading(k)}</div>`).join('')}
      ${reading('sourceBible')}${reading('allPeople')}
    </div>
    ${discussion()}${links([['c','caseTitle'],['books','series'],['sources','check']])}
  </section>`
}
function bookTabs() {
  return `<div class="book-tabs" dir="ltr">${VOL_NAMES.map((k,i)=>to('books/'+(i+1),`<strong>${['I','II','III','IV','V'][i]}</strong><span dir="auto">${text(k)}</span>`,Number(S.id)===i+1?'selected':'')).join('')}</div>`
}
function bookActivity(n) {
  const day = [1,2,3].map(i=>`<th scope="col">${text(['dayOne','dayTwo','dayThree'][i-1])}</th>`).join('')
  const table = arr=>`<div class="tablewrap"><table><thead><tr><td></td>${day}</tr></thead><tbody>${arr.map(([k,...items])=>`<tr><th scope="row">${text(k)}</th>${items.map(k=>`<td>${text(k)}</td>`).join('')}</tr>`).join('')}</tbody></table></div>`
  const toggle = (key,yes,no) => button('bookToggle',icon('reset')+text(S[key]?no:yes),'button outline',`data-key="${key}" id="toggle-${key}"`)
  if (n===1) return `${lines('cup1','cup2')}${lines('cup3','cup4')}
    <div class="share-glass" aria-hidden="true"><div class="vessel ${S.cup?'':'full'}"><i></i></div><div class="vessel ${S.cup?'':'empty'}"><i></i></div></div>
    <div class="pair small-pair"><div>${text('mine')} · ${numeral(S.cup?1:2)}</div><div>${text('neighbor')} · ${numeral(S.cup?1:0)}</div></div>
    ${toggle('cup','promise','noPromise')}${reading(S.cup?'cup5':'cup6','emphasis')}${lines('cup7','cup8')}${reading('cup9')}
    ${links([['c/D03','cD03'],['c/K02','cK02']])}`
  if (n===2) return `${table([['firstAccount','dead','dead',S.reveal?'alive':'unknown'],['secondAccount','dead','dead',S.reveal?'dead':'unknown']])}
    ${toggle('reveal','dayThree','again')}${S.reveal?lines('book2b','book2c','book2d'):reading('book2c')}
    ${notice(reading('modelCheck'))}${links([['p/A0','pA0'],['c/R06','cR06']])}`
  if (n===3) return `${table([['throne','personA',S.king?'personA':'personB','personA']])}
    ${toggle('king','oneKing','switchKings')}
    <div class="proposition">${reading('reasonOne')}${status(true,'trueNow','falseNow')}</div>
    <div class="proposition">${reading('reasonTwo')}${status(S.king,'trueNow','falseNow')}</div>
    ${reading('book3d')}${links([['q/21','q21'],['title','whyTitle']])}`
  if (n===4) return `${refs(['JHN 1:3'])}
      <div class="reason">${tag('p','01')}${reading('p01')}</div>
      <div class="reason">${tag('p','03')}${reading('p03')}</div>
      ${toggle('exception','wordException','wordRule')}
      ${reading(S.exception?'wordChange':'wordBoth','emphasis')}${reading('wordLimit')}
      ${links([['c/C01','cC01'],['q/09','q09']])}`
  return `${lines('evidence1','evidence2')}
     <label class="check-line"><input type="checkbox" data-change="testimony" id="testimony" ${S.testimony?'checked':''}>${reading('evidence3')}</label>
     ${status(S.testimony)}${reading('evidence4')}${links([['c/R10','cR10'],['title','whyTitle']])}`
}
/* CREDO_LIBRARY */
function books() {
  const i=Number(S.id)
  if (!(Number.isInteger(i) && i>0 && i<=5)) {
    return `<section class="wrap essay">
      ${title('series',text('volumes'),reading(['readHint','historyHint'],'lead'))}
      ${VOL_NAMES.map((k,n)=>to('books/'+(n+1),`<strong class="roman">${['I','II','III','IV','V'][n]}</strong><div><div class="eyebrow">${text(k)}</div><h2>${text('book'+(n+1))}</h2>${reading('book'+(n+1)+'a')}</div>${icon('arrow')}`,'book-entry')).join('')}
      ${localBox(local('legacy',text('originals')))}${discussion()}</section>`
  }
  const intro = ({1:[],2:['a'],3:['a','b','c'],4:['a','b','c','d'],5:['a','b','c','d']})[i]
  return `<section class="wrap essay">${bookTabs()}
    ${title('book'+i, text(VOL_NAMES[i-1]),intro.length?reading(intro.map(x=>'book'+i+x),'lead'):'')}
    ${volumeHead(i)}
    <div class="demo"><h2>${text(['cupTitle','proofTry','timeTitle','wordTitle','evidenceTitle'][i-1])}</h2>
    <div id="book-activity" aria-live="polite">${bookActivity(i)}</div></div>
    ${i===1?reading('book1e'):''}
    ${localBox(local(VOLUMES[i-1],text('bookLink'))+local('pdf'+i,'PDF · 中文'))}
    ${links([['books','series'],[i===5?'study':('books/'+(i+1)),i===5?'guide':VOL_NAMES[i]]])}</section>`
}
function entries(view) { return view==='c' ? D.cases : D[view] }
function searchable(view, item) {
  const id=item.id
  let keys = view==='p'?['p'+id,'n'+id,item.group]:view==='q'?['q'+id,'a'+id,'r'+id]:
    ['c'+id,'d'+id,'s'+id,item.group,...Array.from({length:item.size},(_,i)=>'t'+id+i),...item.ps.map((_,i)=>'u'+id+i)]
  const passages=allRefs(view,item)
  return [id,...keys.flatMap(k=>[L[k],E[k],Z[k],O?.[k]]),...passages.flatMap(refTerms),
    item.lean,item.formula,...(item.need||[]),...(item.recover||[])].filter(Boolean).join('\n')
}
function hasText(view, x) {
  if (view==='p') return !!L['p'+x.id]
  if (view==='q') return !!(L['q'+x.id] && L['a'+x.id])
  if (!L['c'+x.id] || !L['d'+x.id] || !L['s'+x.id]) return false
  for (let i=0;i<x.size;i++) if (!L['t'+x.id+i]) return false
  return true
}
function inRange(view, item) {
  const g = S.filter[view]
  if (S.translated[view] && !hasText(view,item)) return false
  if (view==='c' && S.status!=='all' && item.yes!==(S.status==='yes')) return false
  if (g==='all') return true
  if (g==='new' || g==='old') return (view==='p'?item.order>D.old:item.need.length>0)===(g==='new')
  if (view==='q') return !!item.recover.length
  return item.group===g
}
function matches(view) {
  const query=S.query[view].trim()
  const items=entries(view).filter(e=>inRange(view,e))
  if (!query) return items
  const normalized=query.toUpperCase().replace(/^#/, '')
  const exact=items.filter(x=>x.id===normalized)
  return exact.length ? exact : items.filter(item=>match(searchable(view,item),query))
}
function controlBar(view) {
  const groups = view==='c'?['all',...Object.values(D.groups)]:view==='p'?
    ['all','old','new',...new Set(D.p.map(p=>p.group))]:['all','old','new','recovered']
  return `<div class="controls">${search()}
    <select aria-label="${attr(raw('theme'))}" data-change="group" id="group">
      ${groups.map(k=>option(k,raw(k),S.filter[view])).join('')}
    </select>
    ${view==='c'?`<select aria-label="${attr(raw('originalStatus'))}" data-change="status" id="status">
        ${option('all',raw('allCases'),S.status)}${option('yes',raw('established'),S.status)}${option('open',raw('open'),S.status)}</select>`:''}
    ${button('clearSearch',icon('reset'),'plain reset-search',actionTitle('again'))}</div>`
}
function listItems(view) {
  const items=matches(view)
  if (!items.length) return `<div class="empty">${reading('empty')}${button('clearSearch',text('again'),'button outline')}</div>`
  return `<div class="list-total">${numeral(items.length+' / '+entries(view).length)} ${text(groupTitle(view))}</div>
    <div class="entry-list">${items.map(i=>{
      let head='',sub='',aside=''
      if (view==='c') {
        head=text('c'+i.id)
        sub=allRefs(view,i).slice(0,2).map(r=>refName(r)).join(' · ')
        aside=status(i.yes,'established','open')
      } else if (view==='p') {
        head=text('p'+i.id)
        sub=refsLabel(i)
        aside=`<span class="topic">${text(i.group)}</span>`
      } else {
        head=text('q'+i.id)
        sub=text('a'+i.id)
        aside=i.need.length?`<span class="topic">+ ${i.need.length}</span>`:
          (i.recover.length?`<span class="topic">${text('recovered')}</span>`:'')
      }
      return to(view+'/'+i.id,`${code(i.id)}<div class="entry-title"><h3>${head}</h3>${sub?'<div class="muted">'+sub+'</div>':''}</div><div class="entry-side">${aside}</div>${icon('arrow')}`,'entry')
    }).join('')}</div>`
}
function refsLabel(item) {
  const list=item.refs
  return list.length?list.map(r=>refName(r)).join(' · '):''
}
function catalogue(view) {
  const first = view==='c'
  const number=M[S.lang].stats[view], total=entries(view).length
  const intro = first ? lines('caseIntro','caseHow','caseSpace') : view==='p' ?
    lines('pageNote','distinguish','conditional') : lines('conditional','numbering')
  const summary = first ? `<div class="row small-summary">${numeral(D.cases.filter(x=>x.yes).length)} ${text('established')} ${numeral(D.cases.filter(x=>!x.yes).length)} ${text('open')}</div>` : ''
  return `<section class="wrap catalog">
    ${title(groupTitle(view),numeral(entries(view).length)+' · '+text(first?'bookOne':'basis'),intro)}
    ${summary}${languageNotice()}
    ${controlBar(view)}
    ${number<total?`<label class="check-line has-translation">
      <input type="checkbox" data-change="translated" ${S.translated[view]?'checked':''}>
      <span>${text('onlyHere')} · ${native(S.lang)} · ${numeral(number+' / '+total)}</span>
    </label>`:''}
    <div id="results">${listItems(view)}</div></section>`
}
function around(view,id) {
  let list=matches(view)
  let i=list.findIndex(v=>v.id===id)
  if (i<0 || list.length===1) {list=entries(view);i=list.findIndex(v=>v.id===id)}
  const sibling=(delta,key)=>list[i+delta] ? to(view+'/'+list[i+delta].id,
    (delta===-1?icon('prev'):'')+text(key)+' '+code(list[i+delta].id)+(delta===1?icon('arrow'):''),'underlined') : '<span></span>'
  return `<div class="siblings">${sibling(-1,'previous')}${to(view,text('returnToList'),'underlined')}${sibling(1,'next')}</div>`
}
function crumbs(view,id) {
  const part = view==='c'?'bookOne':'basis'
  return `<div class="crumbs">${to(view,icon('prev')+text(groupTitle(view)),'underlined')} <span>·</span> ${text(part)} ${code(id)}</div>`
}
function definition(i) {
  return details(text('formal'),`<pre dir="ltr"><code>${esc(i.formula || i.lean)}</code></pre>
    ${i.formula?`<pre dir="ltr"><code>${esc(i.lean)}</code></pre>`:''}${reading('checkDetail')}`)
}
function assumption(i) {
  const changed = i.order>D.old
  const needed = D.q.filter(q=>q.need.includes(i.id))
  const affected = needed.map(q=>q.id)
  const routes = D.routes
  const paths = [...new Set(['signs','simeon','unique'].filter(n=>routes[n].includes(i.id)))]
  const proofCard=paths.length ? links([['title','whyTitle']]) : ''
  return `<section class="wrap essay entry-page">
    ${crumbs('p',i.id)}${title('p'+i.id,text(changed?'new':'old')+' · '+text(i.group))}
    ${refs(i.refs)}${languageNotice()}
    ${E['n'+i.id]?`<div class="chapter"><h2>${text('note')}</h2>${reading('n'+i.id)}</div>`:''}
    ${i.id==='H03'?notice(lines('via3','via4')):''}${proofCard}
    ${changed?`<div class="chapter"><h2>${text('affected')}</h2>
      ${reading('givenOther')}
      ${needed.map(q=>to('q/'+q.id,code(q.id)+' '+text('q'+q.id)+icon('arrow'),'related')).join('')}
      ${D.routes.same.includes(i.id)?reading('same'):''}
      <div class="row">${numeral(D.q.length+' → '+(D.q.length-affected.length))} ${button('drop',text('remove')+icon('arrow'),'button solid',`data-id="${i.id}"`)}</div>
    </div>`:''}
    ${definition(i)}${localBox(local('original',text('seeOriginal'),'#inputs/'+i.id)+local('csvP','CSV'))}
    ${around('p',i.id)}</section>`
}
function claim(i) {
  return `<section class="wrap essay entry-page">
    ${crumbs('q',i.id)}${title('q'+i.id,text(i.need.length?'new':'old')+' · '+text('conditional'),reading('a'+i.id,'lead'))}
    ${languageNotice()}
    ${E['r'+i.id]?`<div class="chapter"><h2>${text('why')}</h2>${reading('r'+i.id)}</div>`:''}
    ${i.need.length?`<div class="chapter"><h2>${text('supports')}</h2>
      <div class="equation">${numeral(D.old)} ${text('fixed')} + ${numeral(i.need.length)} ${text('additional')}</div>
      <div class="needed-details">${i.need.map(id=>to('p/'+id,code(id)+reading('p'+id)+icon('arrow'),'related')).join('')}</div>
      ${button('only',text('chooseOnly')+icon('arrow'),'button solid',`data-id="${i.id}"`)}</div>`:
      `${notice(lines('oldCount','conditional'))}${links([['p','premises']])}`}
    ${i.recover.length?`<div class="chapter"><h2>${text('from')}</h2>${reading('recoverLimit')}
       ${i.recover.map(num=>to('q/'+num,code(num)+' '+text('q'+num)+icon('arrow'),'related')).join('')}</div>`:''}
    ${['32','33','45'].includes(i.id)?links([['title','whyTitle']]):''}
    ${['40','41'].includes(i.id)?links([['study','whyFuture']]):''}
    ${definition(i)}${localBox(local('original',text('seeOriginal'),'#answers/'+i.id)+local('csvQ','CSV'))}
    ${around('q',i.id)}</section>`
}
function logicKey() {
  return details(text('caseFormula'),[['¬A','notDef'],['A ∧ B','andDef'],['A ∨ B','orDef'],['A → B','ifDef']].map(([f,k])=>`<div class="reason"><bdi dir="ltr" class="formula">${f}</bdi>${reading(k)}</div>`).join(''))
}
function caseResult(entry) {
  const bits=S.answers.get(entry.id)
  const check=C.cases(entry,bits)
  const label=(i)=>'t'+entry.id+i
  const cell=(mask,i)=> {
    const val=Boolean(mask&(1<<i)), k=val?'true':'false'
    return `<td class="value ${val?'true':'false'}" title="${attr(raw(k))}" aria-label="${attr(raw(k))}">${icon(val?'check':'close')}<span class="sr-only">${text(k)}</span></td>`
  }
  const examples=check.no?
    `<table class="truth-table"><thead><tr><th scope="col">${text('caseLogic')}</th><th scope="col">${text('possibleYes')}</th><th scope="col">${text('possibleNo')}</th></tr></thead>
      <tbody>${Array.from({length:entry.size},(_,i)=>`<tr class="${(check.first^check.second)&(1<<i)?'diff':''}"><th scope="row">${code(String.fromCharCode(65+i))} ${text(label(i))}</th>${cell(check.first,i)}${cell(check.second,i)}</tr>`).join('')}
        <tr class="summary-line"><th scope="row">${code(C.formula(entry.goal))} ${text('caseTarget')}</th>${cell(1,0)}${cell(0,0)}</tr></tbody></table>
        <div class="key-signs">${icon('check')} ${text('true')} ${icon('close')} ${text('false')}</div>` : ''
  return `<div class="result-box ${check.holds?'':'uncertain'}">
    <div class="eyebrow">${text('testNew')} · ${code(entry.id)}</div>
    <h3 id="answer-status" data-follows="${check.holds}">${status(check.holds,'established','open')}</h3>
    ${reading(check.holds?'whyYes':'whyOpen')}
    <div class="totals">${[['caseCount',check.count],['caseCountYes',check.yes],['caseCountNo',check.no]].map(([k,n])=>`<div><strong>${n}</strong><span>${text(k)}</span></div>`).join('')}</div>
    ${examples}${reading('caseInfo','muted')}
  </div>`
}
function question(entry) {
  const id=entry.id
  if (!S.answers.has(id)) S.answers.set(id, (1 << entry.ps.length) - 1)
  const bits=S.answers.get(id)
  return `<section class="wrap essay wide entry-page case-page">
    ${crumbs('c',id)}
    ${title('c'+id, text(entry.group),reading('caseSpace'))}
    ${refs(allRefs('c',entry))}${languageNotice()}
    <div class="chapter"><div class="overline">${text('originalStatus')}</div>
      ${reading('d'+id,'lead')}${reading('s'+id)}
    </div>
    <section class="chapter">
      <h2>${text('caseTarget')} <bdi class="formula" dir="ltr">${C.formula(entry.goal)}</bdi></h2>
      ${reading('caseLogic')}
      <div class="letters">${Array.from({length:entry.size},(_,i)=>`<div class="reason">${code(String.fromCharCode(65+i))}${reading('t'+id+i)}</div>`).join('')}</div>${logicKey()}
    </section>
    <section class="chapter">
      <div class="spread"><h2>${text('evaluate')}</h2>${button('caseReset',icon('reset')+text('reset'),'underlined')}</div>
      ${reading('whyCheck')}
      <div class="case-controls">${entry.ps.map((p,i)=>`<div class="case-reason">
        <label class="check-line"><input data-change="assumption" data-id="${i}" type="checkbox" ${bits&(1<<i)?'checked':''}>
        <div><div class="label-line"><bdi class="formula" dir="ltr">${C.formula(p.expr)}</bdi> ${text(p.kind)}</div>
        ${reading('u'+id+i)}</div></label>${refs(p.refs)}</div>`).join('')}</div>
      <div id="case-result" aria-live="polite">${caseResult(entry)}</div>
    </section>
    ${entry.compare.length?`<div class="row">${text('caseRef')} ${refs(entry.compare)}</div>`:''}
    ${localBox(local('one',text('caseProof'),'#case/'+id)+external(entry.source,text('originalData')))}
    ${around('c',id)}</section>`
}
function assumptionGrid(action, sections) {
  const set=S[action]
  return `<div class="assume-groups">${sections.map(([k,ids])=>`<fieldset class="assume"><legend>${text(k)} · ${ids.length}</legend>
      ${ids.map(id=>`<div class="assume-row"><label class="check-line">
        <input type="checkbox" data-change="${action}" value="${id}" ${set.has(id)?'checked':''}>
        ${reading('p'+id)}</label>${tag('p',id)}</div>`).join('')}</fieldset>`).join('')}</div>`
}
function resultCards(pieces) {
  return `<div class="totals">${pieces.map(([k,v])=>`<div><strong id="total-${k}" dir="ltr">${v}</strong><span>${text(k)}</span></div>`).join('')}</div>`
}
function showSame() {
  const m=C.missing(D.routes.same,S.inputs)
  return `<div id="same-result">${status(!m.length)}${m.length?`<div class="row">${text('missing')} ${tags('p',m)}</div>`:''}</div>`
}
function trialResult() {
  const v=C.trial(D,S.inputs)
  return `<div class="result-box compact">
      ${resultCards([['fixed',D.old],['additional',S.inputs.size+' / '+extras.length],['guaranteed',v.count+' / '+D.q.length]])}
      ${reading('experimentKeep','muted')}</div>
    <div class="trial-cards">
    ${v.q.filter(q=>q.need.length).map(q=>`<div class="claim-row ${q.miss.length?'uncertain':''}" data-q="${q.id}">
      <div class="spread"><h3>${to('q/'+q.id,code(q.id)+' '+text('q'+q.id))}</h3>${status(!q.miss.length,'yes','no')}</div>
      ${reading('a'+q.id)}
      <div class="needs"><span>${text(q.miss.length?'missing':'newNeed')}</span> ${tags('p',q.miss.length?q.miss:q.need)}</div>
      ${button('only',text('chooseOnly')+icon('arrow'),'underlined',`data-id="${q.id}"`)}
    </div>`).join('')}</div>`
}
function sameScene() {
  return `<div class="pair labels">
    <div>${icon('star')} <strong>${text('personA')}</strong>${reading('welcomed')}${S.same?reading('sawJesus'):''}</div>
    <div>${icon('star')} <strong>${text('personB')}</strong>${S.same?'—':reading('sawJesus')}</div>
  </div>${reading(S.same?'sameDemo2':'sameDemo')}${button('swap',icon('reset')+text('swap'),'button outline','id="swap"')}`
}
function trial() {
  return `<section class="wrap lab">
    ${experimentTabs()}${title('testResult',text('try'),reading(['trialIntro','trialHelp'],'lead'))}
    ${languageNotice()}
    <div class="spread lab-controls"><div class="row">
      ${button('all',icon('check')+text('reset'),'button solid')}
      ${button('none',text('clear'),'button outline')}
      ${button('backL03',code('L03')+' '+text(S.inputs.has('L03')?'remove':'restore'),'underlined','id="trial-l03"')}
    </div>${to('p',text('premises')+icon('arrow'),'quiet-link')}</div>
    <div class="lab-grid">
      <div class="left-lab"><h2>${text('additional')} · ${extras.length}</h2>${reading('experimentNew')}
        ${assumptionGrid('inputs',['H','G','R','S','L'].map(k=>[PP.get(k+'01').group,extras.filter(id=>id[0]===k)]))}
      </div>
      <div class="right-lab">
        <div id="trial-result" aria-live="polite">${trialResult()}</div>
      </div>
    </div>
    ${notice(lines('notFalse','experimentMaybe'))}
    <section class="essay chapter">
      <h2>${text('returnTitle')}</h2>
      ${lines('return1','return2','return3','sameDraw')}
      <div id="same-scene" aria-live="polite">${sameScene()}</div>
      ${lines('return4','return5')}
      <div class="demo"><h3>${text('sameShort')}</h3>${reading('same')}
        ${tags('p',D.routes.same)}
        <div id="same-stamp" aria-live="polite">${showSame()}</div>
        ${button('sameOnly',text('chooseOnly')+icon('arrow'),'button solid')}
      </div>
      ${lines('sameNotCounted','return6')}${tags('p',['G05'])}
      ${links([['q/46','q46'],['study','whyFuture']])}
      ${localBox(local('same',text('sourceLean'))+local('csvX','CSV'))}
    </section></section>`
}
const roleShared=D.routes.signs.filter(id=>D.routes.simeon.includes(id))
const roleOnly=D.routes.signs.filter(id=>!roleShared.includes(id))
const throneRules=D.routes.unique.filter(id=>!D.routes.signs.includes(id))
const witnessOnly=D.routes.simeon.filter(id=>!D.routes.unique.includes(id))
const allTitle=[...new Set([...D.routes.simeon,...D.routes.unique])]
function titleResult() {
  const r=C.title(D.routes,S.title)
  return `<div class="result-box">
      <div class="spread"><h3>${text('chosen')}</h3><strong dir="ltr" id="title-count">${S.title.size} / ${allTitle.length}</strong></div>
      <div class="proposition" data-title="positive" data-ok="${r.positive}">${reading('christ')}${status(r.positive)}</div>
      <div class="proposition" data-title="unique" data-ok="${r.unique}">${reading('only')}${status(r.unique)}</div>
      ${reading('notFalse','muted')}
    </div>
    <div class="subproof">${[['simeon','withWitness',r.a],['signs','signs',r.b],['unique','signsExtra',r.c]].map(([k,title,fail])=>`<div class="route-result"><h3>${text(title)} · ${numeral(D.routes[k].length)}</h3>${status(!fail.length,'yes','no')}
        ${fail.length?`<div class="needs">${text('missing')} ${tags('p',fail)}</div>`:''}</div>`).join('')}</div>`
}
function titles() {
  return `<section class="wrap lab">
    ${experimentTabs()}${title('whyTitle',text('twoPaths'),reading(['separate','identityDetail','titlesHelp'],'lead'))}
    ${languageNotice()}
    <div class="row lab-controls" id="title-controls">${[['simeon','withWitness'],['signs','signs'],['unique','signsExtra'],['all','both']].map(([id,k])=>button('preset',numeral(id==='all'?allTitle.length:D.routes[id].length)+' '+text(k),'button outline',`data-id="${id}"`)).join('')}${button('preset',text('clear'),'underlined','data-id="none"')}</div>
    <div class="lab-grid short-grid">
      <div class="left-lab">
      ${assumptionGrid('title',[['withWitness',witnessOnly],['signs',roleOnly],['throne',throneRules],['common',roleShared]])}
      </div>
      <div class="right-lab"><div id="title-result" aria-live="polite">${titleResult()}</div></div>
    </div>
    <section class="essay chapter">
      <h2>${text('identitySteps')}</h2>${refs(['LUK 2:26'])}
      ${lines('simeon1','simeon2','simeon3','simeon4')}${tags('p',['B04','B05'])} ${tag('q','33')}
      <h2>${text('threeOffices')}</h2>${refs(['JHN 1:32-34'])}
      ${lines('signs1','signs2','signs3','via5')}${tags('p',['H01','H02','H03'])}
      <div class="reflection"><h3>${text('via3')}</h3>${reading('via4')}${tag('p','H03')}</div>
      ${links([['q/32','q32'],['q/45','q45']])}${localBox(local('paths',text('sourceLean')))}
    </section></section>`
}
function syncTrial() {
  $('trial-result').innerHTML=trialResult()
  $('same-stamp').innerHTML=showSame()
  $('trial-l03').innerHTML=code('L03')+' '+text(S.inputs.has('L03')?'remove':'restore')
  for (const input of document.querySelectorAll('[data-change="inputs"]')) input.checked=S.inputs.has(input.value)
}
function syncTitle() {
  $('title-result').innerHTML=titleResult()
  for (const input of document.querySelectorAll('[data-change="title"]')) input.checked=S.title.has(input.value)
  for (const preset of document.querySelectorAll('[data-act="preset"]')) {
    const k=preset.dataset.id
    const ids=D.routes[k] || (k==='none'?[]:allTitle)
    preset.setAttribute('aria-pressed',String(S.title.size===ids.length && ids.every(id=>S.title.has(id))))
  }
}
const canonRefs = new Map()
for (const [i,addresses] of D.lessonRefs.entries()) for (const address of addresses) {
  if (!canonRefs.has(address)) canonRefs.set(address,[])
  canonRefs.get(address).push(['first',String(i+1)])
}
for (const [view,items] of [['p',D.p],['c',D.cases]]) {
  for (const item of items) for (const address of allRefs(view,item)) {
    if (!canonRefs.has(address)) canonRefs.set(address,[])
    canonRefs.get(address).push([view,item.id])
  }
}
for (const [id,addresses] of Object.entries(D.library.refs)) for (const address of addresses) {
  if (!canonRefs.has(address)) canonRefs.set(address,[])
  canonRefs.get(address).push(['page',id])
}
const locationRoute=(view,id)=>view==='first'?pictureRoute(Number(id),bibleOverride()):view+'/'+id
function locationLabel(view,id,brief=false) {
  if(view==='first') return `<span>${text('readTogether')} · ${numeral(id)}</span>`
  if(view==='page') {
    const [v,n]=id.split('-')
    const book=brief?numeral(v):text(VOL_NAMES[Number(v)-1])
    return `<span>${book} · ${text('bookPages')} ${numeral(n)}</span>`
  }
  return brief?`<span>${text(view==='p'?'assumption':'question')}</span> ${code(id)}`:code(id)+reading(view+id)
}
const sortRefs = ref => {
  const r=C.readRef(ref)
  return B.order.indexOf(r.code)*1e6 + Number(r.chapter)*1e3 + Number(r.first)
}
const allAddresses=[...canonRefs.keys()].sort((x,y)=>sortRefs(x)-sortRefs(y))
function bibleResults() {
  const f=S.filter.bible
  const q=S.query.bible
  const out=allAddresses.filter(r=>{
    const book=r.slice(0,3)
    if (f!=='all' && book!==f) return false
    if (!q) return true
    return refTerms(r).some(n=>match(n,q))
  })
  return `<div class="list-total">${numeral(out.length+' / '+D.refs)} ${text('scripture')}</div>
    ${out.length?`<div class="book-list">${out.map(r=>`<div class="book-ref">${refLink(r)}<div>${canonRefs.get(r).map(([view,id])=>to(locationRoute(view,id),locationLabel(view,id,true),'tag')).join('')}</div></div>`).join('')}</div>`:reading('empty')}`
}
function biblePage() {
  const named=(guideNames() || B.titles[BI()])?.filter(Boolean).length || 0
  return `<section class="wrap catalog bible-page">${title('tryBible',text('readingPath'),lines('bibleClick','bibleHint'))}
    <div class="demo">
      <div class="spread"><h2>${text('bookLanguage')}</h2>${button('bibleSelect',icon('world')+'<bdi>'+esc(bibleName(BI()))+'</bdi>'+icon('down'),'button outline')}</div>
      ${lines('titlesHint','sourceBible')}
      <p class="muted">${icon('book')} ${text('offline')} · ${text('scripture')} · ${numeral(offBibles.length)} · eBible.org</p>
      ${to('first/'+BI(),icon('book')+text('readTogether')+icon('arrow'),'underlined')}
      ${details(text('biblicalBooks')+' · '+numeral(named+' / 66'),`<div class="book-grid">${B.order.map(c=>button('byBook',code(c)+' <bdi>'+esc(bookName(c))+'</bdi>','book-option',`data-id="${c}"`)).join('')}</div>`)}
      ${button('myFile',icon('book')+text('localBible')+(S.file.size?' · '+S.file.size:''),'underlined')}
    </div>
    <div class="controls" id="book-controls">${search('searchBible',S.query.bible)}
      <select id="group" aria-label="${attr(raw('biblicalBooks'))}" data-change="group">
      ${option('all',raw('all'),S.filter.bible)}
      ${B.order.filter(c=>allAddresses.some(r=>r.startsWith(c+' '))).map(c=>option(c,bookName(c)+' · '+c,S.filter.bible)).join('')}</select>
      ${button('clearSearch',icon('reset'),'plain',actionTitle('again'))}</div>
    <div id="results">${bibleResults()}</div></section>`
}
function bibleVersion(ref) {
  const key=BI()
  const group=M[S.lang]
  let pub=bibleOverride()?key:group.web
  if (key==='zho' || key==='zho_tw') pub='cmn'
  const available=B.web[pub] || []
  const canonical=bibleOverride()?key:group.link
  const lead={
    eng:'engwebp',cmn:key==='zho_tw'?'cmn-cu89t':'cmn-cu89s',spa:'spaRV1909',fra:'fraLSG',deu:'deu1912',
    arb:'arb-vd',rus:'russyn',grc:'grcsbl',lat:'latVUC',por:'porbr2018',swh:'swhulb',ind:'indayt'
  }[pub]
  const choices=available.slice().sort((a,b)=>Number(b[0]===lead)-Number(a[0]===lead))
  const chosen=pref('edition-'+pub)
  const ed=choices.find(x=>x[0]===chosen) || choices[0]
  let links=''
  if (B.directory[canonical]) links+=external('https://www.bible.com/languages/'+canonical,'YouVersion · '+esc(bibleName(canonical)))
  if (ed) {
    const link=C.externalURL(ed,ref,B.order)
    links=external(link,(link.includes('.htm')?text('readChapter'):text('externalBible'))+' · '+esc(ed[0]),'button solid')+links
  }
  return `<div class="versions">
      <h3>${text('online')} ${icon('external')}</h3>
      ${ed?`<label class="select-label">${text('selectVersion')}<select class="wide-select" data-change="edition" data-code="${attr(pub)}">${choices.map(x=>option(x[0],x[3]+' · '+x[0],ed[0])).join('')}</select></label>`:''}
      <div class="row">${links||text('noVersion')}</div>${reading(['external','bibleHint'],'muted')}
    </div>`
}
function verseBlocks(ref,file,kind) {
  const r=C.readRef(ref)
  const data=r.verses.map(k=>file.get?file.get(k):file[k])
  const found=data.filter(Boolean)
  const unique=[...new Map(found.map(z=>[z[0],z[1]])).entries()]
  const notes=kind==='zh'?r.verses.filter(k=>B.footnotes[k]):[]
  const endnotes=notes.map(k=>`<aside class="quality note-only" lang="zh-Hans" dir="ltr"><div>
    <strong>${code(k)} · 译本脚注 <span lang="en">Footnote</span> · ${refName(B.footnotes[k][0],'zho')}</strong>
    <p>${esc(B.footnotes[k][1])}</p></div></aside>`).join('')
  if (!unique.length) return endnotes||`<p class="muted">${text('noVerse')}</p>`
  const txt=unique.map(([key,val])=>`<p dir="auto"><sup dir="ltr">${esc(key.split(':')[1])}</sup> ${esc(val)}</p>`).join('')
  return `${found.length+notes.length < data.length?reading('partialVerse','muted'):''}<div class="verses" ${kind==='zh'?'lang="zh-Hans" dir="ltr"':'dir="auto"'}>${txt}</div>${endnotes}`
}
function matchingLocal() {
  if (S.selectedText && B.offline[S.selectedText] && $('verses-'+S.selectedText)) return S.selectedText
  const pick=bibleOverride()
  const ids=pick?[pick]:S.lang==='zh-Hans'?[]:bibleCodes(M[S.lang])
  let pool=offBibles.filter(([,info])=>ids.some(k=>(k==='zho_tw'?'cmn':k)===info.language))
  if (!pool.length) return ''
  if (S.view==='first') {
    const offered=pool.filter(([,info])=>info.picture[S.picture-1])
    if (offered.length) pool=offered
  }
  const preferred=pref('edition-'+pool[0][1].language)
  const norm=M[S.lang].script
  pool.sort((a,b)=>b[1].verses-a[1].verses)
  return (pool.find(([key])=>key===preferred)||pool.find(([key])=>key===D.firstText)||
    pool.find(([,info])=>info.writing===norm)||pool[0])[0]
}
function bundledBibles() {
  if (!offBibles.length) return ''
  const chosen=matchingLocal()
  const list=offBibles.slice().sort(([a,x],[b,y])=>Number(b===chosen)-Number(a===chosen)||
       bibleInfo(x.language)[1].localeCompare(bibleInfo(y.language)[1]))
  return `<div class="offline-bible"><label class="select-label">${icon('book')} ${text('offline')} · ${text('scripture')}
    <select data-change="passageVersion" class="wide-select" id="passage-version" dir="auto">
    ${option('',raw('selectVersion')+' · '+offBibles.length,chosen)}
    ${list.map(([key,x])=>option(key,bibleName(x.language)+' · '+x.title+' · '+x.writing+' · '+key,chosen)).join('')}
    </select></label><div id="passage-copy" aria-live="polite"></div></div>`
}
async function getVerses(id) {
  if (passageCache.has(id)) return passageCache.get(id)
  const verses=await unpack('verses-'+id)
  if (!passageCache.has(id) && passageCache.size>=4) passageCache.delete(passageCache.keys().next().value)
  passageCache.set(id,verses)
  return verses
}
function verseLanguage(info) {
  return Object.keys(M).find(code=>M[code].iso===info.language&&M[code].script===info.writing) ||
    ({cmn:'zh-Hant',jpn:'ja',kor:'ko',ron:info.script==='Cyrillic'?'ro-Cyrl':'ro',srp:info.script==='Cyrillic'?'sr':'sr-Latn'}[info.language] ||
    info.language+'-'+info.writing)
}
function scriptureCopy(info,verses,rows) {
  return `<div class="verses scripture-copy" lang="${attr(verseLanguage(info))}" dir="${info.rtl?'rtl':'ltr'}">${rows.map(k=>`<p><sup dir="ltr">${esc(k.split(':')[1])}</sup> ${esc(verses[k])}</p>`).join('')}</div>`
}
async function displayBible(id,ref) {
  const target=$('passage-copy')
  if (!target) return
  target.replaceChildren()
  const info=B.offline[id]
  if (!info || !$('verses-'+id)) return
  try {
    const verses=await getVerses(id)
    if (!target.isConnected || S.verse!==ref || $('passage-version')?.value!==id) return
    const ids=C.readRef(ref).verses
    const rows=ids.filter(k=>verses[k])
    const base=`<div class="spread"><bdi dir="auto" class="book-verse-title">${esc(info.title)}</bdi>${code(id)}</div>`
    const body=rows.length?scriptureCopy(info,verses,rows):''
    const warning=rows.length===ids.length?'':reading(rows.length?'partialVerse':'noVerse','muted')
    target.innerHTML=base+body+warning+bibleCredit(id,info)+reading('bibleHint','muted')
  } catch {
    if (target.isConnected && S.verse===ref && $('passage-version')?.value===id) {
      target.innerHTML=reading('noVerse','muted')+(LOCAL?code('credo/packs/verses-'+id+'.js'):'')
    }
  }
}
function openVerse(ref) {
  S.verse=ref
  const related=canonRefs.get(ref)||[]
  const original=verseBlocks(ref,B.original,'zh')
  const isZh=S.lang.startsWith('zh-')
  const name=`${text('sourceText')} · 简体中文`
  const aligned = S.file.size?`<h3>${text('localText')}</h3>${verseBlocks(ref,S.file,'local')}`:''
  modal('verse',refName(ref),`<div class="spread">
    ${code(ref)}${button('bibleSelect',icon('world')+'<bdi>'+esc(bibleName(BI()))+'</bdi>'+icon('down'),'underlined','data-return="verse"')}</div>
    ${aligned}
    ${isZh&&!S.file.size&&S.lang==='zh-Hans'?`<h3>${name}</h3>${original}`:details(name,original)}
    ${bundledBibles()}
    ${button('myFile',icon('book')+text('localBible'),'underlined','data-return="verse"')}
    <div id="versions">${bibleVersion(ref)}</div>
    ${related.length?`<h3>${text('samePassage')}</h3>${related.map(([v,id])=>to(locationRoute(v,id),locationLabel(v,id)+icon('arrow'),'related')).join('')}`:''}
    <div class="row">${nextLink('bible','bookIndex','underlined')}</div>`)
  if ($('passage-version')) displayBible($('passage-version').value,ref)
}
function localFilePane(from='',error='') {
  modal('local',text('myCopy'),`${reading(['localBibleNote','viewFile'])}
    <div class="label-line">${text('fileFormat')} · <bdi dir="ltr">VPL / TSV / USFM</bdi></div>
    ${reading('fileExample')}
    <pre dir="ltr">JHN 13:34  …\nJHN 13:35  …</pre>
    <label class="file-picker">${text('chooseFile')}<input id="file-input" type="file" accept=".txt,.vpl,.tsv,.usfm,.sfm,.usfm3,text/plain" multiple data-change="file" data-return="${attr(from)}"></label>
    ${error?notice(text('noFile')):''}${S.file.size ? `<div class="row"><strong>${text('loaded')} · ${numeral(S.file.size)}</strong>${button('clearFile',text('clearFile'),'underlined',`data-return="${attr(from)}"`)}</div>`:''}
    <div class="row">${from==='verse'?button('backVerse',refName(S.verse)+icon('arrow'),'button solid'):nextLink('bible','bookIndex')}</div>`)
}
async function importFiles(input) {
  if (!input.files?.length) return
  const files=Array.from(input.files)
  const map=new Map()
  input.disabled=true
  try {
    if (files.reduce((t,f)=>t+f.size,0)>96*1024*1024) throw Error('file size')
    for (const f of files) {
      const rows=C.readBible(await f.text(),B.order)
      for (const [k,v] of rows) map.set(k,v)
    }
    if (!map.size) throw Error('No verses found')
    S.file=map
    if (input.dataset.return==='verse') openVerse(S.verse)
    else localFilePane(input.dataset.return)
    toast(raw('loaded')+' · '+map.size)
  } catch {localFilePane(input.dataset.return,'invalid')}
}
function showBibleChoices(from='') {
  S.bibleFrom=from
  modal('bible',text('languageOfBible'),`${reading('titlesIntro','muted')}
    ${search('findLang','','language-find')}
    <div class="row pick-row">${button('autoBible',text('bibleDefault'),'underlined')} ${nextLink('bible','bookIndex','underlined')}</div>
    <div id="options" class="options"></div><div class="helper">${text('titlesHint')}</div>`)
  bibleChoices('');$('language-find').focus()
}
function bibleChoices(query,count=70) {
  const results=BINDEX.filter(c=>match([c,...bibleInfo(c)].join(' '),query))
  const sorted=results.sort((a,b)=> {
    const rank=c=>c===BI()?-5:C.fold(c)===C.fold(query)?-4:offlineList(c).length?-1:!B.titles[c]?2:!B.web[c]?1:0
    return rank(a)-rank(b)||bibleName(a).localeCompare(bibleName(b))
  })
  $('options').innerHTML=`<div class="option-grid">${sorted.slice(0,count).map(id=>{
    const [own,eng]=bibleInfo(id)
    const size=B.titles[id]?.filter(Boolean).length||0
    return button('pickBible',`<bdi dir="auto">${esc(own)}</bdi><small dir="ltr">${esc(eng)} · ${esc(id)} · ${size}/66</small>${offlineList(id).length?`<small class="in-book">${icon('book')} ${text('offline')}</small>`:''}`,'option'+(id===BI()?' selected':''),`data-id="${attr(id)}"`)
  }).join('')||text('empty')}</div>${sorted.length>count?button('bibleMore',text('more')+' · '+(sorted.length-count),'button outline',`data-count="${count+120}"`):''}`
}
function pickBible(id) {
  S.selectedText=''
  S.bible=id
  store('bible',id)
  const back=S.bibleFrom
  hideModal()
  render(false)
  if (back==='verse') {
    if (S.view==='first' && S.id) {
      S.id=id
      try {history.replaceState(null,'','#'+S.lang+'/'+pictureRoute(S.picture,id))} catch {}
      render(false)
    }
    openVerse(S.verse)
  }
  else if (S.view==='first' || back==='first') go(pictureRoute(S.view==='first'?S.picture:1,id))
  else if (S.view!=='bible') go('bible')
}
/* CREDO_REVIEW */
/* CREDO_GROUP */
function sourcePage() {
  const stats = M[S.lang].stats
  const p=B.provenance
  return `<section class="wrap essay sources-page">
    ${title('about',text('sources'),reading(['intro','testAsk'],'lead'))}
    ${notice(lines('scope','limit','faith'))}
    <div class="chapter"><h2>${text('translationScope')}</h2>
      ${languageNotice(true)}
      ${resultCards([['premises',stats.p+'/144'],['claims',stats.q+'/49'],['caseTitle',stats.c+'/265']])}
      <p>${native(S.lang)} · ${text('fieldCount')} · ${numeral(stats.count+' / '+stats.total)}</p>
      ${lines('sourceBible','originals','checkDetail')}
      <div class="row">${button('language',icon('world')+text('choose'),'button solid')}${button('compare',icon('compare')+text('compare'),'button outline')}</div>
      ${reading('helpText')}${reading('reviewTip')}${nextLink('review','suggest')}
      ${localBox(local('translate',text('helpTranslate'))+local('languages',text('languageIndex')))}
    </div>
    <div class="chapter"><h2>${text('proofCode')}</h2>
      ${reading(['checkIntro','leanHint'])}
      ${localBox(local('study',text('basis'))+local('original',text('original'))+local('pdf','PDF · 中文')+local('progress',text('overview')))}
      <h3>Lean 4.14.0</h3>
      ${reading('proofHint')}
      <pre dir="ltr">python 公理定本144/audit.py --quick\npython 公理定本144/audit.py --whole\npython credo/build.py --check</pre>
      ${localBox(local('source','Edition144.lean')+local('proof','proof.log')+local('verify','audit.py')+local('test',text('recheck')))}
      ${localBox(local('technical',text('technical'))+local('csvP',text('premises')+' · CSV')+local('csvQ',text('claims')+' · CSV'))}
      ${reading('sourceHint')}
    </div>
    <div class="chapter"><h2>${text('series')}</h2>
      ${reading('historyHint')}
      ${VOLUMES.map((v,i)=>`<div class="source-line">${to('books/'+(i+1),numeral(i+1)+' '+text(VOL_NAMES[i]),'underlined')}
        <span>${local(v,'中文')} ${local('pdf'+(i+1),'PDF')}</span></div>`).join('')}
      ${localBox(local('guide',text('guide'))+local('desk',text('proofCode'))+local('legacy',text('overview')))}
    </div>
    <div class="chapter"><h2>${text('credits')}</h2>
      ${lines('localNotice','privacy','external')}
      <p>${numeral(p.bookNameSets)} · ${text('bookNames')} · ${numeral(p.bookNames)}</p>
      ${reading('titlesHint')}
      <div class="source-links">
      ${external('https://github.com/openbibleinfo/Bible-Passage-Reference-Parser-Languages/tree/'+p.revision,'OpenBible.info · Bible Passage Reference Parser Languages')}
      ${external('https://ebible.org/Scriptures/','eBible.org · '+p.links)}
      ${external('https://www.bible.com/languages','YouVersion · '+p.languageDirectories)}
      </div>${details('MIT · OpenBible.info',`<pre dir="ltr" lang="en">${esc(B.credit)}</pre>`)}
      ${details('Noto · SIL Open Font License 1.1',`<pre dir="ltr" lang="en">${esc(B.fontCredit)}</pre>`)}
      ${links([['bible','myBible'],['study','guide']])}
    </div>
    ${discussion()}</section>`
}
function modal(kind, heading, content) {
  S.modal=kind
  const d=$('dialog')
  d.className='modal '+kind
  d.innerHTML=`<div class="dialog-head"><h2 id="dialog-title">${heading}</h2>
    ${button('close',icon('close'),'plain',actionTitle('close'))}</div><div class="dialog-body">${content}</div>`
  if (!d.open) d.showModal()
  d.scrollTop=0
}
function hideModal() {
  S.modal=''
  if ($('dialog').open) $('dialog').close()
}
function showLanguages(compare=false) {
  const kind=compare?'compare':'language'
  modal(kind,text(compare?'readAlong':'choose'),`
    ${search('findLang','','language-find')}
    <div class="pick-row spread"><span id="nlang"></span>
     ${compare?button('clearCompare',icon('close')+text('close'),'underlined'):button('compare',icon('compare')+text('compare'),'underlined')}
    </div>
    <div id="options" class="options"></div>
    <div class="helper">${text('shareHint')} ${to('sources',text('translationScope'),'underlined')}</div>`)
  langChoices('')
  $('language-find').focus()
}
function langChoices(query) {
  const selected=S.modal==='compare'?S.other:S.lang
  const result=langs.filter(id=>{
    if (S.modal==='compare' && id===S.lang) return false
    const m=M[id]
    return !query || match([id,m.en,m.native,m.zh,m.iso,...m.aliases].join(' '),query)
  })
  if (query) result.sort((a,b)=>{
    const rank=id=>[id,M[id].en,M[id].native,M[id].iso].some(v=>C.fold(v)===C.fold(query)) ? -1 : 0
    return rank(a)-rank(b)
  })
  $('nlang').textContent=raw('language')+' · '+result.length
  $('options').innerHTML=`<div class="option-grid">${result.map(id=>{
    const {en,stats}=M[id]
    const coverage=stats.count+'/'+stats.total
    return button('pickLanguage',`<span>${native(id)}${id===selected?icon('check'):''}</span>
       <small dir="ltr">${esc(en)} · ${id} · ${coverage}</small>`,'option'+(id===selected?' selected':''),`data-id="${id}"`)
  }).join('')||text('empty')}</div>`
}
function menu() {
  modal('menu',text('menu'),Object.entries(namedRoutes).map(([k,label])=>to(k,text(label)+icon('arrow'),'menu-item')).join('')+
    button('language',text('choose')+icon('world'),'menu-item')+button('compare',text('compare')+icon('compare'),'menu-item')+
    button('display',text('display')+icon('settings'),'menu-item'))
}
function display() {
  modal('display',text('display'),`
    <div class="spread sizes"><strong>${text('textSize')}</strong><div class="row">
    ${button('smaller',icon('minus'),'plain','aria-label="A −"')}
    ${button('defaultSize',numeral(S.size+'%'),'underlined',actionTitle('defaultSize'))}
    ${button('larger',icon('plus'),'plain','aria-label="A +"')}</div></div>
    ${button('compare',text('compare')+(O?' · '+native(S.other):'')+icon('compare'),'menu-item')}
    ${button('bibleSelect',text('languageOfBible')+' · <bdi>'+esc(bibleName(BI()))+'</bdi>'+icon('book'),'menu-item')}
    ${button('print',text('paper')+icon('print'),'menu-item')}
    ${'speechSynthesis' in window?button('listen',text(S.reading?'stop':'listen')+icon(S.reading?'stop':'play'),'menu-item'):''}
    ${button('save',text('offlineCopy')+icon('download'),'menu-item')}
    ${reading('downloadHint','muted')}
    ${button('copy',text('copyLink')+icon('link'),'menu-item')}
    <p class="muted">${esc(currentPath().join('/'))}</p>${reading('shareCode','muted')}`)
}
function stopVoice() {
  if (S.reading && window.speechSynthesis) {
    S.reading=false
    window.speechSynthesis.cancel()
  }
}
function listen() {
  hideModal()
  if (S.reading) {stopVoice();return}
  const synth=window.speechSynthesis
  const available=synth.getVoices().filter(v=>v.localService)
  const choose=available.find(v=>v.lang.toLowerCase()===S.lang.toLowerCase()) ||
    available.find(v=>C.localeFor([v.lang],M)===S.lang && v.lang.split('-')[0]===S.lang.split('-')[0])
  if (!choose) {toast(raw('noVoice'));return}
  const sections=[...$('main').querySelectorAll('h1,h2,h3,.passage>p:not(.other)')].filter(x=>!x.closest('details:not([open])')&&!x.querySelector('.english')).map(p=>p.textContent).filter(Boolean)
  const token=S.updated
  S.reading=true
  const next=()=>{
    if (!S.reading||token!==S.updated||!sections.length) {S.reading=false;return}
    const speak=new SpeechSynthesisUtterance(sections.shift())
    speak.lang=choose.lang
    speak.voice=choose
    speak.onend=next
    speak.onerror=()=>{S.reading=false}
    synth.speak(speak)
  }
  next()
}
async function saveOffline() {
  // Carry the requested published Bible. Never copy user files, form values or search history.
  const ids=new Set(['en','zh-Hans',S.lang,S.other].filter(Boolean))
  const packs=new Map()
  const token=S.updated, alternate=S.other
  const includeBibles=new Set([...ids].flatMap(id=>bibleCodes(M[id])).map(k=>k==='zho_tw'?'cmn':k))
  const firstText=matchingLocal()
  const firstBible=B.offline[S.selectedText]?.language || bibleOverride() || ''
  const firstRoute=S.view==='first' ? pictureRoute(S.picture,firstBible) : ''
  if (firstBible) includeBibles.add(firstBible)
  if (firstText) includeBibles.add(B.offline[firstText].language)
  const offline=Object.fromEntries(offBibles.filter(([,info])=>includeBibles.has(info.language)))
  const requested=Array.from(ids,id=>'pages-'+id).concat(Object.keys(offline).map(id=>'verses-'+id))
  for (const key of requested) {
    const element=$(key)
    if (!element?.dataset.sha256) continue
    try {packs.set(key,await readPack(element))}
    catch {
      toast(key.startsWith('pages-')?missingBook(key.slice(6)):raw('noVerse')+' · credo/packs/'+key+'.js')
      return
    }
    if (S.updated!==token || S.other!==alternate || matchingLocal()!==firstText ||
        (B.offline[S.selectedText]?.language || bibleOverride() || '')!==firstBible) return
  }
  const copy=document.documentElement.cloneNode(false)
  const head=document.head.cloneNode(true)
  head.querySelectorAll('script[src]').forEach(item=>item.remove())
  const policy=head.querySelector('meta[http-equiv="Content-Security-Policy"]')
  policy.content=policy.content.replace("script-src 'unsafe-inline' 'self'","script-src 'unsafe-inline'")
  const body=document.body.cloneNode(false)
  head.querySelector('title').textContent='Credo'
  copy.append(head,body)
  // Copy only the selected translations. A full reader can contain hundreds
  // of large language packs. Skip the current view and any live form values.
  for (const child of document.body.children) {
    const target=/^(?:pack|pages)-(.+)$/.exec(child.id)
    if (target && !ids.has(target[1])) continue
    if (child.id.startsWith('verses-') && !Object.hasOwn(offline,child.id.slice(7))) continue
    const shell=['header','main','footer','dialog','toast','catalog','edition','bibles'].includes(child.id)
    const replica=child.cloneNode(!shell)
    if (packs.has(child.id)) {
      delete replica.dataset.sha256
      replica.textContent=packs.get(child.id)
    }
    body.append(replica)
  }
  copy.lang=S.lang
  copy.dir=M[S.lang].rtl?'rtl':'ltr'
  copy.removeAttribute('style')
  const part=id=>copy.querySelector('#'+id)
  part('main').removeAttribute('data-ready')
  part('dialog').removeAttribute('open')
  part('toast').hidden=true
  const meta=Object.fromEntries(langs.filter(id=>ids.has(id)).map(id=>[id,M[id]]))
  part('catalog').textContent=JSON.stringify(meta).replaceAll('<','\\u003c')
  part('bibles').textContent=JSON.stringify({...B,offline}).replaceAll('<','\\u003c')
  part('edition').textContent=JSON.stringify({...D,standalone:true,first:S.lang,firstOther:S.other,firstBible,firstText,firstRoute}).replaceAll('<','\\u003c')
  const file=new Blob(['<!doctype html>\n',copy.outerHTML],{type:'text/html;charset=utf-8'})
  const url=URL.createObjectURL(file)
  const a=document.createElement('a')
  a.href=url
  a.download='Credo-'+S.lang+'.html'
  a.click()
  setTimeout(()=>URL.revokeObjectURL(url),8000)
  hideModal()
}
function chooseTextSize(n) {
  S.size=Math.max(90,Math.min(145,n))
  document.documentElement.style.setProperty('--scale',S.size/100)
  store('size',S.size)
}
async function selectLocale(id) {
  if (!M[id]) return
  if (S.modal==='compare') {
    if (S.view==='page') await openVolumes(S.lang,id)
    O=await loadLocale(id)
    S.other=id
    store('other',id)
    hideModal()
    render(false)
  } else {
    hideModal()
    if (id!==S.lang) {
      if (S.other===id) {S.other=S.lang;O=L;store('other',S.other)}
      S.switching=true
      location.hash=id+'/'+readerRoute()
    }
  }
}
function go(path) {
  const route=S.lang+'/'+path
  if (currentPath().join('/')===route) render(true)
  else location.hash=route
}
function scrollToId(id) {
  const el=$(id)
  if (!el) return
  el.scrollIntoView({block:'start',behavior:window.matchMedia('(prefers-reduced-motion: reduce)').matches?'auto':'smooth'})
}
function refocus(id) {
  const el=$(id)
  if (el) el.focus({preventScroll:true})
}
function clearList() {
  S.query[S.view]=''
  S.filter[S.view]='all'
  if (S.view!=='bible') S.translated[S.view]=false
  if (S.view==='c') S.status='all'
  render(false)
  refocus('query')
}
function switchTrial(ids) {
  S.inputs=new Set(ids)
  if (S.view==='trial') syncTrial()
  else go('trial')
}
function updateResults() {
  $('results').innerHTML=S.view==='bible'?bibleResults():listItems(S.view)
}
function render(top=true) {
  stopVoice()
  const view=S.view
  const id=S.id
  document.documentElement.lang=S.lang
  document.documentElement.dir=M[S.lang].rtl?'rtl':'ltr'
  document.documentElement.dataset.script=M[S.lang].script
  document.documentElement.dataset.view=view
  document.title='Credo · '+(id&&['q','c','p'].includes(view)?id+' · ':'')+raw(namedRoutes[view])
  header()
  const start = new Map([['home',home],['first',firstLesson],['study',study],['title',titles],['trial',trial],['books',books],['page',volumePage],['sources',sourcePage],['bible',biblePage],['review',review]])
  const tables={p:PP,q:QQ,c:CC}
  if (start.has(view)) $('main').innerHTML=start.get(view)()
  else if (tables[view].has(id)) $('main').innerHTML=({c:question,p:assumption,q:claim})[view](tables[view].get(id))
  else $('main').innerHTML=catalogue(view)
  if (view==='title') syncTitle()
  if (view==='first') displayPictureBible()
  if ($('query')) $('query').value=S.query[view]||''
  fitHeading()
  if (top) { window.scrollTo(0,0);refocus('main') }
  $('main').setAttribute('data-ready',S.lang+'/'+readerRoute())
}
function fitHeading() {
  const h=document.querySelector('.hero h1')
  if (!h) return
  h.style.fontSize=''
  const style=getComputedStyle(h)
  const size=parseFloat(style.fontSize)
  const measure=document.createElement('canvas').getContext('2d')
  measure.font=[style.fontWeight,style.fontSize,style.fontFamily].join(' ')
  const words=h.textContent.trim().split(/\s+/)
  if (!['Hani','Hans','Hant','Jpan','Laoo','Khmr','Thai','Mymr','Tibt'].includes(M[S.lang].script)) {
    const longest=Math.max(...words.map(w=>measure.measureText(w).width))
    const room=h.parentElement.clientWidth-6
    if (longest>room) h.style.fontSize=Math.max(24,Math.floor(size*room/longest))+'px'
  }
}
window.addEventListener('resize',fitHeading)
document.fonts?.addEventListener('loadingdone',fitHeading)
async function navigate(first=false) {
  const token=++S.updated
  const [requested,section,item,part]=first&&!location.hash&&D.firstRoute ?
    [D.first,...D.firstRoute.split('/')] : currentPath()
  const chosen=M[requested] && Object.hasOwn(M,requested)?requested:(D.first||initial)
  const view=Object.hasOwn(namedRoutes,section)?section:'home'
  const id=view==='first' ? (BINDEX.includes(item)?item:'') : view==='page' ? (item && /^[1-5](?:-\d{1,3})?$/.test(item)?item:'') :
      view==='review' ? (item && /^(?:[1-5]-\d{1,3}|group|lesson[1-5])$/.test(item)?item:'') : item && /^[A-Z]?\d{1,3}$/.test(item)?item:''
  hideModal()
  let result
  try {result=await loadLocale(chosen)} catch(err) {
    console.warn(err.message)
    result=E
    toast('Open LANGUAGES.md or try a recent browser.')
  }
  if (S.updated!==token) return
  const chosenLang=(result===E?'en':chosen)
  if (first) {
    const alt=prefOr('other',D.firstOther)
    if (alt && alt!==chosenLang && Object.hasOwn(M,alt)) {
      try {O=await loadLocale(alt);S.other=alt} catch {}
    }
  }
  if (S.updated!==token) return
  if (chosenLang===S.other) {S.other='';O=null;store('other','')}
  if (view==='page'||view==='review') await openVolumes(chosenLang,S.other)
  if (S.updated!==token) return
  if (chosenLang!==S.lang) {reviewTarget='';reviewPage=0}
  if (view==='review' && (S.view!=='review'||S.id!==id)) {
    reviewPage=0
    reviewQuery=id&&!lessonFilter(id)?'@'+id:''
    reviewFilter=lessonFilter(id)?id:id?'volumes':'all'
  }
  if (view==='first' && id && bibleOverride()!==id && B.offline[S.selectedText]?.language!==id) S.selectedText=''
  S.lang=chosenLang;S.view=view;S.id=id;L=result
  const picture=id?part:item
  S.picture=view==='first' && /^[2-5]$/.test(picture)?Number(picture):1
  store('lang',S.lang)
  const correct='#'+S.lang+'/'+readerRoute()
  if (location.hash!==correct) {
    try {history.replaceState(null,'',correct)} catch {}
  }
  render(!S.switching)
  S.switching=false
}
async function click(e) {
  const a=e.target.closest('a')
  if (a && a.id==='skip') {e.preventDefault();refocus('main');return}
  if (a && a.getAttribute('href')?.startsWith('#')) {
    hideModal()
    if (location.hash===a.hash) {e.preventDefault();render(true)}
    return
  }
  const b=e.target.closest('button[data-act]')
  if (!b) return
  const act=b.dataset.act, id=b.dataset.id
  if (['reviewClear','reviewPrev','reviewNext','reviewReset','beginProposal','saveProposal'].includes(act)) return editClick(act,id)
  switch (act) {
    case 'groupRows':groupRows(id);break
    case 'groupDownload':await downloadGroupProof(b);break
    case 'menu': menu();break
    case 'close': hideModal();break
    case 'top': window.scrollTo(0,0);refocus('main');break
    case 'display': display();break
    case 'language': showLanguages();break
    case 'compare': showLanguages(true);break
    case 'clearCompare': O=null;S.other='';store('other','');hideModal();render(false);break
    case 'pickLanguage': await selectLocale(id);break
    case 'pickBible': pickBible(id);break
    case 'bibleSelect': showBibleChoices(b.dataset.return||'');break
    case 'autoBible': pickBible('');break
    case 'bibleMore': bibleChoices($('language-find').value,Number(b.dataset.count));break
    case 'verse': openVerse(b.dataset.ref);break
    case 'myFile': localFilePane(b.dataset.return);break
    case 'backVerse': openVerse(S.verse);break
    case 'clearFile': S.file.clear();render(false);localFilePane(b.dataset.return);break
    case 'byBook': S.filter.bible=id;S.query.bible='';render(false);scrollToId('book-controls');break
    case 'print': hideModal();window.print();break
    case 'save':
      b.disabled=true
      try {await saveOffline()} finally {b.disabled=false}
      break
    case 'copy':
      try {await navigator.clipboard.writeText(location.href);toast(raw('copyDone'))}
      catch {modal('address',text('address'),`<textarea readonly dir="ltr" id="address">${esc(location.href)}</textarea>${reading('shareCode')}`);$('address').select()}
      break
    case 'listen':listen();break
    case 'larger':case 'smaller':case 'defaultSize':
      chooseTextSize(act==='defaultSize'?100:S.size+(act==='larger'?10:-10));display()
      $('dialog').querySelector('[data-act="'+act+'"]').focus();break
    case 'clearSearch':clearList();break
    case 'love':S.love=!S.love;$('love-layout').innerHTML=homeResult();refocus('love-toggle');break
    case 'loveTrial':switchTrial(extras.filter(k=>S.love||k!=='L03'));break
    case 'jumpLove':refocus('love');scrollToId('love');break
    case 'swap':S.same=!S.same;$('same-scene').innerHTML=sameScene();refocus('swap');break
    case 'bookToggle':
      S[b.dataset.key]=!S[b.dataset.key]
      if (S.view==='first') updatePicture()
      else $('book-activity').innerHTML=bookActivity(Number(S.id))
      refocus(b.id);break
    case 'only':
      switchTrial(QQ.get(id).need)
      if (S.view==='trial') {scrollToId('trial-result');refocus('trial-l03')}
      break
    case 'drop':switchTrial(extras.filter(k=>k!==id));break
    case 'sameOnly':switchTrial(D.routes.same);break
    case 'all':switchTrial(extras);break
    case 'none':switchTrial([]);break
    case 'backL03':if (S.inputs.has('L03')) S.inputs.delete('L03');else S.inputs.add('L03')
      syncTrial();break
    case 'preset':S.title=new Set(D.routes[id] || (id==='none'?[]:allTitle));syncTitle();break
    case 'caseReset':
      S.answers.set(S.id,(1<<CC.get(S.id).ps.length)-1)
      document.querySelectorAll('[data-change="assumption"]').forEach(el=>el.checked=true)
      $('case-result').innerHTML=caseResult(CC.get(S.id));break
  }
}
function input(e) {
  const el=e.target
  if (el.id==='draft-name') {groupSettings().name=el.value;return}
  if (el.dataset.propose) return suggestText(el)
  if (el.id==='volume-query') {$('volume-list').innerHTML=volumeMatches(Number(S.id.split('-')[0]),el.value);return}
  if (el.id==='review-query') {reviewQuery=el.value;reviewPage=0;refreshRows();return}
  if (el.id==='query') {
    S.query[S.view]=el.value
    updateResults()
  } else if (el.id==='language-find') {
    if (S.modal==='bible') bibleChoices(el.value)
    else langChoices(el.value)
  }
}
async function change(e) {
  const el=e.target
  if (el.id==='draft-dir') {groupSettings().rtl=el.value==='rtl';return}
  if (el.id==='draft-version') {groupSettings().bible=el.value;return}
  const role=el.dataset.change
  switch (role) {
    case 'jumpPage':go('page/'+S.id.split('-')[0]+'-'+el.value);break
    case 'proposal':await openProposal(el);break
    case 'reviewFilter':
      reviewFilter=el.value;reviewPage=0
      if (lessonFilter(reviewFilter)) document.querySelector('.group-copy').open=true
      refreshRows()
      break
    case 'file':await importFiles(el);if (S.view==='bible') render(false);else if (S.view==='first') displayPictureBible();break
    case 'group':S.filter[S.view]=el.value;updateResults();break
    case 'status':S.status=el.value;updateResults();break
    case 'translated':S.translated[S.view]=el.checked;updateResults();break
    case 'passageVersion':
      S.selectedText=el.value
      if (S.view==='first' && el.value && BI()!==B.offline[el.value].language) {
        S.id=B.offline[el.value].language
        try {history.replaceState(null,'','#'+S.lang+'/'+readerRoute())} catch {}
        render(false)
        openVerse(S.verse)
        $('passage-version').focus({preventScroll:true})
        break
      }
      displayBible(el.value,S.verse)
      if (S.view==='first') displayPictureBible()
      break
    case 'edition':
      store('edition-'+el.dataset.code,el.value)
      $('versions').innerHTML=bibleVersion(S.verse)
      $('versions').querySelector('select')?.focus();break
    case 'assumption': {
      const bit=1<<Number(el.dataset.id)
      const was=S.answers.get(S.id)
      S.answers.set(S.id,el.checked?(was|bit):(was&~bit))
      $('case-result').innerHTML=caseResult(CC.get(S.id))
      break
    }
    case 'inputs':case 'title':
      if (el.checked) S[role].add(el.value);else S[role].delete(el.value)
      if (role==='title') syncTitle();else syncTrial()
      break
    case 'testimony':
      S.testimony=el.checked
      if (S.view==='first') updatePicture()
      else $('book-activity').innerHTML=bookActivity(5)
      refocus('testimony');break
  }
}
document.addEventListener('click',click)
document.addEventListener('input',input)
document.addEventListener('change',change)
document.addEventListener('keydown',e=>{
  if (e.key==='Escape') stopVoice()
  if (e.key==='Enter' && e.target.id==='language-find') {
    e.preventDefault()
    $('options').querySelector('.option')?.click()
  }
})
$('dialog').addEventListener('click',e=>{
  if (e.target!==$('dialog')) return
  const r=e.target.getBoundingClientRect()
  if (e.clientX<r.left||e.clientX>r.right||e.clientY<r.top||e.clientY>r.bottom) hideModal()
})
window.addEventListener('hashchange',()=>navigate())
if ('scrollRestoration' in history) history.scrollRestoration='manual'
chooseTextSize(S.size)
navigate(true)
})()
