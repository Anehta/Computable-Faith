"""Original vector illustrations. Coordinates refer to the frame of each plate."""
from html import escape
import math

INK="#173348"
SEA="#17675e"
FAINT="#e3f0e9"
BLUE="#e2ecf0"
RULE="#b5c9c5"
RUST="#99451f"
TAN="#f9e9d8"
PAPER="#fffef9"
GR="#4d6569"

def frame(h,s,w=650):
    return f'<svg viewBox="0 0 {w} {h}" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">{s}</svg>'

def path(d,stroke=SEA,width=2,fill="none",dash=""):
    return (f'<path d="{d}" fill="{fill}" stroke="{stroke}" stroke-width="{width}" '
            f'stroke-linecap="round" stroke-linejoin="round" stroke-dasharray="{dash or "none"}"/>')

def rect(x,y,w,h,fill=BLUE,r=4,stroke="none",width=1):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{fill}" stroke="{stroke}" stroke-width="{width}"/>'

def dot(x,y,r=7,fill=SEA,stroke="none",width=1):
    return f'<circle cx="{x}" cy="{y}" r="{r}" fill="{fill}" stroke="{stroke}" stroke-width="{width}"/>'

def text(x,y,msg,sz=16,color=INK,bold=500,align="middle"):
    return f'<text x="{x}" y="{y}" font-size="{sz}" font-weight="{bold}" fill="{color}" text-anchor="{align}">{escape(str(msg))}</text>'

def node(x,y,msg,hot=False,r=19):
    col=RUST if hot else SEA
    return dot(x,y,r,TAN if hot else PAPER,col,1.6)+text(x,y+5.5,msg,15,col,650)

def arrow(x,y,a,b,color=SEA,width=2,dr=0):
    dx=a-x;dy=b-y
    ln=math.hypot(dx,dy); u=dx/ln;v=dy/ln
    x+=dr*u;y+=dr*v;a-=dr*u;b-=dr*v
    return path(f"M{x} {y} L{a} {b}",color,width)+path(
        f"M{a-9*u+4.5*v} {b-9*v-4.5*u} L{a} {b} L{a-9*u-4.5*v} {b-9*v+4.5*u}",color,width)

def tag(x,y,msg,w=90,hot=False,h=32):
    return rect(x-w/2,y-h/2,w,h,TAN if hot else FAINT,4)+text(x,y+5,msg,15,RUST if hot else SEA,600)

def cover():
    # A procession of nested arches is interrupted by a tiny point of light.
    gold="#f1c577"
    s=""
    cx=325
    cols=["#32575e","#416965","#507e75","#739888","#9eae8b","#d7bb80","#f4d491"]
    for j,c in enumerate(cols):
        r=286-33*j
        y=310-9*j
        bottom=425-15*j
        s+=path(f"M{cx-r} {bottom} V{y} A{r} {r} 0 0 1 {cx+r} {y} V{bottom}",
                "#102f40",1.2,c)
        s+=path(f"M{cx-r+6} {bottom} V{y} A{r-6} {r-6} 0 0 1 {cx+r-6} {y} V{bottom}",
                "#f2d899",.75)
    # Central aperture and a ridge at dawn
    s+=path("M244 332 V259 A81 81 0 0 1 406 259 V332 Z","none",0,"#ffe3a4")
    s+=dot(325,259,48,"#fff3c6")
    s+=path("M241 301 Q267 277 290 285 Q321 296 341 282 Q370 266 409 300 V336 H241Z","none",0,"#bc7b48")
    s+=path("M241 316 Q309 266 409 313 V335 H241Z","none",0,"#4b7167")
    s+=path("M240 333 Q325 290 410 333Z","none",0,"#153949")
    s+=path("M325 216 V307 M302 241 H348","#153949",4)
    # Fine voussoir lines
    for k in range(19):
        a=math.pi*k/18
        x=math.cos(a);y=math.sin(a)
        s+=path(f"M{cx+285*x:.1f} {310-285*y:.1f} L{cx+89*x:.1f} {256-89*y:.1f}","#153d45",.72)
    s+=path("M39 425 L241 325 H409 L611 425Z","none",0,"#143749")
    for i in range(11):
        t=(i/10)**1.6
        y=325+100*t
        dx=83+203*t
        s+=path(f"M{cx-dx:.2f} {y:.2f} H{cx+dx:.2f}","#ba9f6b",.85)
    s+=path("M321 326 L240 425 H410 L329 326Z","none",0,gold)
    for i in range(11):
        t=(i/10)**1.6
        y=325+100*t;dx=4+81*t
        s+=path(f"M{cx-dx:.2f} {y:.2f} H{cx+dx:.2f}","#6e573d",.8)
    for x in (23,627):
        s+=path(f"M{x} 44 V425","#588580",.8)+dot(x,44,3,gold)
    return frame(442,s)

