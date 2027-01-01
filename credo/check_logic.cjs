/* node credo/check_logic.cjs
 * Compare the functions shipped in the reader against the original case files
 * and an independently oriented table of the effects of deleting each premise.
 */
'use strict'
const fs = require('node:fs')
const path = require('node:path')
const assert = require('node:assert/strict')
const C = require('./web/core.js')
const read = name => fs.readFileSync(path.join(__dirname, '..', name), 'utf8').replace(/^\uFEFF/,'')
const html = read('index.html')
function data(id) {
  const mark = '<script type="application/json" id="'+id+'">'
  const start = html.indexOf(mark)
  assert(start >= 0)
  return JSON.parse(html.slice(start+mark.length,html.indexOf('</script>', start)))
}
assert(html.includes(read('credo/web/core.js').trim()))
const D = data('edition'), B = data('bibles'), M = data('catalog')
const report = {}
report.lessonIllustrations = require('./illustrate.cjs')(true)
const bitCount = n => {let c = 0; while (n) {n &= n-1; c++} return c}

// Decode both the standalone and split formats without executing generated data files.
const decode = value=>JSON.parse(require('node:zlib').gunzipSync(Buffer.from(value,'base64')))
function* packsFor(prefix) {
  const pattern=/<script type="application\/octet-stream" id="(pages|verses)-([a-zA-Z0-9-]+)"(?: data-sha256="([0-9a-f]{64})")?>([A-Za-z0-9+/=]*)<\/script>/g
  const seen=new Set()
  for (const [,type,id,checksum,embedded] of html.matchAll(pattern)) {
    if (type!==prefix) continue
    assert(!seen.has(id),id)
    seen.add(id)
    let packed = embedded
    if (checksum) {
      assert.equal(embedded,'')
      const file=read('credo/packs/'+type+'-'+id+'.js')
      packed = file.match(/^document\.currentScript\.credoPages="([A-Za-z0-9+/=]+)"\n$/)[1]
      assert.equal(require('node:crypto').createHash('sha256').update(packed).digest('hex'),checksum,id)
    }
    yield [id,decode(packed)]
  }
}

function books() {
  const shelf = decode(html.match(/id="shelf">([A-Za-z0-9+/=]+)<\/script>/)[1])
  const packs = new Set()
  let translated = 0
  for (const [language,values] of packsFor('pages')) {
    packs.add(language)
    const source=JSON.parse(read('credo/volumes/'+language+'.json'))
    assert.equal(values.length,shelf.hashes.length)
    assert.equal(Object.keys(source).length,M[language].volumes.entries)
    for (const [i,key] of shelf.hashes.entries()) assert.equal(values[i],source[key]??null,language+' / '+key)
    translated+=Object.keys(source).length
  }
  const needed = Object.keys(M).filter(tag=>tag!=='zh-Hans' && M[tag].volumes.entries)
  assert.deepEqual(packs,new Set(needed))
  let contentsLinks=0
  for(const [page,entries] of Object.entries(shelf.contents)) {
    const [v,n]=page.split('-').map(Number)
    const book=shelf.pages[v-1]
    for(const [key,target] of Object.entries(entries)) {
      assert(book[n-1][2].some(([type,k])=>['point','para'].includes(type)&&String(k)===key))
      const [,title,number]=shelf.original[key].match(/^(.+?)\s*·?\s*(\d+)$/)
      assert.equal(shelf.original[book[target-1][1]],title)
      assert.equal(Number(number),target)
      contentsLinks++
    }
  }
  assert.equal(contentsLinks,247)
  let crossLinks=0
  for (const [page,slots] of Object.entries(shelf.crossLinks)) {
    const [v,n]=page.split('-').map(Number)
    const book=shelf.pages[v-1]
    const blocks=book[n-1][2]
    for (const [slot,links] of Object.entries(slots)) {
      const [i,r,c]=slot.split('.').map(Number)
      const [type,value]=blocks[i]
      assert.equal(type==='table',c!==undefined)
      const key=type==='table'?value[r][c][0]:value
      assert(!shelf.contents[page]?.[key])
      for(const [label,target] of links) {
        assert(Number.isInteger(target)&&target>0&&target<=book.length)
        assert(shelf.original[key].includes(label))
        crossLinks++
      }
    }
  }
  assert.equal(crossLinks,1883)
  report.bookTranslations={editions:packs.size,matchedEntries:translated,contentsLinks,crossLinks}
}

