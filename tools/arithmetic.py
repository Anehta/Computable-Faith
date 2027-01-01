"""Select numerical phrases in the edition. Lean re-reads each phrase, checks line
reconstruction and proves each comparison, including non-equalities."""
from __future__ import annotations
from dataclasses import dataclass
from collections import Counter
import json
import re
from corpus import ROOT, DATA, read_corpus, ensure, cite

TOKEN = re.compile("[〇零一二两三四五六七八九十百千万]+")
DIGIT = {"两":2, "〇":0, **{ch:i for i,ch in enumerate("零一二三四五六七八九")}}
SCALE = {"十":10, "百":100, "千":1000}


def read_token(s):
    if "万" in s:
        a,b = s.split("万")
        return read_token(a)*10000+read_token(b)
    value=0; pending=None
    for ch in s:
        if ch in SCALE:
            value += SCALE[ch]*(pending or 1)
            pending=None
        else:
            ensure(not pending,f"Not a single numeral {s}")
            pending=DIGIT[ch]
    return value+(pending or 0)


@dataclass
class Term:
    value:int
    lean:str
    shown:str
    ids:tuple[str,...]
    def __add__(self,other):
        b=constant(other)
        return Term(self.value+b.value,f"({self.lean} + {b.lean})",f"{self.shown} + {b.shown}",self.ids+b.ids)
    def __mul__(self,other):
        b=constant(other)
        return Term(self.value*b.value, f"({self.lean} * {b.lean})",f"({self.shown}) × ({b.shown})",self.ids+b.ids)


def constant(x):
    if isinstance(x,Term):return x
    return Term(x,str(x),str(x),())


def added(items):
    it=iter(items)
    t=next(it)
    for v in it: t=t+v
    return t


