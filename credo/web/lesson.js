function pictureStudy(n) {
  const item=pictureLessons[n]
  return `<div class="lesson">
      ${refs(item.refs)}
      ${reading(item.lead)}
      <div id="picture-activity">${illustrate(n)}</div>
    </div>
    <div class="lesson">
      <h2>${text('group')}</h2>
      ${lines(...item.prompts)}
      <div class="reflect">${icon('book')}${reading(['group1','group2'])}</div>
    </div>
    ${links([['books/'+n,VOL_NAMES[n-1]],...item.links])}`
}


// A picture can be understood even when the guide and the Bible have
// different languages. Keep the reading distinct from the commentary.
let readingRequest=0
async function displayPictureBible() {
  const target=$('picture-scripture')
  if (!target) return
  const token=++readingRequest
  const index=S.picture-1
  const group=D.pictureReadings[index]
  const id=matchingLocal()
  const info=B.offline[id]
  const preferred=info?.picture[index]
  const local=S.file.size && (!preferred||(!S.selectedText&&!bibleOverride())) ?
    group.find(ref=>C.readRef(ref).verses.every(k=>S.file.has(k))) : ''
  const chinese=!local && !preferred && (BI()==='zho'||S.lang==='zh-Hans'&&!bibleOverride()&&!id)
  const ref=local || preferred || (chinese?group[0]:'')
  const heading=$('love-verse')
  const fallback=()=>{
    target.replaceChildren()
    target.hidden=true
    delete target.dataset.edition
    if (heading) heading.innerHTML=icon('book')+refLink('JHN 13:34')
  }
  if (!ref) {fallback();return}
  let body, name, credit=''
  if (local) {
    body=verseBlocks(ref,S.file,'local')
    name=text('localText')
  } else if (chinese) {
    body=verseBlocks(ref,B.original,'zh')
    name=text('sourceText')+' · 简体中文'
  } else {
    let verses
    try {verses=await getVerses(id)} catch {
      if (target.isConnected && token===readingRequest) fallback()
      return
    }
    if (!target.isConnected || token!==readingRequest) return
    const rows=C.readRef(ref).verses
    if (rows.some(k=>!verses[k])) {fallback();return}
    body=scriptureCopy(info,verses,rows)
    name=`<bdi dir="auto" lang="${attr(verseLanguage(info))}">${esc(info.title)}</bdi>`
    credit=bibleCredit(id,info)
  }
  if (heading) heading.innerHTML=ref==='JHN 13:34'?'':icon('book')+refLink('JHN 13:34')
  target.dataset.edition=local?'file':chinese?'zh-Hans':id
  target.innerHTML=`<figure class="opening-reading">
    <div class="verse-title">${icon('book')} ${refLink(ref)}</div>
    <blockquote>${body}</blockquote>
    <figcaption>${name}${credit}</figcaption>
  </figure>`
  target.hidden=false
}
