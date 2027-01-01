/* Loaded inside the reader's closure. A proposal is never a published translation. */
const proposals = new Map()
let reviewTarget='',reviewPage=0,reviewFilter='all',reviewQuery=''
const batchSize=12
const validatingCode = s => /^[a-z]{2,3}(?:-[A-Z][a-z]{3})?(?:-[A-Z]{2})?$/.test(s)
function proposalLanguage() {
  return reviewTarget || S.lang
}
function savedText(key) {
  return reviewTarget ? '' : reviewValue(key,S.lang)
}
function reviewKeys() {return KEYS.concat(shelf.keys)}
function reviewValue(key,lang) {
  if (shelf.lookup.has(key)) return bookCache.get(lang)?.[shelf.lookup.get(key)] || ''
  const data=lang==='en' ? E : lang==='zh-Hans' ? Z : L
  return data[key] || ''
}
function currentSuggestions() {
  const lang=proposalLanguage()
  if (!proposals.has(lang)) proposals.set(lang,new Map())
  return proposals.get(lang)
}
function normalizeProposal(s) {
  return s.replace(/[\r\n\t]+/g,' ').trim().normalize('NFC')
}
function reviewGroup(key) {
  if (key.startsWith('v.')) return 'volumes'
  if (/^[pn](?:A0|[A-Z]?\d{2,3})$/.test(key)) return 'premises'
  if (/^[qar]\d{2}$/.test(key)) return 'claims'
  if (/^(?:[cds][A-Z]\d{2}|[tu][A-Z]\d{3})$/.test(key)) return 'caseTitle'
  return 'guide'
}
function itemRoute(key) {
  const group=reviewGroup(key)
  if (group==='volumes') {
    const pages=shelf.locations.get(shelf.lookup.get(key))||[]
    return pages.length?'page/'+(pages.includes(S.id)?S.id:pages[0]):''
  }
  if (group==='premises') return 'p/'+key.slice(1)
  if (group==='claims') return 'q/'+key.slice(1)
  if (group==='caseTitle') return 'c/'+key.slice(1,4)
  return ''
}
function review() {
  const saved=currentSuggestions()
  const language=proposalLanguage()
  const label=reviewTarget ? code(language) : native(S.lang)
  const fields=['all','guide','premises','claims','caseTitle','volumes','EN','suggest']
  return `<section class="wrap check-text">
    ${title('helpTranslate',text('suggest')+' · '+label,lines('helpText','reviewTip'))}
    <div class="spread write-bar">
      <div class="row">
        ${button('saveProposal',icon('download')+text('export')+' · JSON <bdi dir="ltr" id="edits-count">'+saved.size+'</bdi>','button solid','id="proposal-button"'+(saved.size?'':' disabled'))}
        <label class="file-picker">${text('chooseFile')} · JSON<input id="open-proposal" type="file" data-change="proposal" accept=".json,application/json"></label>
      </div>
      ${button('language',icon('world')+native(S.lang),'button outline')}
    </div>
    <div class="draft-help">${text('tabNotice')}</div>
    ${details('+ '+text('newLanguage'),`<div class="row">
     <label dir="ltr">BCP 47 · <input id="new-language" class="field" value="${attr(reviewTarget)}" maxlength="12" autocapitalize="off" spellcheck="false" placeholder="e.g. tpi"></label>
     ${button('beginProposal',text('apply'),'button outline')} <span id="code-note" role="status"></span>
    </div>`)}
    ${proofCopyPanel()}
    <div class="controls" id="review-controls">${search('search',reviewQuery,'review-query')}
      <select id="review-filter" aria-label="${attr(raw('translation'))}" data-change="reviewFilter">
      ${fields.map(k=>option(k,k==='EN'?'EN · '+raw('partial'):raw(k),reviewFilter)).join('')}
      <optgroup label="${attr(raw('readTogether'))}">${groupFilters()}</optgroup></select>
      ${button('reviewClear',icon('reset'),'plain',actionTitle('again'))}
    </div>
    <div id="review-rows" tabindex="-1">${reviewRows()}</div>
  </section>`
}
function reviewRows() {
  const saved=currentSuggestions()
  const query=C.fold(reviewQuery)
  const inBook=/^@[1-5]-\d{1,3}$/.test(reviewQuery.trim())?reviewQuery.trim().slice(1):''
  const group=lessonFilter(reviewFilter)
  const keys=(group||reviewKeys()).filter(k=>{
    if (reviewFilter==='EN' && savedText(k)) return false
    if (reviewFilter==='suggest' && !saved.has(k)) return false
    if (!group && !['all','EN','suggest'].includes(reviewFilter) && reviewFilter!==reviewGroup(k)) return false
    if (inBook) return shelf.locations.get(shelf.lookup.get(k))?.includes(inBook)
    return !query || match([k,reviewValue(k,'en'),reviewValue(k,'zh-Hans'),reviewValue(k,S.lang),saved.get(k)||''].join(' '),query)
  })
  const last=Math.max(0,Math.ceil(keys.length/batchSize)-1)
  reviewPage=Math.max(0,Math.min(last,reviewPage))
  const start=reviewPage*batchSize
  const end=Math.min(keys.length,start+batchSize)
  const controls=`<div class="spread review-navigation">
    ${button('reviewPrev',text('previous'),'button outline',reviewPage?'':'disabled')}
    ${numeral(keys.length?(start+1)+'–'+end+' / '+keys.length:'0')}
    ${button('reviewNext',text('next'),'button outline',reviewPage<last?'':'disabled')}
    </div>`
  return !keys.length?reading('empty'):controls+keys.slice(start,end).map(key=>{
    const route=itemRoute(key)
    const current=savedText(key)
    const pending=saved.get(key) || current
    const noEntry=!current && !reviewTarget
    const ref=key.startsWith('v.')?numeral(route.slice(5))+' '+code(key):code(key)
    const context=route ? to(route,ref+icon('arrow'),'underlined') : ref
    return `<article class="proofread" data-dirty="${saved.has(key)}">
      <div class="spread">${context}${button('reviewReset',icon('reset')+text('restoreText'),'underlined',`data-id="${key}"`)}</div>
      <div class="originals">
        ${reviewTarget && !['zh-Hans','en'].includes(S.lang) && reviewValue(key,S.lang)?
          `<div class="local-original" lang="${S.lang}" dir="${M[S.lang].rtl?'rtl':'ltr'}"><b>${native(S.lang)}</b><p>${esc(reviewValue(key,S.lang))}</p></div>`:''}
        <div lang="zh-Hans" dir="ltr"><b>简体中文</b><p>${esc(reviewValue(key,'zh-Hans'))}</p></div>
        <div lang="en" dir="ltr"><b>English</b><p>${esc(reviewValue(key,'en'))}</p></div>
      </div>
      <label><strong>${code(proposalLanguage())} · ${text('translation')} ${noEntry?'<small class="en">EN</small>':''}</strong>
      <textarea rows="3" dir="auto" lang="${proposalLanguage()}" data-propose="${key}" maxlength="${key.startsWith('v.')?1699:2400}" spellcheck="false">${esc(pending)}</textarea></label>
    </article>`
  }).join('')+controls
}
function refreshRows(top=false) {
  $('review-rows').innerHTML=reviewRows()
  updateEditCount()
  if (top) {scrollToId('review-controls');refocus('review-rows')}
}
function updateEditCount() {
  const n=currentSuggestions().size
  $('edits-count').textContent=n
  $('proposal-button').disabled=!n
  const used=groupEdits().length
  $('draft-count').textContent=used+' / '+groupKeys.length
  $('draft-button').disabled=!used
  for (const choice of document.querySelectorAll('.draft-lessons button'))
    choice.setAttribute('aria-pressed',String(choice.dataset.id===reviewFilter))
}
function suggestText(el) {
  const key=el.dataset.propose
  if (!Object.hasOwn(E,key) && !shelf.lookup.has(key)) return
  const s=normalizeProposal(el.value)
  const saved=currentSuggestions()
  if (s && s!==savedText(key)) saved.set(key,s)
  else saved.delete(key)
  el.closest('.proofread').dataset.dirty=String(saved.has(key))
  updateEditCount()
}
function editClick(act,id) {
  switch (act) {
    case 'reviewClear':reviewPage=0;reviewQuery='';reviewFilter='all';render(false);break
    case 'reviewPrev':reviewPage--;refreshRows(true);break
    case 'reviewNext':reviewPage++;refreshRows(true);break
    case 'reviewReset':
      currentSuggestions().delete(id);refreshRows();break
    case 'beginProposal': {
      const lang=$('new-language').value.trim()
      if (lang && !validatingCode(lang)) {$('code-note').textContent='BCP 47 · fr / pt-BR / sr-Latn';return}
      reviewPage=0;reviewQuery=''
      if (!lessonFilter(reviewFilter)) reviewFilter='all'
      if (lang && Object.hasOwn(M,lang)) {
        reviewTarget=''
        if (lang!==S.lang) {location.hash=lang+'/review';return}
      } else reviewTarget=lang
      render(false);break
    }
    case 'saveProposal': {
      const lang=proposalLanguage(), saved=currentSuggestions()
      if (!saved.size) return
      const changes=reviewKeys().filter(k=>saved.has(k)).map(key=>({
        key,en:reviewValue(key,'en'),zh:reviewValue(key,'zh-Hans'),prior:savedText(key),text:saved.get(key)
      }))
      const content=JSON.stringify({schema:'credo-proposal-1',lang,changes},null,2)+'\n'
      const url=URL.createObjectURL(new Blob([content],{type:'application/json;charset=utf-8'}))
      const a=document.createElement('a')
      a.href=url;a.download='Credo-'+lang+'-proposal.json';a.click()
      setTimeout(()=>URL.revokeObjectURL(url),8000)
      break
    }
  }
}
async function openProposal(input) {
  const file=input.files?.[0]
  if (!file) return
  try {
    if (file.size>24*1024*1024) throw Error('Size')
    const pack=JSON.parse(await file.text())
    if (pack.schema!=='credo-proposal-1' || !validatingCode(pack.lang) || !Array.isArray(pack.changes) ||
       !pack.changes.length || pack.changes.length>reviewKeys().length) throw Error('Format')
    if (pack.lang!==proposalLanguage()) {toast(raw('language')+' · '+pack.lang);return}
    const saved=currentSuggestions()
    const rows=new Map()
    for(const r of pack.changes) {
      if ((!Object.hasOwn(E,r.key)&&!shelf.lookup.has(r.key)) || rows.has(r.key) || r.en!==reviewValue(r.key,'en') || r.zh!==reviewValue(r.key,'zh-Hans') || r.prior!==savedText(r.key)
          || typeof r.text!=='string' || !r.text.trim() || r.text.length>(shelf.lookup.has(r.key)?1699:2400) || (saved.has(r.key)&&saved.get(r.key)!==r.text))
        throw Error('Conflict')
      rows.set(r.key,normalizeProposal(r.text))
    }
    for (const [k,v] of rows) saved.set(k,v)
    if (S.view==='review') {
      reviewPage=0;reviewFilter='suggest';reviewQuery=''
      render(false)
    }
    toast(raw('suggest')+' · '+rows.size)
  } catch {toast('JSON · '+raw('check')+' · '+raw('original'))}
  finally {input.value=''}
}
