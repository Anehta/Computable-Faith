/* Downloads embed the texts. A checkout reads only the requested books and Bible editions. */
let shelf
const bookCache=new Map()
const loadingPacks=new Map()
function readPack(element) {
  if (!element.dataset.sha256) return Promise.resolve(element.textContent.trim())
  if (loadingPacks.has(element.id)) return loadingPacks.get(element.id)
  if (!LOCAL || !/^(?:pages|verses)-[a-zA-Z0-9-]+$/.test(element.id)) throw Error('Invalid pack request')
  const source=document.createElement('script')
  source.src='credo/packs/'+element.id+'.js'
  const ready=new Promise((resolve,reject)=>{
    source.onload=()=>resolve(source.credoPages)
    source.onerror=()=>reject(Error('Missing data pack '+element.id))
    document.head.append(source)
  }).then(async data=>{
    if (typeof data!=='string' || !/^[A-Za-z0-9+/]+=*$/.test(data)) throw Error('Invalid data pack')
    if (window.crypto?.subtle) {
      const bytes=await crypto.subtle.digest('SHA-256',new TextEncoder().encode(data))
      const digest=Array.from(new Uint8Array(bytes),b=>b.toString(16).padStart(2,'0')).join('')
      if (digest!==element.dataset.sha256) throw Error('Outdated data pack '+element.id)
    }
    return data
  }).finally(()=>{
    source.remove()
    loadingPacks.delete(element.id)
  })
  loadingPacks.set(element.id,ready)
  return ready
}
function missingBook(lang) {
  return 'credo/packs/pages-'+lang+'.js · '+(cache.get(lang)?.readEn||E.readEn)
}
async function openVolumes(...languages) {
  if (!shelf) {
    const decoded=await unpack('shelf')
    if (decoded.pages.length!==D.library.sizes.length || decoded.pages.some((p,i)=>p.length!==D.library.sizes[i])) throw Error('Book page count')
    decoded.prose=new Set(decoded.ids)
    if (decoded.hashes.length!==decoded.ids.length) throw Error('Book identifiers')
    decoded.keys=decoded.hashes.map(key=>'v.'+key)
    decoded.lookup=new Map(decoded.keys.map((key,i)=>[key,decoded.ids[i]]))
    decoded.locations=new Map()
    decoded.pages.forEach((book,v)=>book.forEach((page,n)=>{
      const ids=new Set([page[1]])
      for (const [type,part] of page[2]) {
        if (type==='table') for (const row of part) for (const [key] of row) ids.add(key)
        else ids.add(part)
      }
      for (const key of ids) {
        if (!decoded.locations.has(key)) decoded.locations.set(key,[])
        decoded.locations.get(key).push((v+1)+'-'+(n+1))
      }
    }))
    shelf=decoded
    bookCache.set('zh-Hans',shelf.original)
  }
  for (const lang of new Set(['en',...languages])) {
    if (!lang || bookCache.has(lang)) continue
    const version=[]
    const element=$('pages-'+lang)
    if (element) {
      try {
        const values=await unpack(element.id)
        if (values.length!==shelf.ids.length) throw Error('Book data')
        values.forEach((s,i)=>{if (s) version[shelf.ids[i]]=s})
      } catch (error) {
        if (!element.dataset.sha256) throw error
        // A misplaced index.html can still display the English text and the guide.
        toast(missingBook(lang))
        continue
      }
    }
    for (const id of bookCache.keys()) {
      if (bookCache.size>=6 && !['en','zh-Hans',...languages,S.lang,S.other].includes(id)) bookCache.delete(id)
    }
    bookCache.set(lang,version)
  }
}
function presentEdition(key,lang) {
  if (!shelf.prose.has(key)) return ''
  return bookCache.get(lang)?.[key]?lang:bookCache.get('en')?.[key]?'en':'zh-Hans'
}
function bookLinks(value,refs,volume) {
  if (!refs) return esc(value)
  const jump=(page,label)=>to('page/'+volume+'-'+page,esc(label),'book-cross-link')
  if (refs.length===1&&!refs[0][0]) return jump(refs[0][1],value)
  const labels=new Map(refs)
  const numeric=refs.every(([s])=>/^[0-9]+$/.test(s))
  if (numeric && labels.size===refs.length) {
    const runs=value.split(/([0-9]+)/)
    const digits=runs.filter((_,i)=>i%2)
    const tail=digits.length-refs.length
    const start=refs.length>1&&refs.every(([s],i)=>digits[i+tail]===s)?tail:0
    const within=digits.slice(start)
    if (refs.every(([s])=>within.filter(x=>x===s).length===1))
      return runs.map((s,i)=>i>=start*2&&labels.has(s)?jump(labels.get(s),s):esc(s)).join('')
  }
  return esc(value)+' ('+refs.map(([s,n])=>jump(n,numeric?s:String(n))).join(' · ')+')'
}
function bookText(key,lang=S.lang,inner=false,refs,volume) {
  const id=presentEdition(key,lang)
  if (!id) return `<bdi dir="ltr" class="literal">${bookLinks(shelf.original[key],refs,volume)}</bdi>`
  const content=bookLinks(bookCache.get(id)[key],refs,volume)
  const label=id===lang?'':`<small class="en" dir="ltr">${id==='en'?'EN':'中文'}</small> `
  const main=`<span class="chapter-text" lang="${id}" dir="${M[id].rtl?'rtl':'ltr'}">${label}${content}</span>`
  if (inner||!O || presentEdition(key,S.other)===id) return main
  return main+`<span class="other" lang="${S.other}" dir="${M[S.other].rtl?'rtl':'ltr'}">${bookText(key,S.other,true,refs,volume)}</span>`
}
function bookControls(volume,page) {
  const pages=shelf.pages[volume-1]
  const prefix='page/'+volume+'-'
  return `<div class="siblings chapter-turn">
  ${page>1?to(prefix+(page-1),icon('prev')+text('previous')+' '+numeral(page-1),'underlined'):'<span></span>'}
  ${to('page/'+volume,text('chapters'),'underlined')}
  ${page<pages.length?to(prefix+(page+1),text('next')+' '+numeral(page+1)+icon('arrow'),'underlined'):'<span></span>'}</div>`
}
function volumeHead(v) {
  const stats=M[S.lang].volumes, n=stats.byBook[v-1], total=stats.totals[v-1]
  const notice=!['zh-Hans','zh-Hant'].includes(S.lang) ? `<div class="quality">${icon('info')}<div>
    ${n?text('draft')+' ':''}${n<total?text('readEn')+' ':''}${button('compare',text('compare'),'link-button')}</div></div>`:''
  return `<div class="chapter-reading"><div class="row">
    ${nextLink('page/'+v+'-'+D.library.start[v-1],'readBook')}
    ${nextLink('page/'+v,'chapters','button outline')}
    ${to(pictureRoute(v,''),icon('book')+text('readTogether'),'underlined')}
    <span>${numeral(D.library.sizes[v-1])} · ${text('bookPages')}</span></div>
    <div class="muted">${text('fieldCount')} · ${native(S.lang)} ${numeral(n+' / '+total)}</div>
    ${notice}</div>`
}
function renderGrid(grid,display) {
  return `<div class="volume-table tablewrap" tabindex="0"><table><tbody>${grid.map((r,i)=>'<tr>'+r.map(([key,h,w,s],j)=>{
    const cell=h?'th':'td'
    return `<${cell} colspan="${w}" rowspan="${s}">${display(key,'.'+i+'.'+j)}</${cell}>`
  }).join('')+'</tr>').join('')}</tbody></table></div>`
}
function volumePage() {
  const [v,n]=S.id.split('-').map(Number)
  const pages=shelf.pages[v-1]
  if (!pages) return `<section class="wrap essay">${title('readBook',text('volumes'))}
     ${VOL_NAMES.map((k,i)=>`<div class="chapter"><h2>${text(k)}</h2>${volumeHead(i+1)}</div>`).join('')}</section>`
  const slug=VOL_NAMES[v-1], current=pages[n-1]
  const head=`<div class="spread volume-head"><div class="row">
    ${to('books/'+v,icon('prev')+text(slug),'underlined')} ${to('page/'+v,text('chapters'),'underlined')}</div>
    ${current?`<label>${text('bookPages')} <select id="jump-page" data-change="jumpPage">
      ${pages.map((_,i)=>option(String(i+1),(i+1)+' / '+pages.length,String(n))).join('')}</select></label>`:numeral(pages.length)}</div>`
  if (!current) {
    const searchBox=search('search','','volume-query')
    return `<section class="wrap volume-index">${head}
      ${title(slug,text('readBook'),reading('proseNote'))}${volumeHead(v)}
      <div class="controls">${searchBox}</div>
      <div class="volume-list" id="volume-list">${volumeMatches(v,'')}</div></section>`
  }
  const [anchor,heading,content]=current
  const extra=!['zh-Hans','zh-Hant'].includes(S.lang)
  const count=M[S.lang].volumes
  const status=extra?`<div class="quality">${icon('info')}<div>${text('draft')} ${count.byBook[v-1]<count.totals[v-1]?text('readEn'):''}
    ${button('compare',text('compare'),'link-button')}</div></div>`:''
  const linked=new Set()
  const contents=shelf.contents[v+'-'+n]
  const cross=shelf.crossLinks[v+'-'+n]
  const body=content.map(([type,val],slot)=>{
    const display=(key,suffix='')=>bookText(key,S.lang,false,cross?.[slot+suffix],v)
    if (type==='table') return renderGrid(val,display)
    if (type==='head' && val===heading) return ''
    if (contents?.[val]) {
      const link=to('page/'+v+'-'+contents[val],bookText(val),'book-page-link')
      return `<p class="part-${type}">${link}</p>`
    }
    if (type==='quote') {
      const addresses=shelf.quoteRefs[val]
      addresses.forEach(ref=>linked.add(ref))
      const showDraft=extra || (O && !['zh-Hans','zh-Hant'].includes(S.other))
      const label=showDraft?`<span>${text('machine')}</span>`:''
      return `<figure class="part-quote"><blockquote>${bookText(val)}</blockquote>
        <figcaption class="quote-links">${label}${addresses.map(refLink).join('')}</figcaption></figure>`
    }
    const tag=type==='head'?'h2':'p'
    return `<${tag} class="part-${type}">${display(val)}</${tag}>`
  }).join('')
  const original=LOCAL?external(D.library.paths[v-1]+'#'+anchor,text('pageSource')+' · 中文','out original-link'):''
  return `<section class="wrap reading-page">
    ${head}<div class="section-head">
      <div class="eyebrow">${text('bookPages')} ${numeral(n+' / '+pages.length)}</div>
      <h1>${bookText(heading)}</h1>${status}
    </div><article class="volume-text">${body}</article>
    ${refs(D.library.refs[S.id]?.filter(r=>!linked.has(r)))}
    ${bookControls(v,n)}
    <div class="reading-source">${reading('proseNote')}<div class="row">${original}${to('books/'+v,text('overview'),'underlined')}${to('review/'+v+'-'+n,text('suggest'),'underlined')}${button('print',icon('print')+text('print'),'underlined')}</div></div>
  </section>`
}
function volumeMatches(v,query) {
  const pages=shelf.pages[v-1]
  const q=C.fold(query.trim())
  let n=0
  const result=pages.map((page,i)=>{
    const [,title,rows]=page
    const terms=new Set([title])
    for (const [type,part] of rows) {
      if (type==='table') for (const row of part) for (const [k] of row) terms.add(k)
      else terms.add(part)
    }
    if (q) {
      if (/^\d+$/.test(q)) {if (Number(q)!==i+1) return ''}
      else if (![...terms].some(key=>[S.lang,S.other,'en','zh-Hans'].some(id=>id && match(bookCache.get(id)?.[key]||'',q)))) return ''
    }
    n++
    const ids=[...terms].filter(x=>shelf.prose.has(x))
    const local=bookCache.get(S.lang)||[]
    const found=ids.filter(x=>local[x]).length
    const score=found===ids.length?icon('check'):numeral(found+' / '+ids.length)
    return to('page/'+v+'-'+(i+1),numeral(i+1)+'<div>'+bookText(title)+'</div><span class="muted">'+score+'</span>'+icon('arrow'),'shelf-item')
  }).join('')
  return n?result:reading('empty')
}
