"""Original vector illustrations. Coordinates refer to the frame of each plate."""
from html import escape
import math

INK="#173348"
SEA="#03665e"
FAINT="#e3f0e9"
BLUE="#e2ecf0"
RULE="#b5c9c5"
RUST="#99451f"
TAN="#f9e9d8"
PAPER="#fffdf7"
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
    # One point, three interchangeable positions, and two timelines diverging.
    ink="#122a39";gold="#f3ca81";teal="#96d7c4";muted="#41646b"
    cx,cy=325,214
    s=""
    for n in range(7):
        r=114+13*n
        s+=dot(cx,cy,r,"none",["#526e72","#466971","#3b5b68","#345563","#2a4a58","#254553","#21404d"][n],.85)
    s+=path("M 325 2 V 426 M 18 214 H 632",muted,.9)
    for d in range(0,360,6):
        t=math.radians(d)
        def pt(r):return (cx+math.sin(t)*r,cy-math.cos(t)*r)
        x,y=pt(198)
        a,b=pt(207 if d%30 else 214)
        s+=path(f"M{x} {y}L{a} {b}",gold if d%30==0 else "#65928e",1.1)
    pts=[(325,95),(222,273.5),(428,273.5)]
    for n,(x,y) in enumerate(pts):
        a,b=pts[(n+1)%3]
        s+=path(f"M{x} {y} L{a} {b}",teal,1.45)
    for x,y in pts:
        s+=dot(x,y,75,"none","#789e96",1.15)+dot(x,y,12,ink,teal,1.5)+dot(x,y,4.5,teal)
    for i in range(8):
        s+=dot(27+i*30,214,4.3,ink if i in (4,5) else gold,gold,1.35)
    s+=path("M 231 214 H 325 C 437 214 442 137 554 137 H 624",gold,2.2)
    s+=path("M 325 214 C 437 214 442 291 554 291 H 624",gold,1.7,"none","5 7")
    for x in [564,594,624]:
        s+=dot(x,137,5.4,gold,gold,1)+dot(x,291,5.4,ink,gold,1.45)
    s+=dot(cx,cy,20,ink,gold,1.4)
    s+=path("M 325 182 V 246 M 300 214 H 350",gold,1.45)+dot(cx,cy,6,gold)
    return frame(430,s)

def strip(y,values,label="",x=137,step=63,size=36,nums=None):
    s=text(10,y+5,label,15,INK,610,"start") if label else ""
    if len(values)>1:s+=path(f"M{x} {y}h{(len(values)-1)*step}",RULE,1.7)
    for i,v in enumerate(values):
        z=x+step*i
        s+=rect(z-size/2,y-size/2,size,size,SEA if v else PAPER,5,SEA if v else GR,1.55)
        s+=text(z,y+5,"亮" if v else "暗",15,PAPER if v else GR,600)
        if nums is not None:s+=text(z,y+size/2+17,nums[i],13,GR)
    return s

def exchange():
    s=""
    for u,label in [(0,"原来的姓名"),(343,"交换以后")]:
        s+=rect(u+5,5,296,128,FAINT,8)+text(u+153,32,label,15,SEA,600)
        for i,name in enumerate(["甲","乙"] if not u else ["乙","甲"]):
            x=u+87+129*i
            s+=dot(x,69,19,PAPER,SEA,1.6)+dot(x-5,62,3,BLUE)+text(x,116,name,16,INK,640)
        s+=text(u+151,76,"不同",14,GR)
    s+=arrow(306,67,342,67,RUST)
    return frame(138,s)

def reset():
    s=""
    for i,(name,y) in enumerate(zip("甲乙丙",[29,80,131])):
        s+=node(93,y,name)+arrow(116,y,292,80,SEA,1.55)
    s+=node(317,80,"甲",True,22)+arrow(344,80,539,80,RUST)
    s+=text(435,64,"再做一次变换",14,RUST)+node(565,80,"乙",False,22)
    s+=tag(208,28,"全送到甲",92)
    return frame(160,s)

def play():
    s=""
    for i,n in enumerate("甲乙丙"):
        x=246+145*i
        s+=text(x,22,n,16,SEA,660)
    for i,(a,name) in enumerate(zip([[1,1,0],[0,1,1],[1,0,1]],["第一幕","第二幕","第三幕"])):
        y=50+i*39
        s+=rect(48,y-17,554,34,FAINT if i!=1 else BLUE,4)+text(117,y+5,name,15,INK,550)
        for j,v in enumerate(a):s+=dot(246+145*j,y,9,SEA if v else PAPER,SEA if v else RULE,1.5)
    return frame(151,s)

