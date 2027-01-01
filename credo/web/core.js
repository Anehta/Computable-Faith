/* The same pure functions run in the reader and in the independent tests. */
const CredoCore = (() => {
  'use strict'
  function truth(expr, mask) {
    if (typeof expr === 'number') return Boolean(mask & (1 << expr))
    const [op, a, b] = expr
    if (op === '!') return !truth(a, mask)
    if (op === '&') return truth(a, mask) && truth(b, mask)
    if (op === '+') return truth(a, mask) || truth(b, mask)
    if (op === '>') return !truth(a, mask) || truth(b, mask)
    throw Error('Unknown operator')
  }
  function formula(expr) {
    if (typeof expr === 'number') return String.fromCharCode(65 + expr)
    if (expr[0] === '!') return '¬' + formula(expr[1])
    const symbol = {'&':'∧', '+':'∨', '>':'→'}[expr[0]]
    return `(${formula(expr[1])} ${symbol} ${formula(expr[2])})`
  }
  function cases(entry, bits) {
    const yes = [], no = []
    for (let mask = 0; mask < 1 << entry.size; mask++) {
      if (entry.ps.every((p, i) => !(bits & (1 << i)) || truth(p.expr, mask))) {
        ;(truth(entry.goal, mask) ? yes : no).push(mask)
      }
    }
    // Prefer the closest pair to make it easy to spot which facts differ.
    let best = Infinity, y = yes[0], n = no[0]
    for (const a of yes) for (const b of no) {
      const delta = (a ^ b).toString(2).replaceAll('0', '').length
      if (delta < best) { best = delta; y = a; n = b }
    }
    return {count: yes.length + no.length, yes: yes.length, no: no.length,
            holds: yes.length > 0 && no.length === 0, first: y, second: n}
  }
  const missing = (needed, selected) => needed.filter(id => !selected.has(id))
  function title(routes, selected) {
    const a = missing(routes.simeon, selected)
    const b = missing(routes.signs, selected)
    const c = missing(routes.unique, selected)
    return {positive: !a.length || !b.length, unique: !a.length || !c.length, a, b, c}
  }
  function trial(data, selected) {
    const q = data.q.map(item => ({id: item.id, need: item.need, miss: missing(item.need, selected)}))
    const count = q.filter(x => !x.miss.length).length
    return {q, count, same: missing(data.routes.same, selected)}
  }
  function readRef(key) {
    const r = /^([A-Z1-3][A-Z0-9]{2}) (\d+):(\d+)(?:-(\d+))?$/.exec(key)
    if (!r) return null
    const last = Number(r[4] || r[3])
    if (!Number(r[2]) || !Number(r[3]) || last < Number(r[3]) || last > 250 || Number(r[2]) > 200) return null
    const verses = []
    for (let i = Number(r[3]); i <= last; i++) verses.push(`${r[1]} ${r[2]}:${i}`)
    return {code:r[1], chapter:r[2], first:r[3], last, part:key.slice(4), verses}
  }
  const bookAlias = {JOH:'JHN', MAR:'MRK', PHI:'PHP', EZE:'EZK', SOL:'SNG', JUDG:'JDG',
    JAM:'JAS', JOE:'JOL', NAH:'NAM', '1JO':'1JN', '2JO':'2JN', '3JO':'3JN'}
  function readBible(content, order) {
    // No HTML parsing. USFM notes, apparatus and cross references are not Scripture text.
    let text = content.replace(/^\ufeff/, '').replace(/\r\n?/g, '\n')
    const output = new Map()
    function put(raw, ch, v, value, part='') {
      let code = String(raw).toUpperCase()
      if (!order.includes(code)) code = bookAlias[code] || code
      if (!order.includes(code) || !Number(ch) || !parseInt(v, 10)) return
      const verseNumbers = v.split(/[-–]/).map(Number)
      const ref = `${code} ${Number(ch)}:${verseNumbers.join('-')}`
      const parsed = readRef(ref)
      const clean = value.replace(/\s+/g, ' ').trim()
      if (!parsed || !clean || clean.length > 14000 || clean.includes('\ufffd')) return
      const prior = part && part !== 'a' && output.get(ref)
      const row = [ref, prior ? prior[1]+' '+clean : clean]
      for (const key of parsed.verses) output.set(key, row)
    }
    if (/^\s*\\id\s+/m.test(text) && /\\v\s+\d+/.test(text)) {
      text = text.replace(/\\(f|fe|x|fig|va|vp|ca|ef|ex)\s[\s\S]*?\\\1\*/g, ' ')
        .replace(/\\\+?w\s+([^|\\]+)(?:\|[^\\]*)?\\\+?w\*/g, '$1')
      let book, chapter, verse, part, parts = []
      const finish = () => {
        if (verse && chapter && book) put(book,chapter,verse,parts.join(' ').replace(/\\\+?[a-z-]+\d*\*?/gi,' '),part)
        parts = []; verse = null
      }
      for (const line of text.split('\n')) {
        let m
        if ((m = /^\s*\\id\s+(\S+)/.exec(line))) { finish(); book=m[1]; chapter=null }
        else if ((m = /^\s*\\c\s+(\d+)/.exec(line))) { finish(); chapter=m[1] }
        else if ((m = /^\s*\\v\s+(\d+(?:[-–]\d+)?)([a-z]?)\s+(.*)/.exec(line))) {
          finish(); verse=m[1]; part=m[2]; parts.push(m[3])
        } else if (/^\s*\\(?:s|ms|r|d|b|h|mt|mte|cl|toc|ip|is|rem|qa|sp)\d*(?:\s|$)/.test(line)) finish()
        else if (verse) parts.push(line)
      }
      finish()
    } else {
      for (const line of text.split('\n')) {
        // VPL, the project's four-column index, a two-column TSV, or a four-column book/chapter/verse/text file.
        const cells=line.split('\t')
        if (cells.length >= 4 && /^\d+$/.test(cells[1]) && /^\d+(?:[-–]\d+)?$/.test(cells[2])) {
          put(cells[0], cells[1], cells[2], cells[3])
          continue
        }
        const v = /^\s*([A-Za-z0-9]{3})[ _]+(\d+):(\d+(?:[-–]\d+)?)\s+(.+)$/.exec(line)
        if (v) put(v[1], v[2], v[3], cells.length >= 3 && /^[^ \t]+[ _]\d+:/.test(cells[0]) ? cells[2] : v[4])
      }
    }
    return output
  }
  function bookName(bibles, code, bible) {
    const index = bibles.order.indexOf(code)
    return bibles.titles[bible]?.[index] || code
  }
  function externalURL(edition, ref, order) {
    const [id, isPng, mask] = edition
    if (!/^[a-z\d_-]+$/i.test(id)) return ''
    const base = `https://${isPng?'png.bible':'ebible.org'}/${id}/`
    const r = readRef(ref)
    if (!r || !order.includes(r.code) || !(mask & (order.indexOf(r.code) < 39 ? 1 : 2))) return base
    const ch = r.chapter.padStart(r.code === 'PSA' ? 3 : 2, '0')
    return base + r.code + ch + '.htm#V' + r.first
  }
  function fold(text) {
    return String(text).normalize('NFKD').toLowerCase()
      .replace(/[\u0300-\u036f\u064b-\u065f]/g,'').replace(/[ʼ’'ʻ._\s-]/g,'')
      .replace(/[٠-٩]/g,c=>String(c.charCodeAt(0)-1632))
      .replace(/[۰-۹]/g,c=>String(c.charCodeAt(0)-1776))
  }
  const aliases = {iw:'he',in:'id',ji:'yi',tl:'fil','no':'nb',cmn:'zh-Hans',zh:'zh-Hans',zhhant:'zh-Hant'}
  function localeFor(requested, meta, fallback='en') {
    const entries = Object.keys(meta)
    for (const lang of requested) {
      const tag = String(lang).replaceAll('_','-').toLowerCase()
        .replace(/^zh-min-nan(?=-|$)/,'nan').replace(/^zh-hakka(?=-|$)/,'hak')
        .replace(/^zh-(yue|hak|nan|wuu|cmn)(?=-|$)/,'$1')
      // Keep explicit script choices when the OS appends a region.
      const parts = tag.split('-')
      for (let i=parts.length;i>1;i--) {
        const prefix=parts.slice(0,i).join('-')
        const iso=entries.find(id=>id.toLowerCase()===prefix)
        if (iso) return iso
      }
      if (Object.hasOwn(meta,tag)) return tag
      const base = parts[0]
      const script=parts[1]?.length===4?parts[1]:''
      const region=parts[script?2:1]
      // A Punjabi reader in Pakistan typically requests pa-PK or pa-Arab.
      // Keep an explicit Gurmukhi preference even when the region is PK.
      if ((base==='pa'||base==='pan') && (script==='arab'||(!script&&region==='pk')) && meta.pnb) return 'pnb'
      if (base==='fa' && region==='af' && meta['fa-AF']) return 'fa-AF'
      if (script) {
        const match=entries.find(id=>meta[id].script?.toLowerCase()===script &&
          (id.split('-')[0]===base||meta[id].aliases.includes(base)))
        if (match) return match
      } else if (['nan','hak','lzh','yue'].includes(base)) {
        const id=region==='cn'||region==='sg'?base+'-Hans':base+'-Hant'
        if (Object.hasOwn(meta,id)) return id
      }
      const cn = /^(zh|cmn|zho)(-|$)/.test(tag)
      const desired = cn ? (!parts.includes('hans') && /(?:^|-)(hant|tw|hk|mo)(-|$)/.test(tag) ? 'zh-Hant' : 'zh-Hans')
        : Object.hasOwn(aliases,tag)?aliases[tag]:Object.hasOwn(aliases,base)?aliases[base]:base
      if (Object.hasOwn(meta,desired)) return desired
      const exact = entries.find(id => id.toLowerCase().split('-')[0] === base)
      if (exact) return exact
      const any = entries.find(id => meta[id].aliases.includes(base))
      if (any) return any
    }
    return fallback
  }
  return {truth, formula, cases, missing, title, trial, readRef, readBible, bookName, externalURL, fold, localeFor}
})()
if (typeof module === 'object' && module.exports) module.exports = CredoCore
