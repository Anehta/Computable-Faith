/* Shared HTML helpers for the reader and the illustrated booklet. */
const esc = input => String(input ?? '').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]))
const code = id => `<bdi class="code" dir="ltr">${esc(id)}</bdi>`
const numeral = n => `<bdi dir="ltr" class="numeral">${esc(n)}</bdi>`
const attr = x => esc(x)
const I = {
  brand:'<path d="M3 14 16 19 29 14V29L16 34 3 29Z" stroke="currentColor" fill="none" stroke-width="2"/><path d="M16 19V34M0 18V32L16 38 32 32V18" stroke="currentColor" stroke-width="1.45" fill="none"/><path d="M16 0V16M10 6H22" stroke="#ba8031" stroke-width="3.2"/>',
  world:'<circle cx="12" cy="12" r="9.4"/><path d="M2.7 12h18.6M12 2.6c-5.6 4-5.6 14.8 0 18.8 5.6-4 5.6-14.8 0-18.8Z"/>',
  book:'<path d="M2 5q4-2 10 1.5Q18 3 22 5v14q-4-2-10 1.5Q6 17 2 19Zm10 1.5v14"/>',
  arrow:'<path d="M4 12h16m-7-7 7 7-7 7"/>', prev:'<path d="M20 12H4m7 7-7-7 7-7"/>',
  down:'<path d="m5 9 7 7 7-7"/>', close:'<path d="M5 5l14 14M5 19 19 5"/>',
  compare:'<rect x="2" y="4" width="20" height="16" rx="2"/><path d="M12 4v16M5 10h4m-4 4h3m7-4h4m-4 4h3"/>',
  reading:'<path d="M11 4h2m-5 16H3l5-16 5 16h-2M5 14h6m4-2q5-2 5 1v6m0-3q-6-2-5 2 1 3 5 .2"/>',
  search:'<circle cx="10.5" cy="10.5" r="7.5"/><path d="m16 16 5.5 5.5"/>',
  check:'<path d="m4 12 5 5 11-11"/>', external:'<path d="m10 14 10-10M12 4h8v8M9 5H4v15h15v-5"/>',
  download:'<path d="M4 15v5h16v-5M12 3v12M6 9l6 6 6-6"/>',
  print:'<path d="M7 8V3h10v5M7 17H3V8h18v9h-4M7 13h10v8H7Zm11-2h.1"/>',
  play:'<path d="M6 4v16l14-8Z"/>',stop:'<path d="M5 5h14v14H5z"/>',
  menu:'<path d="M3 6h18M3 12h18M3 18h18"/>',
  cross:'<path d="M12 2v20M5 8h14"/>',lines:'<path d="M5 6h14M5 12h14M5 18h10"/>',
  minus:'<path d="M4 12h16"/>', plus:'<path d="M4 12h16M12 4v16"/>',
  reset:'<path d="M3 4v6h6M3 10a9 9 0 1 1 1 7"/>',
  info:'<circle cx="12" cy="12" r="9.5"/><path d="M12 11v5m0-9v.3"/>',
  lamp:'<path d="M6 18h12l-1-5H7ZM3 21h18M12 13v-2M12 2q-6 6 0 9 6-3 0-9Z"/>',
  shield:'<path d="M12 2 3 6c0 10 4 13 9 16 5-3 9-6 9-16Z"/><path d="m8 12 3 3 5-6"/>',
  link:'<path d="m9 15 6-6M6 11l-2 2a5 5 0 0 0 7 7l2-2M11 6l2-2a5 5 0 0 1 7 7l-2 2"/>',
  settings:'<path d="M3 6h6m4 0h8M3 12h12m4 0h2M3 18h2m4 0h12"/><circle cx="11" cy="6" r="2"/><circle cx="17" cy="12" r="2"/><circle cx="7" cy="18" r="2"/>',
  star:'<path d="M12 1q1 10 11 11-10 1-11 11Q11 13 1 12 11 11 12 1Z" fill="currentColor" stroke="none"/>'
}
const icon = name => `<svg aria-hidden="true" class="icon i-${name}" viewBox="${name==='brand' ? '-2 -1 36 41' : '0 0 24 24'}" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${I[name] || ''}</svg>`
const raw = k => L[k] || E[k] || ''
const text = (k,d=L) => {
  if (d[k]) return esc(d[k])
  if (!E[k]) throw Error('Unknown reading key '+k)
  return `<span class="english" dir="ltr" lang="en"><small class="en">EN</small> ${esc(E[k])}</span>`
}
function secondary(keys,tag='div') {
  const help = !O && M[S.lang]?.parallelGuide
  const other = O || (help ? E : null)
  if (!other || !keys.some(k=>(L[k] || E[k]) !== (other[k] || E[k]))) return ''
  const lang = help ? 'en' : S.other
  const prefix = help ? '<small>↔ English</small> · ' : ''
  return `<${tag} class="other" lang="${lang}" dir="${M[lang].rtl?'rtl':'ltr'}">${prefix}${keys.map(k=>text(k,other)).join(' ')}</${tag}>`
}
function reading(key, cls='') {
  const keys = Array.isArray(key) ? key : [key]
  return `<div class="passage ${cls}"><p>${keys.map(k=>text(k)).join(' ')}</p>${secondary(keys,'p')}</div>`
}
const lines = (...keys)=>reading(keys)
const button = (action, label, style='', props='') => `<button type="button" class="${style}" data-act="${attr(action)}" ${props}>${label}</button>`
const routeTag = () => S.guidePair || S.lang
const to = (route, name, cls='') => `<a class="${cls}" href="#${routeTag()}/${attr(route)}">${name}</a>`
const details = (heading, content, cls='') => `<details class="${cls}"><summary>${heading}${icon('down')}</summary><div class="inner">${content}</div></details>`
const external = (href, label, cls='out') => `<a class="${cls}" rel="noopener noreferrer" target="_blank" href="${attr(href)}">${label} ${icon('external')}</a>`
const status = (good,yes='yesPlain',no='noPlain') => `<span class="status ${good?'ok':'open'}">${icon(good?'check':'minus')} ${text(good?yes:no)}</span>`
const option = (id,val,selected)=>`<option value="${attr(id)}"${id===selected?' selected':''}>${esc(val)}</option>`
const search = (placeholder='search',value='',id='query')=>`<label class="search">${icon('search')}<input type="search" id="${id}" value="${attr(value)}" placeholder="${attr(raw(placeholder))}" aria-label="${attr(raw(placeholder))}" autocomplete="off" dir="auto" spellcheck="false"></label>`
const match = (a,b) => C.fold(a).includes(C.fold(b))
const native = id => `<bdi lang="${id}" dir="${M[id].rtl?'rtl':'ltr'}">${esc(M[id].native)}</bdi>`
const actionTitle = k=>`aria-label="${attr(raw(k))}" title="${attr(raw(k))}"`
function bibleCredit(id,info) {
  const credit=info.licenseCode ?
    external(info.licenseUrl,esc(info.licenseCode)) : 'Public Domain'
  const pub=external('https://ebible.org/details.php?id='+id,'eBible.org · '+esc(id))
  const date=info.date && info.date!=='1980-01-01'?code(info.date):''
  const source=`<div class="row credit" dir="ltr">${pub} · ${credit} ${date}</div>`
  if (!info.notice) return source
  const notice=`<div class="bible-notice" dir="ltr"><p lang="en">Scripture excerpts from eBible.org. The wording of the verses is unchanged. The licence applies to this Scripture text and its selection.</p>
    <pre dir="auto">${esc(info.notice)}</pre>
    ${external('https://ebible.org/Scriptures/'+id+'_vpl.zip','eBible.org · VPL · '+esc(id))}</div>`
  return source+details(`<bdi dir="auto">${esc(info.copyright)}</bdi>`,notice,'bible-credit')
}
let printedCredits=[]
window.addEventListener('beforeprint',()=>{
  for (const credit of document.querySelectorAll('main details.bible-credit:not([open])')) {
    printedCredits.push(credit)
    credit.open=true
  }
})
window.addEventListener('afterprint',()=>{
  for (const credit of printedCredits) credit.open=false
  printedCredits=[]
})

// Include complete font files for the characters used by this pair. This
// keeps copies for reading groups small while retaining the OFL notice.
function keepFonts(style,data) {
  const chars=[...new Set(Array.from(JSON.stringify(data)+' ←→·∅ …−↳✓××?',c=>c.codePointAt(0)))].sort((a,b)=>a-b)
  function present(range) {
    const [a,z]=range.slice(2).split('-').map(s=>parseInt(s,16))
    let start=0,end=chars.length
    while (start<end) {
      const mid=(start+end)>>>1
      if (chars[mid]<a) start=mid+1
      else end=mid
    }
    return start<chars.length && chars[start]<=(z??a)
  }
  style.textContent=style.textContent.replace(/@font-face\{[^{}]*?unicode-range:([^;]+);[^{}]*\}/g,
      (rule,ranges)=>ranges.split(',').some(present)?rule:'')
}