def color():
    s=rect(31,8,255,117,BLUE,8)+rect(379,8,238,117,FAINT,8)
    for x,ch in [(102,"甲"),(215,"乙")]:
        s+=node(x,48,ch)+rect(x-24,80,48,26,"#386d97",5)+text(x,99,"蓝",15,PAPER)
    s+=arrow(299,66,366,66)
    s+=rect(419,26,158,52,"#386d97",6)+text(498,59,"蓝",22,PAPER,600)+text(498,108,"只读到一种颜色",15)
    return frame(135,s)

def third():
    s=""
    for x,a,b,cap in [(5,"甲","乙","原来挑甲"),(343,"乙","甲","交换名字后")]:
        s+=rect(x,4,301,143,FAINT,7)+text(x+151,30,cap,15,INK,600)
        s+=node(x+57,72,a)+text(x+94,77,"和",15)+node(x+132,72,b)+arrow(x+158,72,x+218,72)
        s+=node(x+245,72,a,True)+text(x+151,128,"输出按姓名移动到"+a,14,RUST,550)
    return frame(152,s)

def names():
    s=""
    for i,seq in enumerate([[0,1,2],[0,2,1]]):
        u=6+i*337
        s+=rect(u,4,300,174,FAINT,8)
        for j,l in enumerate("甲乙丙"):
            y=36+56*j
            s+=node(u+58,y,l,j==0)+node(u+242,y,"一二三"[j],j==0)
            s+=arrow(u+81,y,u+219,36+56*seq[j],RUST if j==0 else SEA,1.65)
    return frame(183,s)

def merge():
    s=node(60,67,"甲")+node(210,67,"乙",True)+node(60,133,"丙")
    s+=arrow(84,67,185,67,RUST)+text(135,50,"列入",14,RUST)+arrow(264,92,363,92)
    s+=text(313,71,"分成两组",15,GR)+rect(388,35,133,111,FAINT,8,SEA,1.4)
    s+=node(423,90,"甲")+node(485,90,"乙",True)+node(601,90,"丙")
    s+=path("M420 35 C386 -4 533 -4 491 29",RUST,1.8)+arrow(502,18,488,33,RUST,1.8)
    s+=text(454,133,"本组入选",14,RUST,610)
    return frame(165,s)

def wires():
    s=""
    for i in range(2): s+=tag(110,50+70*i,("一号温度计","二号温度计")[i],132)
    for i in range(3):s+=tag(535,28+56*i,"屏幕"+"甲乙丙"[i],106,True)
    for i in range(3):s+=arrow(178,[50,50,120][i],477,28+56*i,SEA,1.7)
    return frame(169,s)

def diagonal():
    s=""
    for i in range(3): s+=text(292+i*99,18,"一二三"[i]+"号",14,GR)
    for j,row in enumerate([[1,0,1],[0,0,1],[1,1,1],[0,1,0]]):
        y=42+j*30+(7 if j==3 else 0)
        s+=text(137,y+5,["第一题","第二题","第三题","新题"][j],15,RUST if j==3 else INK,600)
        if j==3:s+=path("M85 120 H570",RULE,1)
        for i,v in enumerate(row):
            col=RUST if j==3 else SEA if i==j else GR
            s+=rect(249+99*i,y-13,86,26,TAN if j==3 else FAINT if i==j else PAPER,4)
            s+=text(292+99*i,y+5,"是" if v else "否",15,col,620 if j==3 or i==j else 400)
    return frame(163,s)

def actions():
    s=""
    for j,(a,b,n) in enumerate([("加一","翻倍",4),("翻倍","加一",3)]):
        y=42+j*70
        s+=node(56,y,1)+node(325,y,2)+node(594,y,n,True)
        for i,label in enumerate([a,b]):
            u=269*i
            s+=arrow(80+u,y,300+u,y)+tag(190+u,y,label,76)
    return frame(154,s)

def machine():
    s=text(72,39,"完整状态",15,INK,600)+text(72,112,"当天读数",15,INK,600)
    for i,val in enumerate([1,0,0,1]):
        x=172+139*i
        s+=node(x,34,i)+arrow(x,56,x,82,RULE,1.6)
        if i<3:s+=arrow(x+25,34,x+114,34,SEA,1.6)
        s+=tag(x,109,"亮" if val else "暗",68,not val)
    return frame(138,s)