class Audit:
    def __init__(self,corpus):
        self.corpus=corpus
        self.tokens={}
        self.taken={}
        self.checks=[]

    def n(self,ref,i=-1):
        [(actual,text)]=cite(self.corpus,ref)
        m=[v for v in TOKEN.finditer(text) if v.group()!='零'][i]
        key=(actual, m.start(),m.end())
        if key not in self.taken:
            ident=f"n{len(self.tokens)+1:03}"
            self.taken[key]=ident
            self.tokens[ident]=dict(ref=actual,text=text,left=text[:m.start()],token=m.group(),
                                     right=text[m.end():],value=read_token(m.group()))
        ident=self.taken[key]
        return Term(self.tokens[ident]["value"],f"{ident}.value",str(self.tokens[ident]["value"]),(ident,))

    def check(self,k,title,a,b,meaning,kind="比对"):
        a,b=constant(a),constant(b)
        diff=abs(a.value-b.value)
        ensure((not diff)==(kind!="差异"),f"{k} {title} {a.value} vs {b.value}")
        ensure(a.ids or b.ids,k)
        op="≠" if diff else "="
        lhs,rhs=(a,b) if a.value>b.value else (b,a)
        goal=f"{a.lean} {op} {b.lean}"
        if diff: goal+=f" ∧ {lhs.lean} = {rhs.lean} + {diff}"
        self.checks.append(dict(id=k,title=title,kind=kind,note=meaning,
            left=a.value,right=b.value,gap=diff,expr=f"{a.shown} {op} {b.shown}",
            formula=goal,ids=list(dict.fromkeys(a.ids+b.ids))))

    def series(self,b,c,verses,index=-1):
        return [self.n(f"{b} {c}:{v}",index) for v in verses]

    def design(self):
        n,q,S=self.n,self.check,self.series
        ages=[]
        for i,(name,x,y,z) in enumerate([
            ("亚当",3,4,5),("塞特",6,7,8),("以挪士",9,10,11),("该南",12,13,14),
            ("玛勒列",15,16,17),("雅列",18,19,20),("以诺",21,22,23),
            ("玛土撒拉",25,26,27),("拉麦",28,30,31)
        ],1):
            a,b,c=S("GEN",5,[x,y,z],0)
            ages.append(a)
            q(f"age{i:02}",f"创世记五章 · {name}",a+b,c,
              "生子前年数与生子后所记年数相加。以诺一项用的是同行年数，没有补写其死。")
        q("age10","挪亚与洪水前后",n("GEN 7:6")+n("GEN 9:28"),n("GEN 9:29"),
          "将洪水发生时的年龄与洪水后的年数相加。")
        q("age11","雅各在埃及的年数",n("GEN 47:9")+n("GEN 47:28",0),n("GEN 47:28"),
          "采用进见法老时的年龄和居住年数。")
        q("gen01","在连续年谱模型中，两个年数相遇",added(ages[:7])+n("GEN 5:27"),
          added(ages)+n("GEN 7:6"),
          "若各代连续、年数可直接相加，玛土撒拉寿终与洪水落在同一累计年数 1656。无法从此确定月份、死因或公历年代。","条件计算")
        q("gen02","从二月十七至七月十七",n("GEN 7:11",1)*30+n("GEN 7:11",2)+n("GEN 8:3"),
          n("GEN 8:4",0)*30+n("GEN 8:4",1),
          "示范每月取三十日、不含首日的计日模型。该算式不证明历法实际如此。","条件计算")
        q("gen03","雅各家四组小计",added(S("GEN",46,[15,18,22,25])),n("GEN 46:27"),
          "只加该章给出的四组数目，不重建每个人的归组。")
        q("gen04","进入埃及的人数与使徒行传",n("GEN 46:27"),n("ACT 7:14"),
          "两处列出的数字不同。家属范围、译本传统和叙事角度需要另作文本研究。","差异")
        q("gen05","雅各家总数的平行记载",n("GEN 46:27"),n("EXO 1:5"),"比对两处的七十。")
        q("jubilee","七个安息年周期之后",n("LEV 25:8",0)*7+1,n("LEV 25:10",0),
          "每个安息年周期按七年。加一得到经文所称第五十年。","条件计算")
        q("silver","半舍客勒与银子总额",(n("EXO 38:25",0)*3000+n("EXO 38:25",1))*2,
          n("EXO 38:26",1),"用同章的每人半舍客勒。另有 Lean 全称定理证明，若要精确相等，一他连得必须在此折为三千舍客勒。","条件计算")
        q("seats","每座所用的银子",n("EXO 38:27",2)*n("EXO 38:27",3),n("EXO 38:27",0),
          "一百座各一他连得。")
        first=S("NUM",1,range(20,44,2))
        q("census1","第一次十二支派合计",added(first),n("NUM 1:45"),"根据合节记录取各组总数，排除另计的利未人。")
        q("censusX","两处所记被数人数",n("NUM 1:45"),n("EXO 38:26",1),"数目一致不等于两处记载独立，也不鉴定人口史。")
        camps=[]
        for i,(head,vs,end) in enumerate([("犹大",[4,6,8],9),("吕便",[11,13,15],16),
                                           ("以法莲",[19,21,23],24),("但",[26,28,30],31)],1):
            camp=n(f"NUM 2:{end}",0)
            camps.append(camp)
            q(f"camp{i}",f"{head}营三组小计",added(S("NUM",2,vs,0)),camp,
              "按本营列举的三项合计，保留经文本身的分组。")
        q("camps","四营加总",added(camps),n("NUM 2:32"),"将四次小计与本章总额比较。")
        q("levites","利未人三个宗族与总数",added(S("NUM",3,[22,28,34])),n("NUM 3:39"),
          "逐项相加多三百。若设另有不计入替代的人群，只能推出需要排除三百，无法据算式确定原因或身份。","差异")
        q("firstborn","头生者与替代人数",n("NUM 3:39")+n("NUM 3:46"),n("NUM 3:43"),
          "本段采用经文明列的二万二千，与多出的人数相加。")
        q("remainder","剩余人数与赎银",n("NUM 3:46")*n("NUM 3:47",0),n("NUM 3:50"),
          "按每人五舍客勒。")
        q("service","任职利未人的小计",added(S("NUM",4,[36,39,43])),n("NUM 4:47"),
          "本章有任职年龄条件，不与第三章的一个月以上口径混同。")
        q("silverDishes","献坛礼银器重量",n("NUM 7:84",0)*n("NUM 7:85",0)+n("NUM 7:84",1)*n("NUM 7:85",1),
          n("NUM 7:85"),"盘数乘单重再加碗数乘单重。")
        q("goldDishes","金盂总重",n("NUM 7:86",0)*n("NUM 7:86",1),n("NUM 7:86"),"盂数乘每盂重量。")
        q("census2","第二次十二支派合计",added(S("NUM",26,[7,14,18,22,25,27,34,37,41,43,47,50])),
          n("NUM 26:51"),"利未支派仍另计。")
        q("towns","四组利未城",added(S("JOS",21,[4,5,6,7])),n("JOS 21:41"),"按四组分地城数相加。")
        q("david","大卫作王年数",n("1CH 29:27",1)+n("1CH 29:27",2),n("1CH 29:27",0),
          "只核对本节的整数年表述，没有消除其他段落中的月份。")
        for i,(title,x,y,k) in enumerate([
            ("亚哈谢登基年龄","2KI 8:26","2CH 22:2",0),
            ("约雅斤登基年龄","2KI 24:8","2CH 36:9",0),
            ("铜海的容量","1KI 7:26","2CH 4:5",-1),
            ("大卫数点中以色列一项","2SA 24:9","1CH 21:5",-2),
            ("大卫数点中犹大一项","2SA 24:9","1CH 21:5",-1),
            ("归回记载列出的男女歌者","EZR 2:65","NEH 7:67",1)
        ],1):
            q("parallel"+str(i),title,n(x,k),n(y,k),
              ("该版历代志的脚注也提示了列王纪的异数。若视作同一事件同一口径的精确年龄，则没有同时满足两个值的自然数。"
              if i<=2 else "只证明两个正文数值不同。是否同一计量条件、范围和抄本读法，须另作判断。"),"差异")
        q("returnTotal","两份归回记录所写总数",n("EZR 2:64"),n("NEH 7:66"),"两处总数一致，并不表示逐项相同。")
        q("returnEzra","以斯拉记逐项与列明总数",added(S("EZR",2,[*range(3,43),58,60])),n("EZR 2:64"),
          "取二章三至四十二、五十八、六十节所列家庭或组别人数。没有自行补齐未列数的人群。","差异")
        q("returnNeh","尼希米记逐项与列明总数",added(S("NEH",7,[*range(8,46),60,62])),n("NEH 7:66"),
          "取七章八至四十五、六十、六十二节所列人数。差额本身不能说明名册是否意在逐项穷尽。","差异")
        for i,(item,firstRef,nextRef,summRef,idx) in enumerate([
            ("五饼","MAT 14:17","MRK 6:38","MRK 8:19",0),
            ("五千人","MAT 14:21","MRK 6:44","MRK 8:19",1),
            ("十二篮","MAT 14:20","MRK 6:43","MRK 8:19",-1),
            ("七饼","MAT 15:34","MRK 8:5","MRK 8:20",0),
            ("四千人","MAT 15:38","MRK 8:9","MRK 8:20",1),
            ("七筐","MAT 15:37","MRK 8:8","MRK 8:20",-1)
        ],1):
            a,b,c=n(firstRef,0),n(nextRef,0),n(summRef,idx)
            q(f"bread{i}a",f"{item} · 叙事对照",a,b,"只比数字的标称值。经文中的约数、人群限定和量器名称仍须保留。")
            q(f"bread{i}b",f"{item} · 叙事与回顾",b,c,"马可叙事与本书回顾的标称数字。相符不构成神迹发生的独立证据。")
        q("sealed","启示录各支派印数",added(n(f"REV 7:{v}",i) for v in range(5,9) for i in range(3)),
          n("REV 7:4"),"只核对文学结构中的十二组数字，不决定其象征或字面读法。")
        q("gates","新城四面的门",added(n("REV 21:13",i) for i in range(4)),n("REV 21:12",0),
          "四面各三门。")
        # Supplementary readings for the conditional alternatives. Appending them
        # after the original 58 calculations preserves every existing token ID.
        more={
            "gen04":[n("GEN 46:26"),n("GEN 46:27",0)],
            "parallel1":[n("2CH 21:20",0),n("2CH 21:20",1)],
            "parallel6":[n("EZR 2:65",0),n("NEH 7:67",0)]
        }
        for row in self.checks:
            if row["id"] in more:
                row["extra"]=[s.ids[0] for s in more[row["id"]]]
                row["ids"].extend(row["extra"])
        return self

    def lean(self):
        out=["import Logos.Numeral\n", "/- Generated by tools/arithmetic.py from the pinned VPL archive. -/",
             "namespace Logos.Numbers", "open Numeral\n"]
        string=lambda x: json.dumps(x,ensure_ascii=False)
        for k,t in self.tokens.items():
            values=", ".join(string(t[x]) for x in ("ref","text","left","token","right"))
            out.append(f"def {k} : Citation := ⟨{values}, {t['value']}⟩")
        for row in self.checks:
            if row['id'] in ('returnEzra','returnNeh'):
                out+=["",f"def {row['id']}Count : Nat := "+row['formula'].split(" ≠ ")[0]]
        for i,row in enumerate(self.checks,1):
            ts=", ".join(row["ids"])
            out += ["", f"/- {row['title']}。{row['note']} -/",
                    f"theorem {row['id']} :",
                    f"    [{ts}].all valid = true ∧",
                    "    ("+row["formula"]+") := by",
                    "  constructor <;> decide"]
        out+=["","end Logos.Numbers"]
        return "\n".join(out)+"\n"

    def write(self):
        (ROOT/"Logos"/"Numbers.lean").write_text(self.lean(),encoding="utf-8")
        (DATA/"数字核对.json").write_text(json.dumps(dict(tokens=self.tokens,checks=self.checks),
                                                   ensure_ascii=False,indent=2)+"\n",encoding="utf-8")


if __name__=="__main__":
    audit=Audit(read_corpus()).design()
    print(len(audit.tokens),"tokens",Counter(o["kind"] for o in audit.checks))
    print([(o["id"],o["left"],o["right"]) for o in audit.checks if o["gap"]])
    audit.write()
