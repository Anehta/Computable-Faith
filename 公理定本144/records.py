"""Join kernel-exported indices to the old two tables and local VPL text."""
from audit import H, R, P, Q, check_export, require
import csv, re, zipfile

PDF=R/"output/pdf/144条公理与49项结论.pdf"
BOOK=H/"144条公理定本.html"
INPUT=H/"公理清单_144条.csv"
OUT=H/"结论清单_49项.csv"
CROSS=H/"新增依赖_22条.csv"
VERSE=H/"经文对照.csv"
VPL=R/"data/cmn-cu89s_vpl.zip"
FIRST=P/"公理清单_122项.csv"
ANS=Q/"逐项核对.csv"
NEWCODES=[g+f"{i:02}" for g,n in zip("HGRSL",[3,5,5,6,3]) for i in range(1,n+1)]
def code(n):
    if n==0: return "A0"
    if 0<n<200: return f"{n:02}"
    if 201<=n<=411: return "  BCF"[n//100]+f"{n%100:02}"
    return NEWCODES[n-501]

def read_csv(path):
    with path.open(encoding="utf-8-sig",newline="") as f:
        return list(csv.DictReader(f))
def write_csv(path,rows):
    with path.open('w',encoding='utf-8-sig',newline="") as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    require(read_csv(path)==rows,path)

def lines(name):
    return [j.split("|") for j in (H/name).read_text(encoding="utf-8").splitlines() if j.strip()]

def join(out):
    g=check_export(out)
    ids=[code(n) for n in g["ledger"]]
    number={k:i for i,k in enumerate(ids,1)}
    source=(H/"Register144.lean").read_text(encoding="utf-8").split("def test (",1)[1].split("inductive Topic",1)[0]
    formulas={key:" ".join(f.split()) for key,f in re.findall(
        r"^  \| \.(\w+) => (.*?)(?=^  \| |\Z)",source,re.S|re.M)}
    require(len(formulas)==22,"规则数发生变化")
    verse_rows=[]
    with zipfile.ZipFile(VPL) as z:
        verses={}
        for line in z.read('cmn-cu89s_vpl.txt').decode("utf-8-sig").splitlines():
            w=line.split(" ",2)
            if len(w)==3 and re.match(r'^\d+:\d+$',w[1]):
                verses[w[0]+"_"+w[1]]=w[2]
    prev=read_csv(FIRST)
    new=[]
    for j,(k,kind,txt,refs,keys,note,rule) in enumerate(lines("新增前提.txt")):
        require(k==NEWCODES[j] and f"input {501+j} Basis.Inventory.Edition.Rule.{rule}\n" in out,k)
        for key in keys.split():
            require(key in verses and verses[key].strip(),key)
            verse_rows.append(dict(前提编号=k,经文线索=refs,经文键=key,本地经文=verses[key],解释边界=note))
        new.append(dict(zip(prev[0],[k,kind,txt,"",refs,formulas[rule],
            "Basis.Inventory.Edition.test s r ."+rule,note])))
    inputs=prev+new
    require(len(inputs)==len(set(ids))==144 and {v["编号"] for v in inputs}==set(ids),"前提编号有误")
    for v in inputs:
        k=v["编号"]
        v["定本内序"]=str(number[k])
        v["来源"]="原表" if number[k]<=122 else "本次加入"
        v["说明"]="第4列只沿用旧表114项目标核对口径，空白不表示间接推出。" if number[k]<=122 else "不计入旧114项核对，本次删项影响见新增依赖表。"
    targets=[]
    for row in read_csv(ANS):
        n=int(row["序号"])
        if n not in g['questions']: continue
        require((row["计入最少38项"]=="是")==(n in g['core']),n)
        targets.append(dict(题号=row['序号'],主题=row['主题'],中文短释=row['中文短释'],
            保留在46项中=row['计入最少38项'],可由哪些结论推回=row['依据或重复来源'],
            固定旧122条后必需的新前提="无",新增前提数="0",Lean目标=row['Lean目标'],详细说明=row['详细说明']))
    for idx,topic,text,explain,key in lines("新增结论.txt"):
        need=[code(i) for i in g['need'+idx]]
        label="Basis.Inventory.Edition.Topic."+key
        require(f"answer {idx} {label}\n" in out,idx)
        targets.append(dict(题号=idx,主题=topic,中文短释=text,保留在46项中="是",可由哪些结论推回="",
            固定旧122条后必需的新前提="、".join(need),新增前提数=str(len(need)),Lean目标=label,详细说明=explain))
    require([int(v["题号"]) for v in targets]==g["questions"],"结论编号错误")
    require([int(v["题号"]) for v in targets if v["保留在46项中"]=="是"]==g["core"],"最小结论表错误")
    cross=[]
    for j,v in enumerate(new):
        n=501+j
        qs=[q for q in range(45,53) if n in g["need"+str(q)]]
        cross.append(dict(编号=v["编号"],主题=v["类别"],单删后失去保证的题号="、".join(map(str,qs)),
            影响项数=str(len(qs)),单删后仍可推出=str(49-len(qs)),
            即使备选全开也失败的一例=str(g["lost"][j]),旧版同人问题是否必需="是" if n in g["same"] else "否"))
    return g,inputs,targets,cross,verse_rows