def diaries():
    xs=[181,299,417,535]
    s="".join(text(x,21,t,15,GR) for x,t in zip(xs,["此前","第一日","第二日","第三日"]))
    for i,y in enumerate([54,96]):
        s+=text(55,y+5,"日记"+("甲乙"[i]),16,INK,600)
        for j,(x,title) in enumerate(zip(xs,["活着","已死","未活",["活着","未活"][i]])):
            s+=tag(x,y,title,106,j==3)
    return frame(124,s+rect(476,31,118,88,"none",11,RUST,1.6))

def chairs():
    s=""
    for j in range(3):
        x=270+j*143
        s+=text(x,19,["能指一把","能指两把不同的","能指三把不同的"][j],14,GR)
    for j in range(3):
        y=43+j*32
        s+=rect(10,y-14,630,28,FAINT if j%2==0 else PAPER)
        for i in range(j+1):
            s+=dot(43+i*27,y,8,SEA)
        for i in range(3):
            s+=text(270+i*143,y+5,"能" if i<=j else "不能",15,SEA if i<=j else GR,600)
    return frame(128,s)

def match():
    s=""
    for row in range(2):
        y=37+row*55
        s+=text(64,y+5,["三把","三万把"][row],16,INK,600)
        for i in range([3,12][row]):
            x=172+i*36
            selected=i in ([0,1] if row==0 else [4,8])
            s+=dot(x,y,11,TAN if selected else PAPER,RUST if selected else RULE,1.35)
            if selected:
                s+=text(x,y+4.5,"乙" if i in [1,8] else "甲",12,RUST,600)
        if row: s+=text(610,y+4,"……",15,GR)
    return frame(126,s+tag(475,36,"甲、乙、甲",176))

def exchange():
    s=path("M126 27 C254 27 392 106 520 106",SEA,2.6)
    s+=path("M126 106 C254 106 392 27 520 27",RUST,2.6)
    s+=node(126,27,"甲")+node(126,106,"乙",True)
    s+=node(520,106,"甲")+node(520,27,"乙",True)
    s+=text(54,71,"对调前",15,GR)+text(596,71,"对调后",15,GR)
    return frame(136,s)

def rooms():
    s=text(298,20,"第一间",15,GR)+text(506,20,"第二间",15,GR)
    for j,y in enumerate([53,108]):
        s+=text(18,y+6,["每间都有人","同一人每间都在"][j],16,INK,600,"start")
        for k in [0,1]:
            x=298+208*k
            s+=rect(x-86,y-23,172,46,BLUE,3)
            b=k==1 and j==0
            s+=node(x,y,"乙" if b else "甲",b,16)
    return frame(138,s)

def filtering():
    s=""
    for j,people in enumerate(["甲乙丙丁","乙丙丁","乙丁","乙"]):
        x=85+160*j
        s+=rect(x-71,10,142,66,BLUE,4)
        for i,ch in enumerate(people):
            s+=node(x+(i-(len(people)-1)/2)*32,43,ch,ch=="乙",14)
        s+=text(x,101,["开始","去掉甲","去掉丙","去掉丁"][j],15,GR)
        if j<3: s+=arrow(x+73,43,x+88,43,GR,1.4)
    return frame(112,s)

def supply():
    s=arrow(107,67,269,29,dr=28)+arrow(107,67,269,105,dr=28)
    s+=arrow(269,29,465,67,dr=28)+arrow(269,105,465,67,dr=28)
    s+=node(107,67,"灯",False,22)+node(269,29,"甲")+node(269,105,"乙")+node(465,67,"电源",True,28)
    s+=text(566,71,"不再往前",15,GR)
    return frame(138,s)

