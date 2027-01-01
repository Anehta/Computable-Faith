"""Original vector figures for the Chinese report. All dimensions in layout units."""
from html import escape
from math import cos, sin, pi

ink="#143b39"
teal="#116756"
clay="#a43d21"
gold="#987037"


def svg(body,h,key,title):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-label="{escape(title)}" '
            f'viewBox="0 0 660 {h}" class="{key}"><title>{escape(title)}</title>'+body+'</svg>')


def circ(x,y,r,stroke,fill="none",w=1):
    return f'<circle cx="{x}" cy="{y}" r="{r}" stroke="{stroke}" stroke-width="{w}" fill="{fill}"/>'


def line(x,y,u,v,c=teal,w=1,extra=""):
    return f'<path d="M{x} {y} L{u} {v}" fill="none" stroke="{c}" stroke-width="{w}" {extra}/>'


def txt(x,y,s,c=ink,size=14,anchor="middle",bold=500):
    return f'<text x="{x}" y="{y}" text-anchor="{anchor}" font-size="{size}" fill="{c}" font-weight="{bold}">{escape(s)}</text>'


def plate():
    # The same orbit is seen from two locations. Their common axis holds a cross.
    out=[]
    for sign in [-1,1]:
        color=teal if sign==-1 else gold
        x=330+sign*102
        for k in range(1,25):
            out.append(circ(x,204,8.1*k,color,"none",.54 if k%4 else 1.05))
        for k in range(60):
            a=pi*k/30
            out.append(line(round(x+199*cos(a),2),round(204+199*sin(a),2),
                            round(x+(206 if k%5==0 else 202)*cos(a),2),
                            round(204+(206 if k%5==0 else 202)*sin(a),2),color,.87))
        out.append(circ(x,204,13,color,"#f9f5e9",1.3))
        out.append(circ(x,204,5,"none",color))
    out.append(circ(330,204,62,"#f9f5e9","#f9f5e9",5))
    out.append(circ(330,204,60,clay,"none",1))
    out.append(line(330,160,330,249,clay,3))
    out.append(line(301,191,359,191,clay,3))
    for x,s in ((228,"我"),(432,"邻舍")):
        out.append(txt(x,435,s,ink,16))
    return svg("".join(out),475,"plate","两个不同的中心，交叠的圆与十字架")


def arrows(key,items,sub=""):
    ident="arr"+key
    body=f'<defs><marker id="{ident}" markerWidth="7" markerHeight="7" refX="6" refY="3" orient="auto"><path d="M0 0L6 3L0 6Z" fill="#6e897d"/></marker></defs>'
    n=len(items)
    w=(650-32*(n-1))/n
    for i,(a,b) in enumerate(items):
        x=5+(w+32)*i
        c=clay if i==n-1 else teal
        bg="#faeee6" if i==n-1 else "#ecf2ea"
        body+=f'<rect x="{x}" y="5" width="{w}" height="80" rx="4" fill="{bg}" stroke="{c}" stroke-width=".7"/>'
        body+=txt(x+w/2,39,a,c,16,"middle",600)+txt(x+w/2,64,b,ink,13)
        if i<n-1:
            body+=line(x+w+3,45,x+w+28,45,"#6e897d",1.2,f'marker-end="url(#{ident})"')
    if sub:
        body+=txt(330,114,sub,ink,13)
    return svg(body,122 if sub else 92,"row","，".join(a+"，"+b for a,b in items))


def marked():
    o=""
    for off,now,other in [(0,"甲","乙"),(336,"乙","甲")]:
        o+=line(off+61,71,off+258,71,"#b3c6ba",1.4)
        for x,s,c,me in [(off+61,now,clay,True),(off+258,other,teal,False)]:
            o+=circ(x,71,35,c,"#fffdf7",1.3)+txt(x,77,s,c,18)
            if me:
                o+=circ(x,71,41,c,"none",1)+txt(x,20,"我",clay,14)
            o+=txt(x,134,"只顾自己" if me else "他者",c,14)
        o+=txt(off+160,59,"同一程序",ink,13)
    o+=line(330,24,330,134,"#acbdb1",.8,'stroke-dasharray="3 5"')
    return svg(o,148,"marked","甲与乙对换时，双圈所指的我也随之移动。")


def triangle():
    o=""
    for x,n in [(158,3),(500,4)]:
        pts=[(round(x+77*cos(a),1),round(91+77*sin(a),1)) for a in (2*pi*k/n-pi/2 for k in range(n))]
        for i,p in enumerate(pts):
            for j,q in enumerate(pts[:i]):
                o+=line(*p,*q,teal if j+i!=1 else clay,1.5)
        for i,(u,v) in enumerate(pts):
            c=clay if i<2 else teal
            o+=circ(u,v,11,c,"#fffdf7",1.5)+circ(u,v,4,"none",c)
        o+=txt(x,201,"恰有一个共同的第三者" if n==3 else "每一对都有两个候选者",ink,15)
    o+=line(330,20,330,191,"#afc1b5",1,'stroke-dasharray="3 5"')
    return svg(o,212,"triangle","三点与四点的完全图，每条边都能找到一个共同的第三者。")


def bars():
    o=""
    for i,(s,yes,no,free) in enumerate([("经",65,0,200),("经、释",208,1,56),("再加规范",222,1,42),("再加信仰",223,1,41),("再加实例",232,1,32)]):
        y=i*37+8
        o+=txt(5,y+17,s,ink,14,"start")
        start=94
        for value,c in ((yes,teal),(no,clay),(free,"#dfd8c7")):
            o+=f'<rect x="{start}" y="{y}" width="{value*1.7}" height="23" fill="{c}"/>'
            start+=value*1.7
        o+=txt(654,y+17,f"{yes} / {no} / {free}",ink,14,"end")
    for x,c,s in [(97,teal,"可推真"),(224,clay,"可推假"),(353,"#dfd8c7","两面可行")]:
        o+=circ(x,210,6,"none",c)+txt(x+12,215,s,ink,14,"start")
    return svg(o,224,"bars","添加五类前提后，三种结论数的变化。")


def networks():
    o=""
    for origin,shared in ((0,False),(342,True)):
        for i in range(2):
            y=36+68*i
            dy=70 if shared else y
            o+=line(origin+54,y,origin+155,dy,teal,1.5)+line(origin+155,dy,origin+256,y,teal,1.5)
            for x,s in ((54,"源"),(256,"报")):
                o+=circ(origin+x,y,21,teal,"#fffdf7",1.3)+txt(origin+x,y+5,s,teal,15)
            if not shared or i==1:
                o+=circ(origin+155,dy,21,clay,"#faeee6",1.3)+txt(origin+155,dy+5,"传",clay,15)
        o+=txt(origin+155,157,"至少两处失误" if not shared else "一处失误已经足够",ink,15)
    o+=line(327,10,327,152,"#afc1b5",1,'stroke-dasharray="3 5"')
    return svg(o,166,"networks","两条分开的路径与经过同一中介的两条路径。")


def draw(key,args):
    if args:
        return arrows(key,[s.split("/") for s in args])
    return dict(marked=marked,triangle=triangle,bars=bars,networks=networks)[key]()
