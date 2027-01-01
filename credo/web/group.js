/* A local proof copy for a group. Only the explicit HTML export uses proposed edits. */
const lessonGroups=D.groupTemplate.groups
const groupKeys=lessonGroups.flat()
const lessonFilter=k=>k==='group' ? groupKeys : /^lesson[1-6]$/.test(k)?lessonGroups[Number(k.slice(6))-1]:null
const groupFilters=()=>['group','lesson1','lesson2','lesson3','lesson4','lesson5','lesson6'].map((k,i)=>
  option(k,(i===0?raw('readTogether'):i===6?raw('menu'):i+' · '+raw(VOL_NAMES[i-1]))+
    ' · '+lessonFilter(k).length,reviewFilter)).join('')
const groupEdits=()=>groupKeys.filter(key=>currentSuggestions().has(key))
const groupSources=offBibles.filter(([,v])=>v.picture.some(Boolean)).sort((a,b)=>
  bibleName(a[1].language).localeCompare(bibleName(b[1].language)))
const groupChoices=new Map()
function groupSettings() {
  const tag=proposalLanguage()
  if (!groupChoices.has(tag)) {
    const script=tag.split('-').find(t=>t.length===4)
    const rtl=M[tag]?.rtl ?? /^(Arab|Hebr|Syrc|Thaa|Nkoo|Adlm|Rohg|Mand)$/.test(script||'')
    const chosen=matchingLocal()
    const bible=B.offline[chosen]?.picture.some(Boolean)?chosen:
      S.lang==='zh-Hans'||!B.offline.engwebp?'source':'engwebp'
    groupChoices.set(tag,{rtl,bible,name:''})
  }
  return groupChoices.get(tag)
}
function proofCopyPanel() {
  const opts=groupSettings()
  const count=groupEdits().length
  const custom=reviewTarget?`<div class="row draft-identity">
    <label><span>${text('language')} · ${code(reviewTarget)}</span>
      <input class="field" id="draft-name" dir="auto" maxlength="72" value="${attr(opts.name)}" placeholder="${attr(reviewTarget)}"></label>
    <label>${text('display')} <select id="draft-dir" dir="ltr">
      ${option('ltr','LTR →',opts.rtl?'rtl':'ltr')}${option('rtl','← RTL',opts.rtl?'rtl':'ltr')}</select></label>
  </div>`:''
  const list=option('source','简体中文 · '+raw('sourceText'),opts.bible)+groupSources.map(([id,v])=>
    option(id,bibleName(v.language)+' · '+v.title+' · '+id,opts.bible)).join('')
  return `<details class="group-copy"${lessonFilter(reviewFilter)?' open':''}>
    <summary>${icon('book')}${text('readTogether')} · ${text('translation')}
      <bdi dir="ltr" id="draft-count">${count} / ${groupKeys.length}</bdi>${icon('down')}</summary>
    <div class="inner">
      <div class="row draft-lessons">
      ${button('groupRows',text('readTogether'),'button outline','data-id="group" aria-pressed="'+(reviewFilter==='group')+'"')}
      ${VOL_NAMES.map((k,i)=>button('groupRows',numeral(i+1),'button outline',
        `data-id="lesson${i+1}" aria-pressed="${reviewFilter==='lesson'+(i+1)}" ${actionTitle(k)}`)).join('')}
      </div>
      ${custom}
      <label class="draft-bible">${text('selectVersion')}<select id="draft-version" dir="auto">${list}</select></label>
      <div class="row">
        ${button('groupDownload',icon('download')+text('export')+' · HTML','button solid',
          'id="draft-button"'+(count?'':' disabled'))}
        <small>${text('review')} ${text('readEn')}</small>
      </div>
    </div></details>`
}
function groupRows(key) {
  if (!lessonFilter(key)) return
  reviewPage=0
  reviewQuery=''
  reviewFilter=key
  $('review-query').value=''
  $('review-filter').value=key
  refreshRows(true)
}
function groupGuide(tag,words,bible) {
  const m=M[tag]
  const pick=key=>words[key]
  const books=[...new Set(D.pictureReadings.flat().map(ref=>ref.slice(0,3)))]
  const bookNames=Object.fromEntries(books.map(k=>[k,studyBook(k,tag)]).filter(([,name])=>name))
  const text=Object.fromEntries(groupKeys.filter(pick).map(k=>[k,pick(k)]))
  return {native:m.native,en:m.en,zh:'',iso:m.iso,script:m.script,rtl:m.rtl,method:m.method,
          aliases:m.aliases,parallelGuide:m.parallelGuide,text,compare:words.compare||'',bookNames,pick:bible}
}
async function groupBible(id) {
  // Never use imported Scripture, form fields or a reviewer's proposed words here.
  const source=id==='source'
  const v=source?{language:'zho',title:'简体中文',rtl:false,writing:'Hans',
    picture:D.pictureReadings.map(list=>list[0])}:B.offline[id]
  if (!v || !v.picture.some(Boolean)) throw Error('Missing reading')
  const rows=source?null:await getVerses(id)
  const readings=v.picture.map(ref=>{
    if (!ref) return null
    const r=C.readRef(ref)
    const name=B.titles[v.language]?.[B.order.indexOf(r.code)] || r.code
    const lines=r.verses.map(k=>source?B.original[k]?.[1]:rows[k])
    if (lines.some(t=>!t)) throw Error('Missing verse')
    return [ref,name,lines]
  })
  const fields=['language','title','writing','rtl','date','copyright','notice','licenseUrl','licenseCode']
  const meta=Object.fromEntries(fields.filter(k=>Object.hasOwn(v,k)).map(k=>[k,v[k]]))
  const edition=B.web[v.language]?.find(e=>e[0]===id)?.slice(0,3)||null
  return {...meta,name:bibleInfo(v.language),edition,readings}
}
async function downloadGroupProof(button) {
  const changed=groupEdits()
  if (!changed.length || button.disabled) return
  const tag=proposalLanguage(),opts=groupSettings(),id=opts.bible
  const draft=tag==='en'?'en-x-draft':tag
  const other=reviewTarget?S.lang:'en'
  const guides={en:groupGuide('en',E,id)}
  if (other!=='en') guides[other]=groupGuide(other,L,id)
  const suggestion=reviewTarget ? {
    native:opts.name.trim()||tag,en:tag,zh:'',iso:tag.split('-')[0],rtl:opts.rtl,
    script:tag.split('-').find(t=>t.length===4)||'Zyyy',aliases:[],bookNames:{},compare:'',pick:id,text:{}
  } : groupGuide(S.lang,L,id)
  suggestion.method='proposal'
  for (const key of changed) suggestion.text[key]=currentSuggestions().get(key)
  guides[draft]=suggestion
  const n=Number(/^lesson([1-5])$/.exec(reviewFilter)?.[1]) ||
    Math.max(1,1+lessonGroups.slice(0,5).findIndex(g=>g.some(k=>changed.includes(k))))
  const first=draft+'+'+other+'/'+pictureRoute(n,id)
  const token=S.updated
  button.disabled=true
  try {
    const version=await groupBible(id)
    if (!button.isConnected || token!==S.updated || tag!==proposalLanguage() || opts.bible!==id) return
    const data={guides,first,versions:{[id]:version},order:B.order,defaults:D.pictureReadings.map(a=>[a[0]]),
                credit:B.credit,fonts:B.fontCredit,books:VOL_NAMES,noncommercial:false,
                proof:{id:draft,count:changed.length,total:groupKeys.length}}
    const template=D.groupTemplate
    const style=document.querySelector('style').cloneNode(true)
    keepFonts(style,data)
    const json=JSON.stringify(data).replaceAll('<','\\u003c').replaceAll('>','\\u003e')
    const file=new Blob([template.start,style.textContent,'\n',template.css,template.center,json,template.end],
      {type:'text/html;charset=utf-8'})
    const link=document.createElement('a')
    const url=URL.createObjectURL(file)
    link.href=url
    link.download='Credo-'+tag+'-'+id+'-draft.html'
    link.click()
    setTimeout(()=>URL.revokeObjectURL(url),8000)
  } catch {
    toast(raw('noVerse')+' · '+id)
  } finally {button.disabled=!groupEdits().length}
}