def omitted():
    s=path("M210 8 V155 M434 8 V155",RULE,1)
    s+=node(52,68,"甲")+node(155,68,"乙")
    for y,c in [(30,"甲"),(103,"乙")]:
        s+=arrow(256,68,386,y,dr=20)+node(386,y,c)
    s+=node(256,68,"灯",True)
    for j in range(3):
        x=465+j*60
        s+=node(x,68,str(j+1),False,17)+arrow(x+18,68,x+40,68,SEA,1.5)
    s+=text(637,73,"…",14,GR)
    for x,t in zip([104,322,542],["互不相连","分叉不合","一直向前"]):
        s+=text(x,149,t,15,INK,600)
    return frame(160,s)

def names():
    s=tag(72,48,"甲的别名",118)+tag(253,48,"甲",90)+tag(413,48,"作者",98)+tag(581,48,"朗读者",110,True)
    s+=path("M131 48 H208 M298 48 H364",SEA,2)
    s+=path("M462 48 H526",GR,1.5,"none","3 5")
    return frame(96,s+text(497,27,"待查",14,RUST))

def triangle():
    s=""
    for j,name in enumerate("甲乙丙"):s+=text(268+j*138,20,name,15,GR)
    for i,ls in enumerate(["甲乙","乙丙","甲丙"]):
        y=46+i*34
        s+=rect(8,y-15,634,30,BLUE if i%2==0 else PAPER)
        s+=text(84,y+5,["第一份","第二份","第三份"][i],15)
        for j,name in enumerate("甲乙丙"):
            s+=dot(268+j*138,y,8,SEA if name in ls else PAPER,SEA if name in ls else RULE,1.3)
    return frame(138,s)

def roads(highlight=False):
    pts=[(44,76),(173,31),(173,121),(320,76),(468,31),(468,121),(598,76)]
    edges=[(0,1),(0,2),(1,3),(2,3),(3,4),(3,5),(4,6),(5,6)]
    names=["源", "甲", "机", "乙", "丙","机","收"]
    s=""
    for p,q in edges:
        on=(p,q) in [(0,1),(1,3),(3,5),(5,6)]
        c=RUST if on and highlight else (RULE if highlight else SEA)
        s+=arrow(*pts[p],*pts[q],c,3.3 if on and highlight else 1.6,23)
    for i,((x,y),t) in enumerate(zip(pts,names)):
        if t in ["机","源","收"]:
            s+=rect(x-20,y-18,40,36,BLUE,3)+text(x,y+5,t,15,INK,550)
        else:
            s+=node(x,y,t,i==3)
    return frame(153,s)

def ballot():
    s=""
    for i in range(3):
        x=178+77*i
        y=29+43*i
        for j in range(3):
            ok=(i,j) in [(0,0),(0,1),(1,0),(1,2)]
            s+=rect(144+77*j,y-18,68,36,SEA if ok else BLUE,2)
            s+=text(178+77*j,y+5,"赞成" if ok else "反对",15,"#ffffff" if ok else GR,600 if ok else 450)
        s+=text(104,y+5,"第"+"一二三"[i]+"行",14,GR)
        s+=text(416,y+5,"过" if i<2 else "未过",15,SEA if i<2 else GR,600)
        s+=text(x,162,"过" if i==0 else "未过",15,SEA if i==0 else GR,600)
    s+=path("M378 6 V134 M144 141 H365",RULE,1.4)
    s+=tag(539,73,"按行通过",132)+tag(539,157,"按列未过",132,True)
    return frame(183,s)

def teams():
    s=path("M325 8 V145",RULE,1)
    for j in range(2):
        x=32+j*328
        s+=arrow(x,71,x+107,71,dr=20)
        s+=arrow(x+107,71,x+240,29,dr=20)+arrow(x+107,71,x+240,113,dr=20)
        s+=rect(x-18,54,36,34,BLUE,2)+text(x,76,"源",15)
        s+=node(x+107,71,"乙",True)
        s+=node(x+240,29,"甲")
        if j: s+=node(x+240,113,"丙")
        else: s+=rect(x+222,96,36,34,BLUE,2)+text(x+240,118,"机",15)
        s+=text(x+107,145,["只有含乙的一队成功","两支队伍都能成功"][j],15,GR)
    return frame(157,s)

