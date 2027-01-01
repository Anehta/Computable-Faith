/* A short visual route through all five books. The pictures are examples,
   not claims about events. All the prose is drawn from the study edition. */
const pictureRoute=(volume,id=S.id)=>'first'+(id?'/'+id:'')+(volume>1?'/'+volume:'')
const readerRoute=()=>S.view==='first'?pictureRoute(S.picture):S.view+(S.id?'/'+S.id:'')
const pictureMarks=[
  '<path d="M2 7h8l-1 12H4zM14 4h8l-1 12h-6zM3 12q2-2 6 0m6-3q3-2 6 0"/>',
  '<path d="M2 19h20M5 16a7 7 0 0 1 14 0M12 2v3m8 2-2 2M4 7l2 2M1 13h2m18 0h2"/>',
  '<path d="M4 16 2 6l6 5 4-7 4 7 6-5-2 10zM5 20h14"/>',
  '<path d="M2 7q5-1 10 2 5-3 10-2v12q-5-1-10 2-5-3-10-2ZM12 9v12m0-19v3M6 3l1 1m11-1-1 1"/>',
  '<path d="M12 16H8l-5 4v-6Q1 12 1 9q0-6 8-6t8 6q0 5-5 7Zm6-6q5 1 5 5 0 3-2 4v4l-5-3h-4l-2-1M6 8h6m-6 3h4"/>'
]
function pictureTabs() {
  return `<nav aria-label="${attr(raw('volumes'))}" class="picture-tabs" dir="ltr">${VOL_NAMES.map((k,i)=>{
    const n=i+1
    return `<a href="#${routeTag()}/${pictureRoute(n)}" data-picture="${n}" title="${attr(raw(k))}" aria-label="${n} · ${attr(raw(k))}"${S.picture===n?' aria-current="page"':''}>
      <svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">${pictureMarks[i]}</svg>${n}</a>`
  }).join('')}</nav>`
}
function pictureFooter() {
  const n=S.picture
  return `<div class="picture-footer">
    ${n>1?to(pictureRoute(n-1),icon('prev')+text('previous')+' '+numeral(n-1),'underlined'):'<span></span>'}
    ${n<5?to(pictureRoute(n+1),text('next')+' '+numeral(n+1)+icon('arrow'),'button solid'):
    to(pictureRoute(1),icon('reset')+text('again'),'button outline')}</div>`
}
const studyIllustration=(w,h,svg)=>`<svg width="${w}" height="${h}" viewBox="0 0 ${w} ${h}" aria-hidden="true">${svg}</svg>`
const diagramText=(x,y,t,size=26,colour='#13473f')=>`<text x="${x}" y="${y}" text-anchor="middle" font-family="Georgia,serif" font-size="${size}" font-weight="bold" fill="${colour}">${t}</text>`
const crossMark=(x,y,s=1,color='#fff9de')=>`<path transform="translate(${x} ${y}) scale(${s})" d="M-4 -24h8v16h15v8H4v28h-8V0h-15v-8h15z" fill="${color}"/>`
const starMark=(x,y,s=1,color='#ffdf88')=>`<path transform="translate(${x} ${y}) scale(${s})" d="M0-12 2.8-3 10 0 2.8 3 0 12-2.8 3-10 0-2.8-3Z" fill="${color}"/>`
const illustratedArrow=(x,y,len=45,color='#1b6357')=>`<path d="M${x} ${y}h${len}m-12-12 12 12-12 12" fill="none" stroke="${color}" stroke-width="5.5" stroke-linecap="round" stroke-linejoin="round"/>`
const picturePine='#175c52', pictureGold='#a05b19'
function calendarPanel(day,life) {
  if (life===null) return studyIllustration(180,136,
    '<rect x="3" y="3" width="174" height="130" rx="18" fill="#faf4e3" stroke="#b98a49" stroke-width="3" stroke-dasharray="7 6"/>'+diagramText(90,93,'?',74,pictureGold))
  const night=day===2
  const sky=night?'#263f57':day===1?'#e6c6a3':'#f8dda4'
  const tomb=`<path d="M23 113Q14 88 30 61Q46 44 75 51L110 56Q134 60 137 90L143 117Z" fill="${night?'#778083':'#a88c70'}"/>
    <path d="M25 103Q31 65 49 57L84 56Q42 63 43 107Z" fill="${night?'#8a958e':'#c5a583'}"/>
    <path d="M60 113V90q0-22 23-22t23 22v23" fill="#3b3830"/>
    <circle cx="${life?36:85}" cy="91" r="26" fill="${night?'#586267':'#827664'}" stroke="${night?'#87979d':'#b5a78e'}" stroke-width="4"/>
    <path d="M0 113Q45 107 86 113T180 112v24H0Z" fill="${night?'#344c49':'#897b52'}"/>`
  const person=`<circle cx="128" cy="48" r="34" fill="#fff0bd"/>
    <path d="M142 96v21m-23-21v21" stroke="#352d2d" stroke-width="7" stroke-linecap="round"/>
    <path d="M128 58l24 43-22 5-23-3 12-43z" fill="#e7ddbc"/>
    <path d="M117 55Q113 66 104 71L90 58M138 57Q152 74 161 54" fill="none" stroke="#9a592d" stroke-width="7" stroke-linecap="round"/>
    <path d="M116 55q12-7 24 0l10 16-7 9-9-10 8 31-31-2 6-32-7 9-9-7Z" fill="#1a6858"/>
    <path d="M121 52l7 22 8-22" fill="#f8d27b"/>
    <circle cx="128" cy="41" r="12" fill="#b57344"/>
    <path d="M115 43q-4-16 12-17t13 17l-6-9q-6 6-15 5z" fill="#402c25"/>`
  const horizon=night?`<path d="M128 10a20 20 0 1 0 17 25q-27 3-17-25" fill="#fae7a1"/>${starMark(37,23,.8)+starMark(80,31,.5)+starMark(94,11,.44)}`:
    `<circle cx="${day===1?46:126}" cy="${day===1?64:49}" r="26" fill="#d89035"/>`
  return studyIllustration(180,136,`<rect width="180" height="136" rx="14" fill="${sky}"/>${horizon}
    <path d="M0 75Q42 52 85 77T180 66V136H0Z" fill="${night?'#405962':'#bca46b'}"/>
    <path d="M0 93Q63 115 180 84V136H0Z" fill="${night?'#314043':'#93854b'}"/>${tomb}${life?person:''}`)
}
function twoDiaries() {
  const day=['dayOne','dayTwo','dayThree']
  return `<div class="day-chart" dir="ltr">
    <span></span>${day.map((k,i)=>`<b title="${attr(raw(k))}">${i+1}</b>`).join('')}
    ${['firstAccount','secondAccount'].map((book,j)=>`<b title="${attr(raw(book))}">${j?'B':'A'}</b>${day.map((k,i)=>{
      const life=i===2?(S.reveal?!j:null):false
      const state=life===null?'unknown':life?'alive':'dead'
      return `<div class="day-cell" data-state="${state}">${calendarPanel(i+1,life)}
        <span dir="auto">${life===null?'?':text(state)}</span></div>`
    }).join('')}`).join('')}
  </div>`
}
function kingPortrait(x,first) {
  const skin=first?'#a36542':'#e7ac72',hair=first?'#352725':'#69402b',cloak=first?picturePine:'#a75236'
  return `<g transform="translate(${x},0)">
    <path d="M-79 195V84l12-12v-5Q-65 31 0 30q65 1 67 37v5l12 12v111Z" fill="#b48042"/>
    <path d="M-61 181V71Q-59 43 0 41q59 2 61 30v110Z" fill="#e4c289"/>
    <path d="M-49 178V80Q-46 52 0 51q46 0 49 29v98Z" fill="#f2dba7"/>
    <path d="M-57 183q7-60 42-61h30q35 1 42 61" fill="${cloak}"/>
    <path d="m-27 126 27 24 27-24 8 6-35 33-35-33z" fill="#f5c464"/>
    <path d="M-12 112v15l12 13 12-13v-15z" fill="${skin}"/>
    <path d="M-29 91q-5-29 8-35q20-12 41 0q15 8 10 37l2 24h-64z" fill="${hair}"/>
    <circle cx="-26" cy="97" r="6" fill="${skin}"/><circle cx="26" cy="97" r="6" fill="${skin}"/>
    <path d="M-26 86v8q1 32 26 32t26-32v-8q-5-18-26-17t-26 17Z" fill="${skin}"/>
    <path d="M-28 93V76Q-2 54 28 76L26 92 13 79Q0 87-22 85l-4 8Z" fill="${hair}"/>
    ${first?'':`<path d="M-26 96q3 16 19 12 8-5 16 0 15 4 17-12-1 34-26 39-25-6-26-39" fill="${hair}"/>`}
    <g fill="#302321"><circle cx="-11" cy="96" r="2.5"/><circle cx="11" cy="96" r="2.5"/></g>
    <path d="M-7 110Q0 115 7 110" stroke="${first?hair:'#fac995'}" fill="none" stroke-linecap="round" stroke-width="2.8"/>
    <path d="M-27 72l-6-29 18 14L0 35l15 22 18-14-6 29z" fill="#f6bd48" stroke="#8e5916" stroke-width="3"/>
    <path d="m0 51 6 9-6 7-6-7z" fill="${cloak}"/>
    <path d="M-81 196v-42h29v31H52v-31h29v42z" fill="#996532"/>
    <path d="M-81 152h29m104 0h29" stroke="#deb363" stroke-width="9" stroke-linecap="round"/>
    ${diagramText(0,231,first?'A':'B',31,cloak)}</g>`
}
function royalDays() {
  return studyIllustration(630,245,[0,1,2].map(i=>{
    const x=107+i*208
    return diagramText(x,26,i+1)+kingPortrait(x,i!==1||S.king)
  }).join(''))
}
// The scroll points to the Word in John 1:1. The curved arrow is the proposed
// self-creation step. Removing the general rule leaves the step undecided.
function wordDiagram() {
  const scroll=(x,y)=>`<g transform="translate(${x} ${y})">
    <path d="M-45-57Q-61-56-61-40v65h11v24h79q23 1 23-20v-69q0-17 13-17z" fill="#9f6738"/>
    <path d="M-44-55h101q-10 3-10 17v68q0 17-12 17h-80v-85q1-12-12-17z" fill="#fff4ce" stroke="#9f6738" stroke-width="3"/>
    <path d="M-58 30h89q-4 9 6 17h-82q-13-1-13-17Z" fill="#e7bf79" stroke="#9f6738" stroke-width="3"/>
    ${crossMark(0,-14,.99,picturePine)}${diagramText(0,91,'1:1',27)}</g>`
  const world=`<g transform="translate(482,114)">
    <circle r="85" fill="#214b53"/>
    <circle cx="0" cy="-4" r="51" fill="#77b6bd"/>
    <path d="M-48-20q13-28 38-33l22 2-13 15 5 9-23 8-4 15 15 16-14 16-7-17-18-11zM12 44 2 28l4-21 17-6-4-14 16-13 11 11v23q-6 25-34 36Z" fill="#87a957"/>
    ${starMark(-53,-46,.87)+starMark(26,-65,.59)+starMark(63,-10,.81)+starMark(-64,17,.6)+starMark(0,65,.61)}
    </g>`
  const feedback=S.exception?diagramText(92,96,'?',76,pictureGold):
    `<path d="M70 105l44 44m0-44-44 44" stroke="#aa4936" stroke-width="12" stroke-linecap="round"/>`
  return studyIllustration(630,230,`${world}${scroll(193,105)}
    ${illustratedArrow(280,108,85)}${diagramText(320,88,'01',23,pictureGold)}
    <path d="M166 162C126 220 43 208 43 123S100 29 125 56m-18 2 18-2-2-18" fill="none" stroke="${S.exception?'#b48441':'#175c52'}" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" ${S.exception?'stroke-dasharray="8 13"':''}/>
    ${feedback}${diagramText(70,223,'03',22,pictureGold)}`)
}
function testimonyScene() {
  const left=`<path d="M8 218q5-58 39-65l42-3q44 2 53 68z" fill="#1a6559"/>
    <path d="M41 157l26 60 33-61" fill="#ece1c0"/>
    <path d="M55 122v38q20 14 31-3v-33" fill="#a16147"/>
    <path d="M40 95q0-37 35-32t35 28v13l9 17-11 3q-2 27-21 25l-31-7q-16-7-16-47" fill="#ba7751"/>
    <path d="M58 113q-12-8-15 1t13 17l-17 23q-12-16-13-54 0-34 31-44 35-9 58 23l-4 17-15-12q-8 21-38 17Z" fill="#3e302f"/>
    <circle cx="97" cy="103" r="3" fill="#362929"/><path d="M98 133l8-2" stroke="#47312b" stroke-width="3" stroke-linecap="round"/>`
  const speech=`<path d="M122 97 139 68V30q0-21 23-21h100q25 1 25 23v90q0 23-22 23h-105q-21 0-21-22V99Z" fill="#fffcf1" stroke="#937349" stroke-width="3"/>`
  const living=(x,y,s)=>`<g transform="translate(${x} ${y}) scale(${s})">
    <circle r="58" fill="#e0a23e"/>${crossMark(0,-5,1.36)}
    <path d="M-62 53q2-33 39-24 12 3 23 25 4-25 21-29 31-8 44 24-44-7-64 15-17-23-63-11" fill="#39745c"/>
    </g>`
  const trusted=S.testimony
  return studyIllustration(630,226,`${left}${speech}${living(215,75,.81)}
    <path d="M306 107H411" stroke="#c89f64" stroke-width="5" ${trusted?'':'stroke-dasharray="7 11"'}/>
    <path d="M399 94l13 13-13 13" fill="none" stroke="#c89f64" stroke-width="5"/>
    <circle cx="351" cy="107" r="30" fill="${trusted?picturePine:'#f2dda8'}"/>
    ${trusted?'<path d="m338 109 10 9 18-24" stroke="#fff7dc" stroke-width="7" fill="none" stroke-linecap="round"/>':diagramText(351,121,'?',44,pictureGold)}
    <rect x="432" y="20" width="169" height="178" rx="84" fill="${trusted?'#f6e2af':'#fdf9ea'}" stroke="#ccad75" stroke-width="3" ${trusted?'':'stroke-dasharray="6 8"'}/>
    ${trusted?living(516,106,1.15):diagramText(516,137,'?',94,pictureGold)}`)
}
const pictureLessons={
  2:{
    refs:['1CO 15:3-8','JHN 20:1-2'],
    lead:['book2a'], prompts:['book2c','book2d','tomb5'],
    links:[['p/A0','pA0'],['c/R06','cR06']]
  },
  3:{
    refs:['2SA 7:12-16','LUK 1:32-33'],
    lead:['book3a','book3b'], prompts:['book3c','book3d'],
    links:[['q/21','q21'],['title','whyTitle']]
  },
  4:{
    refs:['JHN 1:1-3','JHN 1:14'],
    lead:['book4a','book4b'], prompts:['book4c','book4d','wordLimit'],
    links:[['c/C01','cC01'],['q/09','q09']]
  },
  5:{
    refs:['LUK 24:39-43','JHN 1:32-34','LUK 2:26'],
    lead:['evidence1','evidence2'], prompts:['evidence4','book5c','book5d'],
    links:[['c/R10','cR10'],['title','whyTitle']]
  }
}
function illustrate(n) {
  const control=(k,on,off)=>button('bookToggle',icon('reset')+text(S[k]?off:on),'button outline',
    `data-key="${k}" id="toggle-${k}" aria-pressed="${!!S[k]}"`)
  const answer=(k,ok)=>`<div class="proposition">${reading(k)}${status(ok,'trueNow','falseNow')}</div>`
  let artwork,controls,response
  if (n===2) {
    artwork=twoDiaries()
    controls=control('reveal','dayThree','again')
    response=S.reveal?reading('book2b'):reading('book2c')
  } else if (n===3) {
    artwork=royalDays()
    controls=control('king','oneKing','switchKings')
    response=answer('reasonOne',true)+answer('reasonTwo',S.king)
  } else if (n===4) {
    artwork=wordDiagram()
    controls=control('exception','wordException','wordRule')
    response=`<div class="row">${tag('p','01')}${tag('p','03')}</div>${reading(S.exception?'wordChange':'wordBoth')}`
  } else {
    artwork=testimonyScene()
    controls=`<label class="check-line"><input type="checkbox" data-change="testimony" id="testimony" ${S.testimony?'checked':''}>${reading('evidence3')}</label>`
    response=status(S.testimony)
  }
  return `<div class="lesson-art" dir="ltr">${artwork}</div>
    <div class="picture-controls">${controls}</div>
    <div class="picture-answer" role="status">${response}</div>`
}
function updatePicture() {
  $('picture-activity').innerHTML=illustrate(S.picture)
}

function sharingScene(equal) {
  const robe=(x,y,color,hair,skin,mirror)=>`<g transform="translate(${x},${y}) scale(${mirror?-1:1},1)">
    <path d="M-40 62 Q-36 17 -12 15 L13 15 Q39 18 43 62" fill="${color}"/>
    <path d="M-11 12v15q13 12 21 0V10" fill="${skin}"/>
    <path d="M-18 -2q-2-19 17-23q21-2 21 21l-1 11q-4 16-16 16q-16-1-21-25" fill="${skin}"/>
    <path d="M-15 15q-14-22-1-37q21-17 34 4l4 12q-13-5-16-14q-2 11-19 13z" fill="${hair}"/>
    <path d="M6 0q4-3 8 0M-5 1q4-3 7 0M5 12q4 3 8-1" stroke="${hair}" fill="none" stroke-width="1.7" stroke-linecap="round"/>
    <path d="M-19 23L-4 61H1L-13 21M22 24L11 61H7L17 22" opacity=".35" fill="#ffe6a8"/>
  </g>`
  const cup=(x)=>`<g transform="translate(${x},110)" stroke="#234b46" stroke-width="2.4" stroke-linejoin="round">
    <path d="M-15 0h30l-4 28H-11z" fill="#fffbeb"/>
    <path d="M-12 8q5-3 12 0t12-1l-3 19h-18" stroke="none" fill="#5dabb3"/>
    <path d="M-17 0h34" stroke-width="3.4" stroke-linecap="round"/>
  </g>`
  return `<div class="scene" dir="ltr"><svg viewBox="0 0 280 165" aria-hidden="true">
    <path d="M14 99a126 96 0 1 1 252 0" fill="#eee4ce"/>
    <circle cx="140" cy="47" r="26" fill="#e2ac56"/>
    <path d="M140 30v36m-13-23h26" fill="none" stroke="#fff8da" stroke-width="5"/>
    ${robe(66,42,'#1c6357','#412f2f','#c68861',false)}
    ${robe(214,42,'#b76143','#4a3030','#e5ad78',true)}
    <rect x="7" y="99" width="266" height="55" rx="7" fill="#e4c48f"/>
    <path d="M7 146h266" stroke="#b78350" stroke-width="2"/>
    ${equal?cup(66)+cup(214):cup(47)+cup(85)}
  </svg><div class="scene-numbers"><b>${equal?1:2}</b><b>${equal?1:0}</b></div>
  <div class="scene-people"><b>A</b><b>B</b></div></div>`
}