// Evaluate the entire Boolean algebra of sets of worlds at once using BigInt.
// The reader, in contrast, evaluates one world and one formula at a time.
function caseTests() {
  const raw = JSON.parse(read('data/经文命题.json'))
  let subsets = 0, pairs = 0, established = 0, assignments = 0
  assert.equal(D.cases.length, 265)
  assert.deepEqual(D.cases.map(c=>c.id),raw.map(c=>c.id))
  for (const [index,entry] of raw.entries()) {
    const item = D.cases[index], ps = entry.premises
    assert.equal(C.formula(item.goal),entry.formula)
    assert.deepEqual(item.ps.map(p=>C.formula(p.expr)),ps.map(p=>p.formula))
    assert.equal(item.size,entry.labels.length)
    const rows = Array.from({length:2**item.size},(_,i)=>i)
    const U = (1n << BigInt(rows.length))-1n
    const variables = entry.labels.map((_,i)=>rows.reduce((v,r)=>v | ((r>>i)&1 ? 1n<<BigInt(r) : 0n),0n))
    const sets = expr => {
      if (Number.isInteger(expr)) return variables[expr]
      const [op,x,y] = expr
      if (op==='!') return U ^ sets(x)
      if (op==='>') return (U ^ sets(x)) | sets(y)
      if (op==='&') return sets(x) & sets(y)
      if (op==='+') return sets(x) | sets(y)
      throw Error(entry.id)
    }
    const goal = sets(entry.goal), equations = ps.map(p=>sets(p.expr))
    const contains = (set,row) => ((set >> BigInt(row)) & 1n)===1n
    const full = (1<<ps.length)-1
    for (let bits=0;bits<=full;bits++) {
      const worlds = equations.reduce((u,v,i)=>bits&(1<<i)?u&v:u,U)
      const yes = rows.filter(r=>contains(worlds & goal,r))
      const no = rows.filter(r=>contains(worlds ^ (worlds & goal),r))
      const r = C.cases(item,bits)
      assert.equal(r.count, yes.length+no.length)
      assert.equal(r.yes,yes.length)
      assert.equal(r.no,no.length)
      assert(yes.includes(r.first))
      assert.equal(r.holds,!no.length)
      if (no.length) {
        assert(no.includes(r.second))
        assert.equal(bitCount(r.first^r.second),Math.min(...yes.flatMap(x=>no.map(y=>bitCount(x^y)))))
        pairs++
      } else assert.equal(r.second,undefined)
      if (bits===full) {
        assert.equal(r.count,entry.satisfying)
        assert.equal(r.yes,entry.supports)
        assert.equal(r.holds,entry.status==='P')
        assert.equal(r.holds,item.yes)
        if (r.holds) established++
      }
      subsets++; assignments+=rows.length
    }
  }
  assert.equal(established,231)
  report.scripture={questions:raw.length,established,underdetermined:raw.length-established,subsets,assignments,closestPairs:pairs}
}

function titles() {
  const common = 'A0 18 36 64 65 70 71 72 73 80 81 B01'.split(' ')
  const rest = 'B02 B03 B04 B05 C03 C04 C05 C06 C07 H01 H02 H03'.split(' ')
  assert.deepEqual(new Set(D.routes.signs),new Set([...common,...rest.slice(4)]))
  assert.deepEqual(new Set(D.routes.simeon),new Set([...common,...rest.slice(0,4)]))
  assert.deepEqual(new Set(D.routes.unique),new Set([...common,...rest.slice(4),'B02','B03']))
  let both=0,positive=0,neither=0
  for (let mask=0;mask<4096;mask++) {
    const selected = new Set(common.concat(rest.filter((_,i)=>mask&(1<<i))))
    const got = C.title(D.routes,selected)
    const simeon = (mask&15)===15, marks = (mask&4080)===4080
    assert.equal(got.positive,simeon || marks)
    assert.equal(got.unique,simeon || (marks && (mask&3)===3))
    if (got.unique) both++
    else if (got.positive) positive++
    else neither++
  }
  for (const id of common) {
    const r = C.title(D.routes,new Set(common.concat(rest).filter(x=>x!==id)))
    assert(!r.positive && !r.unique)
    for (const v of [r.a,r.b,r.c]) assert.deepEqual(v,[id])
  }
  report.christ={commonOmissions:12,combinations:both+positive+neither,both,positiveOnly:positive,neither}
}