def delay():
    s=""
    for j,label in enumerate(["生前","已死","送到时"]):
        x=194+j*196
        s+=text(x,22,label,14,GR)
    s+=path("M390 34 V143",RULE,1.7,"none","5 5")
    for i,y in enumerate([60,119]):
        s+=text(8,y+5,["提前录好","当时亲答"][i],15,INK,600,"start")
        if i==0:
            s+=tag(194,y,"说出",88)+arrow(245,y,521,y,RUST,1.8)+tag(581,y,"送到",110,True)
            s+=rect(350,y-14,80,27,PAPER)+text(390,y+5,"等待",14,GR)
        else:
            s+=tag(559,y,"说出并送到",154,True)+text(194,y+5,"尚未发言",14,GR)
    return frame(151,s)

def response():
    s=path("M277 24 V142",GR,1.4,"none","4 5")
    s+=path("M56 79 H277 L431 44 H605",SEA,2.35)
    s+=path("M277 79 L431 114 H605",RUST,2.35)
    s+=text(146,54,"完全相同的旧记录",16,GR)
    s+=text(277,16,"约定时刻",14,GR)
    for x,y,t,k in [(423,44,"蓝",False),(423,114,"红",True)]:
        s+=dot(x,y,7,RUST if k else SEA)+tag(558,y,"回答"+t,123,k)
    s+=dot(277,79,8,PAPER,INK,2)
    return frame(148,s)

def lists():
    s=""
    for x,col in [(238,SEA),(404,RUST)]:
        s+=f'<ellipse cx="{x}" cy="82" rx="164" ry="62" fill="{col}" fill-opacity="0.055" stroke="{col}" stroke-width="1.45"/>'
    s+=text(168,59,"第三日",15,GR)+text(473,59,"第四日",15,GR)
    s+=node(169,98,"甲",False,20)+node(321,82,"乙",True,22)+node(473,98,"丙",False,20)
    return frame(159,s)

def shifts():
    s=text(239,19,"第三日",14,GR)+text(537,19,"第四日",14,GR)
    for i,y in enumerate([54,111]):
        s+=text(12,y+5,["固定一人","允许交接"][i],16,INK,600,"start")
        s+=path(f"M239 {y} H537",SEA if i==0 else RUST,1.6,"none","6 4" if i else "")
        s+=node(239,y,"甲" if i else "乙",not i)+node(537,y,"丙" if i else "乙",not i)
        s+=rect(333,y-14,110,28,PAPER)+text(388,y+5,["同一人","交给另一人"][i],15,GR)
    return frame(141,s)

def third():
    s=""
    for j,day in enumerate(["第一日","第二日","第三日"]):
        s+=text(205+171*j,20,day,15,GR)
    for i,y in enumerate([56,104]):
        s+=text(57,y+5,["情形甲","情形乙"][i],15,GR)
        s+=path(f"M204 {y} H545",RULE,1.5)
        for j in range(3):
            phrase="已死" if j==0 else "未活" if j<=i else "首次活着" if j==i+1 else "仍活着"
            s+=tag(205+j*171,y,phrase,128,j==i+1)
    return frame(131,s)

def dots():
    s=""
    for i,day in enumerate(range(3,10)):
        x=190+68*i
        s+=text(x,21,"第"+"三四五六七八九"[i]+"日",14,GR)
        for y in [55,103]:
            s+=dot(x,y,11,SEA if not i%2 else (RUST if y==55 else PAPER),
                   SEA if not i%2 else RUST,1.4)
            if not i%2:s+=dot(x,y,4,PAPER)
    for y,t in [(55,"每天活着"),(103,"仅回答日活着")]:
        s+=text(12,y+5,t,15,INK,600,"start")
    s+=dot(157,145,6,SEA)+dot(157,145,2.4,PAPER)+text(212,150,"亲自回答",14,GR)
    s+=dot(322,145,6,RUST)+text(375,150,"也活着",14,GR)
    s+=dot(474,145,6,PAPER,RUST,1.3)+text(530,150,"没有生命",14,GR)
    return frame(164,s)

DRAW={"diaries":diaries,"chairs":chairs,"match":match,"exchange":exchange,
      "rooms":rooms,"filter":filtering,"supply":supply,"omitted":omitted,"names":names,
      "triangle":triangle,"routes":roads,"delta":lambda:roads(True),"ballot":ballot,
      "teams":teams,"delay":delay,"response":response,"lists":lists,"shifts":shifts,
      "third":third,"dots":dots}
