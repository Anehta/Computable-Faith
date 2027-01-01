/* Reuse the reader's scenes for text-only clients that cannot run JavaScript.
 * node credo/illustrate.cjs writes five local, language-neutral SVGs.
 * node credo/illustrate.cjs --check compares them without writing.
 */
'use strict'
const fs = require('node:fs')
const vm = require('node:vm')
const path = require('node:path')
const assert = require('node:assert/strict')
const dir = path.join(__dirname,'web')

function plates() {
  const code = fs.readFileSync(path.join(dir,'pictures.js'),'utf8')
  const art = vm.runInNewContext(code+'\n;({sharingScene,calendarPanel,royalDays,wordDiagram,testimonyScene,diagramText,starMark})',
    {S:{king:false,exception:false,testimony:false}}, {filename:'pictures.js',timeout:3000})
  function insert(x,y,raw,scale=1) {
    const body = raw.match(/<svg\b[^>]*>([\s\S]+?)<\/svg>/)
    assert(body)
    return '<g transform="translate('+x+' '+y+') scale('+scale+')">'+body[1]+'</g>'
  }
  const txt=art.diagramText
  const frame=(height,body)=>{
    const w=680
    const mid=height/2
    const trim=[18,w-18].map(x=>art.starMark(x,mid,.62,'#b58a49')).join('')
    return '<svg xmlns="http://www.w3.org/2000/svg" width="680" height="'+height+'" viewBox="0 0 680 '+height+'">\n'+
      '<rect x="1" y="1" width="678" height="'+(height-2)+'" rx="18" fill="#fcf8ec" stroke="#dbc498" stroke-width="2"/>\n'+
      trim+body+'\n</svg>\n'
  }
  const water=[true,false].map((share,i)=>{
    const x=40+i*320
    return insert(x,16,art.sharingScene(share))+
           txt(x+66,209,'A · '+(share?1:2),24)+txt(x+214,209,'B · '+(share?1:0),24,'#944728')
  }).join('')+'<path d="M340 32v170" stroke="#d7bc87" stroke-width="2"/>'
  const days=[1,2,3].map((day,i)=>{
    const x=90+i*187
    return txt(x+84,37,day,25)+[0,1].map(j=>
      insert(x,51+j*141,art.calendarPanel(day,day===3?null:false),.94)).join('')
  }).join('')+txt(55,125,'A',29)+txt(55,265,'B',29,'#944728')
  return [
    frame(232,water),frame(338,days),frame(272,insert(25,14,art.royalDays())),
    frame(264,insert(25,17,art.wordDiagram())),frame(262,insert(25,18,art.testimonyScene()))
  ]
}

function generate(check=true) {
  const drawings=plates()
  drawings.forEach((body,i)=>{
    assert(!/script|<image|<foreignObject|href=|onload|undefined|NaN/i.test(body))
    const filename=path.join(dir,'lesson-'+(i+1)+'.svg')
    if(check) assert.equal(fs.readFileSync(filename,'utf8').replace(/\r\n/g,'\n'),body,
      'Run node credo/illustrate.cjs to refresh '+filename)
    else fs.writeFileSync(filename,body,'utf8')
  })
  return drawings.length
}
module.exports=generate
if(require.main===module) console.log('Lesson illustrations',generate(process.argv.includes('--check')))