def repeat():
    s=strip(65,[1,0,0,1,0,0,1,0,0],x=73,step=63,size=38,nums=[0,1,2]*3)
    for i in range(3):
        a=73+189*i
        s+=text(a+63,21,"第"+"一二三"[i]+"圈",14,SEA,600)
        s+=path(f"M{a-21} 35 v-5 h168 v5",RULE,1.2)
    return frame(116,s)

def counter():
    s=""
    for i in range(4):
        x=94+i*150
        s+=node(x,63,i,i in (1,2),23)
        s+=text(x,123,"亮" if i in (0,3) else "暗",16,SEA if i in (0,3) else RUST,650)
        if i<3:s+=arrow(x+29,63,x+121,63)
    s+=path("M528 44 C470 -3 622 -3 565 42",SEA,1.9)+arrow(574,29,562,44)
    return frame(138,s)

def scale(count,x,dx):
    return "".join(text(x+i*dx,22,["零","一","二","三","四","五","六","七","八"][i],14,GR) for i in range(count))

def wheel():
    s=rect(427,1,58,204,TAN,5)+scale(8,126,66)
    s+=strip(62,[1,0,0,1,1,1,1,1],"停表",126,66,37,[0,1,2,3,3,3,3,3])
    s+=strip(150,[1,0,0,1,1,0,0,1],"转盘",126,66,37,[0,1,2,3,0,1,2,3])
    s+=text(31,22,"日期",14,GR)
    return frame(210,s)

def integer():
    s=arrow(18,54,626,54)
    for i in range(9):
        x=60+64*i
        s+=dot(x,54,6,PAPER if i!=3 else RUST,RUST if i==3 else SEA,1.9)
        s+=text(x,87,i-3,16,RUST if i==3 else INK,600)
    s+=text(252,25,"起点",15,RUST,600)+text(498,25,"每次加一",15,SEA,600)
    return frame(106,s)

def hidden():
    s=rect(250,0,71,157,BLUE,5)
    for i in range(7):s+=text(138+i*74,19,["前二","前一","零","一","二","三","四"][i],14,GR)
    s+=strip(56,[1,1,1,0,0,1,1],"开关打开",138,74,37)
    s+=strip(122,[1,1,1,0,0,0,0],"开关关闭",138,74,37)
    return frame(160,s)

def line():
    s=""
    for i in range(8):
        x=52+i*78
        s+=node(x,61,i,i in (1,2,5,6))
        if i<7:s+=arrow(x+22,61,x+54,61)
        s+=text(x,111,"暗" if i in (1,2,5,6) else "亮",15,RUST if i in (1,2,5,6) else SEA,650)
    s+=text(52,21,"乙起点",14,GR,610)+text(364,21,"甲起点",14,GR,610)+text(598,21,"停住",14,GR,610)
    return frame(125,s)

def tails():
    s=""
    for i in range(4):
        y=31+i*47
        v=[1,0,0]+[1]*8
        s+=strip(y,v[i:i+7],"从第"+"零一二三"[i]+"格",135,67,32)
        s+=text(604,y+4,"……",18,GR)
    return frame(202,s)

def fork():
    s=strip(87,[1,0,0],"乙的记录",126,75,35)
    s+=path("M296 87 C343 87 336 36 389 36",SEA,2)+path("M296 87 C343 87 336 138 389 138",RUST,2)
    s+=strip(36,[1,1,1],x=407,step=68,size=35)+strip(138,[0,0,0],x=407,step=68,size=35)
    s+=text(476,86,"从第三日起",15,GR,610)+text(601,41,"……",16,SEA)+text(601,143,"……",16,RUST)
    return frame(175,s)

DRAW={k:globals()[k] for k in "exchange reset play color third names merge wires diagonal actions machine repeat counter wheel integer hidden line tails fork".split()}

def separate():
    s=rect(74,5,515,62,FAINT,6)+rect(74,75,515,62,BLUE,6)
    for i,letters in enumerate(["甲","乙"]):
        y=36+i*70
        s+=text(38,y+5,letters,15,INK,610)
        for j,state in enumerate([1,0,0,1]):
            x=127+j*118
            s+=dot(x,y,19,SEA if state else PAPER,SEA if state else GR,1.3)
            s+=text(x,y+5,str(i*4+j+1),15,PAPER if state else GR,640)
            if j<3:s+=arrow(x+24,y,x+93,y,GR,1.35)
        s+=text(547,y+5,"4 个",14,INK,630)
    return frame(142,s)

DRAW["separate"]=separate