function deletions() {
  const lines = read('公理定本144/新增依赖_22条.csv').trim().split(/\r?\n/).slice(1)
  const delta=lines.map(line=>{
    const [id,,raw,count,remain,,same]=line.split(',')
    const affected=raw.split('、')
    assert.equal(affected.length,Number(count))
    assert.equal(49-affected.length,Number(remain))
    return {id,affected,same:same==='是'}
  })
  assert.equal(delta.length,22)
  assert.equal(D.old,122)
  const keys=delta.map(x=>x.id)
  assert.deepEqual(keys,D.p.slice(D.old).map(x=>x.id))
  assert.equal(C.trial(D,new Set()).count,41)
  assert.equal(C.trial(D,new Set(keys)).count,49)
  const effects=[]
  let sameMask=0
  for (const [i,{id,affected,same}] of delta.entries()) {
    const r=C.trial(D,new Set(keys.filter(k=>k!==id)))
    assert.deepEqual(r.q.filter(x=>x.miss.length).map(x=>x.id),affected)
    assert.equal(r.count,49-affected.length)
    assert.deepEqual(r.same,same?[id]:[])
    if (same) sameMask |= 1<<i
    effects.push(affected.reduce((mask,k)=>(mask | 1<<(Number(k)-45)),0))
  }
  assert.deepEqual(D.q.filter(x=>x.need.length).map(x=>+x.id),[45,46,47,48,49,50,51,52])
  const union = new Uint8Array(1<<22)
  const selected = new Set(keys), histogram = Array(9).fill(0)
  for (let drop=0;drop<union.length;drop++) {
    if (drop) {
      const bit=drop & -drop
      union[drop]=union[drop^bit] | effects[31-Math.clz32(bit)]
      for(let n=drop^(drop-1);n;n&=n-1) {
        const key=keys[31-Math.clz32(n&-n)]
        if (drop & (n&-n)) selected.delete(key)
        else selected.add(key)
      }
    }
    const actual = C.trial(D,selected)
    const expected = union[drop]
    let lost=0
    for (let j=41;j<49;j++) if(actual.q[j].miss.length) lost |= 1<<(j-41)
    if (actual.count!==49-bitCount(expected) || lost!==expected ||
        Boolean(drop & sameMask)!==Boolean(actual.same.length)) throw Error('Wrong dependency result at '+drop)
    histogram[actual.count-41]++
  }
  report.trial={fixedPremises:D.old,optionalPremises:keys.length,subsets:union.length,counts41through49:histogram}
}

function scripture() {
  const parse=source=>C.readBible(source,B.order)
  const mapped=parse(read('data/经文索引.tsv'))
  const notes=new Map(read('data/经文索引.tsv').split(/\r?\n/).map(line=>line.split('\t')).map(row=>[row[0],row[3]]))
  assert.deepEqual(Object.keys(B.footnotes).sort(),['ACT 8:37','MRK 15:28'])
  const refs = new Set()
  for (const p of D.p) for(const ref of p.refs) refs.add(ref)
  for (const c of D.cases) for(const ref of [...c.compare,...c.ps.flatMap(p=>p.refs)]) refs.add(ref)
  assert.equal(refs.size,D.studyRefs)
  assert.equal(D.lessonRefs.length,5)
  for (const r of D.lessonRefs) {
    assert.ok(r.length && r.length===new Set(r).size)
    for(const address of r) refs.add(address)
  }
  for (const [id,addresses] of Object.entries(D.library.refs)) {
    const [volume,page]=id.split('-').map(Number)
    assert.ok(page>=1 && page<=D.library.sizes[volume-1],id)
    assert.equal(addresses.length,new Set(addresses).size,id)
    for(const address of addresses) refs.add(address)
  }
  for (const address of refs) {
    const r=C.readRef(address)
    assert(r && B.order.includes(r.code),address)
    for (const verse of r.verses) {
      if (B.footnotes[verse]) {
        const [at,words]=B.footnotes[verse]
        assert.equal(notes.get(at),words)
        assert(!mapped.has(verse) && !B.original[verse])
        continue
      }
      assert(mapped.has(verse),verse)
      const [key,words]=B.original[verse]
      assert.deepEqual(mapped.get(verse),[key,words.replace(/\s+/g,' ').trim()],verse)
    }
  }
  assert.equal(refs.size,D.refs)
  const validVerses = new Set(Array.from(refs,r=>C.readRef(r).verses).flat())
  let copied=0, illustrated=0
  assert.equal(D.pictureReadings.length,5)
  for(const choices of D.pictureReadings) {
    assert.equal(choices.length,new Set(choices).size)
    for(const ref of choices) assert(C.readRef(ref).verses.every(k=>B.original[k]),ref)
  }
  const pending=new Set(Object.keys(B.offline))
  for (const [id,entries] of packsFor('verses')) {
    assert(pending.delete(id),id)
    const meta=B.offline[id]
    assert.deepEqual(entries, JSON.parse(read('credo/verses/'+id+'.json')))
    assert.equal(meta.verses,Object.keys(entries).length)
    assert.deepEqual(meta.picture,D.pictureReadings.map(list=>list.find(ref=>C.readRef(ref).verses.every(k=>entries[k]))||''),id)
    illustrated+=meta.picture.filter(Boolean).length
    for (const key of Object.keys(entries)) assert(validVerses.has(key),key)
    copied+=meta.verses
  }
  assert.equal(pending.size,0,[...pending].join(', '))
  report.scripture.offlinePassageEntries=copied
  report.scripture.illustratedReadings=illustrated
  report.scripture.offlineEditions=Object.keys(B.offline).length
  assert.equal(parse('1JO 4:11 Words').get('1JN 4:11')[1],'Words')
  for(const bad of ['JHN 0:3','JHN 13:0','JHN 13:4-2','JHN 13:2-300','JHN :','<b>','']) assert.equal(C.readRef(bad),null)
  const vpl = parse('\ufeffJHN 13:34 First\nMRK_1:1\tTest\nGEN 1:1-2 合节\nXXX 1:1 invalid\nPSA\t023\t001\tשורה\nJHN 3:16\tJohn\tسلام\tfootnote')
  assert.equal(vpl.size,6)
  assert.equal(vpl.get('JHN 13:34')[1],'First')
  assert.equal(vpl.get('MRK 1:1')[1],'Test')
  assert.equal(vpl.get('GEN 1:1'),vpl.get('GEN 1:2'))
  assert.equal(vpl.get('PSA 23:1')[1],'שורה')
  assert.equal(vpl.get('JHN 3:16')[1],'سلام')
  const usfm = parse('\\id JHN test\n\\c 13\n\\p\n\\v 34a A \\w word|lemma="secret"\\w* \\f + \\ft note\\f*\n\\v 34b B\n\\s1 Heading\n\\v 35–36 Test.\\x + extra\\x*\n\\q1 line\n\\id MAT\n\\c 3\n\\v 4 New')
  assert.equal(usfm.get('JHN 13:34')[1],'A word B')
  assert.equal(usfm.get('JHN 13:35')[1],'Test. line')
  assert.equal(usfm.get('JHN 13:35'),usfm.get('JHN 13:36'))
  assert.equal(usfm.get('MAT 3:4')[1],'New')
  const external=(r,mask=3)=>C.externalURL(['engwebp',0,mask],r,B.order)
  assert.equal(external('JHN 13:34'),'https://ebible.org/engwebp/JHN13.htm#V34')
  assert.equal(external('PSA 1:1'),'https://ebible.org/engwebp/PSA001.htm#V1')
  assert.equal(external('PSA 1:1',2),'https://ebible.org/engwebp/')
  assert.equal(C.externalURL(['../',0,3],'JHN 1:1',B.order),'')
  let links=0
  for (const ed of Object.values(B.web).flat()) {
    for (const ref of ['JHN 13:34','GEN 1:1']) {
      const url=new URL(C.externalURL(ed,ref,B.order))
      assert(['https://ebible.org','https://png.bible'].includes(url.origin))
      links++
    }
  }
  for (const tag of Object.keys(M)) assert.equal(C.localeFor([tag],M),tag)
  assert.equal(C.localeFor(['qqq-ZZ'],M,''),'')
  assert.equal(C.localeFor(['constructor','__proto__','en-GB'],M),'en')
  for (const [tag,want] of Object.entries({
    'zh-CN':'zh-Hans','zh-HK':'zh-Hant','zh-Hant-TW':'zh-Hant','zh-Hans-HK':'zh-Hans','cmn-Hans-TW':'zh-Hans',
    'en_GB':'en','iw-IL':'he','tl-PH':'fil','uk-UA':'uk','sr-Latn-RS':'sr-Latn','nan-Hans-CN':'nan-Hans',
    'uz-Cyrl-UZ':'uz-Cyrl','uzn-Cyrl-UZ':'uz-Cyrl','aze-Cyrl':'az-Cyrl','srp-Latn-RS':'sr-Latn',
    'pa-PK':'pnb','pan_Arab_PK':'pnb','pa-Guru-PK':'pa','pa-IN':'pa','fa-Arab-AF':'fa-AF',
    'zh-yue-HK':'yue','yue-CN':'yue-Hans','yue-Hant-CN':'yue','nan-TW':'nan-Hant','zh-min-nan':'nan-Hant',
    'zh-hakka':'hak-Hant','zh-hak-Hans-CN':'hak-Hans','zh-wuu-CN':'wuu'
  }))
    if (M[want]) assert.equal(C.localeFor([tag],M),want)
  report.scripture.references=refs.size
  report.scripture.verseKeys=Object.keys(B.original).length
  report.catalog={editions:Object.keys(M).length,urlFormatTests:links,formats:['TSV','VPL','basic USFM']}
}

caseTests()
books()
titles()
scripture()
deletions()
console.log(JSON.stringify(report,null,2))
