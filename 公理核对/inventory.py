"""Read the Lean export. No web services or extra Python dependencies."""
from pathlib import Path
from collections import Counter
import csv, json, hashlib, re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
DOC = ROOT / "认出基督/docs"
OLDER = ROOT / "少量公理与教义"
PDF = ROOT / "output/pdf/我们的公理清单.pdf"
HTML = HERE / "公理清单.html"
CSV = HERE / "公理清单_122项.csv"
LITERAL = HERE / "公理清单_121项.csv"
POOL = HERE / "全部候选_142项.csv"
PLAIN = HERE / "正文逐条版.md"
DATE = '2026.12.29'

def read(path):
    return path.read_text(encoding="utf-8-sig")
def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def records(src):
    return [line.split("|") for line in src.strip().splitlines() if line.strip()]
def table(name):
    return records(read(DOC / (name + ".txt")))

def verify_inputs():
    d = json.loads(read(ROOT/"认出基督/verification/inputs.json"))
    for group, entries in d.items():
        base = ROOT/"认出基督" if group=="local" else ROOT
        for f, value in entries.items():
            assert digest(base/f)==value, f
    return {k:len(v) for k,v in d.items()}

lean = read(HERE / "lean.txt")
assert "error:" not in lean and "sorryAx" not in lean
keys = {k:json.loads(v) for k,v in re.findall(r'^(\w+) (\[[^\n]*\])$',lean,re.M)}
for k,n in dict(base=102,alternative=102,title=107,broad=114,waiting=123,final=122,literal=121,catalogue=142,extra=31,
                background=4,earlier=120,short=83).items():
    assert len(keys[k])==len(set(keys[k]))==n,(k,len(keys[k]))
assert set(keys["base"]) ^ set(keys["alternative"]) == {20,46}
assert set(keys["waiting"]) == (set(keys["broad"])-{74,78})|set(range(401,412))
assert set(keys["final"])==set(keys["waiting"])-{118}
assert set(keys["literal"])==set(keys["final"])-{113}
for p in (0,1):
    plans=set()
    for a in (0,1):
        for r in (0,1):
            data=keys[f'plan{p}{a}{r}']
            expect=set(keys["final" if p else "literal"])
            if a:expect=(expect-{20})|{46}
            if r:expect=(expect-{410})|{74}
            assert set(data)==expect and len(data)==121+p
            assert expect <= set(keys["catalogue"])
            plans.add(frozenset(data))
    assert len(plans)==4
    assert len(set.intersection(*map(set,plans)))==119+p
assert set(keys["title"]) == set(keys["base"])|set(range(201,206))
assert set(keys["broad"]) == set(keys["title"])|set(range(301,308))
assert set(keys["broad"]) - set(keys["base"]) == set(range(201,206)) | set(range(301,308))

KIND = {"文":"经文记录","解":"解释判断","信":"信仰前提","理":"一般原则"}
REV = {"contained":"直接","context":"借助","extra":"额外"}
BIB = {"JHN":"约","MAT":"太","COL":"西","LUK":"路","HEB":"来","1TI":"提前","MRK":"可",
       "1CO":"林前","1PE":"彼前","ROM":"罗","ACT":"徒","PSA":"诗","REV":"启","2PE":"彼后",
       "EPH":"弗","ISA":"赛","GEN":"创","2SA":"撒下","1SA":"撒上","PHP":"腓","1TH":"帖前","2TI":"提后","TIT":"多","1JN":"约壹","ECC":"传"}
def bib(s):
    if not s or s in ("-","—"): return ""
    for k,v in BIB.items():
        s=s.replace(k+" ",v+" ")
    return s.replace("; ","、")
def row(code,kind,plain,rev="",ref="",lean="",source="",note=""):
    return dict(id=code,kind=kind,plain=plain.rstrip('。'),rev=rev,ref=bib(ref),
                lean=lean,source=source,note=note)
a0=row('A0','存在','至少有一样东西存在。形式上，指定的对象范围里有成员',
       source='Canon.Existence.A0',lean='Nonempty w.X',
       note='采用单列存在的约定。在已给出人名和对象的记录中，非空性往往已经隐含。')
def original(name,namespace,old=False):
    a={0:a0}
    for r in table(name):
        i,k,c,s,f,t,ref=r[:7]
        if old: ref=''
        a[int(i)]=row(i.zfill(2),KIND[c],s,REV.get(t,'') if not old else '',
            ref,f,namespace+' .'+k)
    return a

main = original("全题","Role.check")
q22 = original("辨认","Screen.test")
prior = original("采用","Plain.use",True)
assert len(main)==103 and set(main)==set(keys['base'])|{46}
assert set(q22)==set(keys["short"])
raw118=table("前提")
assert len(raw118)==118
omitted=[]
for j,(k,c,s,ref,f) in enumerate(raw118,1):
    if j not in main:
        omitted.append(j)
        main[j]=row(str(j).zfill(2),KIND[c],s,"",ref,f,"Role.check ."+k,
            "这是未入选的候选项。此处的含义经 Scope.originalText 与原表逐一核对。")
    else:
        assert main[j]["source"]=="Role.check ."+k
assert len(omitted)==16
assert set(omitted)==set(keys['unused'])
BC = """201|B01|王位|把大卫的王位与第 21 题中耶稣升天后所坐的王位认作同一个|额外|JointWitness.extra .david|w.david = w.b.m .exalted|同一人能有两个职分。仅仅由同一个人在位，推不出两个王位相同。
202|B02|身份判据|凡是基督的，都曾在大卫的王位上至少在位一次|借助|JointWitness.extra .king|LastDay.royal|这是必要条件，单凭一次在位还认不出基督。
203|B03|身份判据|凡是基督的，每次在位以后还会有更晚一次在位|借助|JointWitness.extra .later|LastDay.continuing|它排除最后一次在位，允许中间有间断。
204|B04|应许|如果西面去世，他在去世之前一定亲眼见过某一位基督|直接|JointWitness.extra .assurance|Simeon.assurance|此处接受保证的内容为真。若依据仅来自已经认定耶稣是基督，论证会循环。
205|B05|事实判断|西面确实会去世|直接|JointWitness.extra .death|Simeon.dies|没有这一步，上一个条件句可能永远用不上。
301|C01|王职|把诗篇第 18 篇所指的受膏王位与大卫的王位认作同一个|额外|CompleteWork.newPay .song|w.song = w.david|这里假定两个名称指同一个王位。
302|C02|权柄|凡配受敬拜者，均对每一位所论活人或死者有权柄|额外|CompleteWork.newPay .right|Service.sacred|这比只说耶稣有权柄强。权柄也不能代替个人的信从。
303|C03|传讲|耶稣在指定的传讲使命中得到能力|额外|Supplement.asksFor .strength|w.empowered (jesus w) w.mission|C03 至 C05 须是同一项使命。
304|C04|传讲|耶稣领受了这项使命的委派|额外|Supplement.asksFor .commission|w.mandated (jesus w) w.mission|能说一件事与受命说这件事是两个判断。
305|C05|传讲|耶稣实际传达了这项使命所托付的信息|额外|Supplement.asksFor .teaching|w.delivered (jesus w) w.mission|受命不自动保证已经完成。
306|C06|祭司|在升天的那一天，耶稣担任祭司|额外|Supplement.asksFor .initial|w.priest (jesus w) (day w)|这里指定从哪一天起算。
307|C07|祭司|从升天日起，若耶稣当天是祭司且次日仍活着，次日仍任祭司|额外|Supplement.asksFor .tenure|Threefold.stays|配合 18 题和第 80 项，逐日推出祭司职分持续。"""
F = """401|F01|父的旨意|若耶稣的使命包括使某人复起，父就定意赐生命给这个人|purpose|把子的使命接到父的旨意上。
402|F02|圣灵的凭据|圣灵内住于谁，谁就从圣灵所共有的神性得到凭据|gift|受托者和领受凭据的人必须是同一个人。
403|F03|应许兑现|若同一来源对同一人既有旨意又给了凭据，必有一天兑现|faithful|这是关于神信实的实质前提，单凭同一本体得不到。
404|F04|死亡止息|从兑现日起，所论人群中不再有人死亡|death|范围是整个模型所论的人，强于只说领受者不死。
405|F05|生命延续|从兑现日起，领受者持续活着|life|死亡不再发生，单独看仍不能保证有人活着。
406|F06|相见地点|从兑现日起，领受者一直住在更新的人间|home|这一步指定地点。只有相见还可能是在别处。
407|F07|亲身相见|若中保所共有的神性向某人兑现应许，此人将在当天或以后亲见这位中保|meeting|这是重要信仰前提。只有应许兑现，还推不出面对面相见。
408|F08|当下观察|提问的今天仍有人死亡|pending|结合 F04，可排除应许在今天或更早已兑现。
409|F09|时间定位|耶稣升天的日子不晚于提问的今天|past|把相见放在升天之后。
410|F10|显现的含义|若一位在更新的人间与人亲身相见，就把这位记为当天显现|observation|规则对任意位格和日子适用。
411|F11|日历约定|若有人在更新的人间亲见子，且从此这人长存、死亡止息，就把最早满足这些条件的日子记为再来日|date|它给旧表的日期栏定含义。日子是否存在另由前面的条件推出。"""
for x in records(BC):
    n,i,c,p,t,src,f,note=x
    main[int(n)] = row(i,c,p,t,"路 2:26" if i=="B04" else "",f,src,note)
    prior[int(n)] = dict(main[int(n)],rev="")
rows_lean=read(HERE/'Coming.lean').split('def asks (v : Setting)',1)[1].split('/--',1)[0]
expressions=dict(re.findall(r'^  \| \.(\w+) => (.*)$',rows_lean,re.M))
assert len(expressions)==11
for x in records(F):
    n,i,c,p,k,note=x
    main[int(n)] = row(i,c,p,lean=expressions[k],source="Basis.Inventory.Waiting.asks v x ."+k,note=note)
for j,note in {
  4:"这是一组保留性质的要求，包含四类检验。按一个编号计数并不表示它只承诺一件事。",
  21:"在第 01、05 题等条件下，这条判断已经限制了位格数量。见正文第 7 页。",
  36:"受孕记录中的指称与出生记录的归属在模型中分别处理。这里并没有自动把两份记录的对象认作同一个孩子。",
  38:"形式上只要求所取人性不具有永恒属性。哪一天开始承载人性另见 40。",
  42:"一次要求对任选四种需要都有同一位能够同时满足，这比每项各有不同人能满足要强。",
  61:"第 16 题也含这一判断。为罪而死的解释在这里已经作为前提给出。",
  65:"第 64 项只给显现见证。此条再认定该见证足以证明按人性活着。",
  74:"这条条件句在已知升天时直接给出指定日显现。正文选择 F10，不选本条。",
  78:"正文用 F09 和今天以后相见的推理代替这条时间关系。",
  113:"正文保留此项。只按第 31 题字面和未来亲见，可以不要求确实有人蒙接纳。",
  118:"从 F04 的死亡止息和第 112 项的先后关系等条件可得。撤去它不改变原 123 项的效果。"
}.items():main[j]['note']=note
assert set(prior)==set(keys['earlier'])
def pick(d,ls):
    return [d[k] for k in sorted(ls)]
def rows(key):
    return pick(main,keys[key])
base=rows("base")[1:]
broad=rows("broad")[1:]
bonus=pick(main,range(201,206))
more=pick(main,range(301,308))
future=pick(main,range(401,412))
extra=rows('extra')
assert [r['id'] for r in extra] == [r['id'] for r in broad if r["rev"]=="额外"]
assert rows("background")==[r for r in broad if r["rev"]=="借助"]
assert Counter(x['kind'] for x in base)=={"经文记录":18,"解释判断":42,"一般原则":4,"信仰前提":37}
assert Counter(x['rev'] for x in broad)=={"直接":78,"借助":4,"额外":31}
assert Counter(x['rev'] for x in base)=={"直接":76,"借助":2,"额外":23}
assert len({x['id'] for x in main.values()})==len(main)==len(keys['catalogue'])
assert set(main)==set(keys['catalogue'])
assert Counter(main[j]['kind'] for j in keys['final'] if 1<=j<=118)=={"经文记录":18,"解释判断":41,"一般原则":4,"信仰前提":35}
def four(name,identifier):
    pool={p[0]:p for p in records(read(OLDER/'docs/候选.txt'))}
    with (OLDER/"verification"/(name+".tsv")).open(encoding="utf-8-sig") as f:
        entry=next(x for x in csv.reader(f,delimiter="\t") if x[0]==identifier)
    result=[a0]
    for t in entry[-1].split():
        i,label,p,note,c,ref=pool[t]
        result.append(row(i,c,p,ref=ref,source='第四册 '+identifier+' / '+label,note=note))
    return result
old33=four("全题方案","J1194")
old48=four("位格方案","N4901")
assert (len(old33),len(old48))==(33,48)
def use(it):
    return [row(x[0],x[1],x[2],source=x[3],note=x[4]) for x in records(it)]
R=use("""R01|王位|把大卫王位与第 21 题的王位认作同一个|UseTogether.extraPlan / date .david|与 B01 所做的工作相同。
R02|旧例|承认在原来的王权语境中，塞鲁士确被称为受膏者|Anointed.check / use .cyrus|旧例给出一个称呼的用法。
R03|授予|耶稣的王权由神授予|Anointed.check / grant|本表给塞鲁士保留的正面标记只有受神授予。
R04|词义推广|在旧例和合资格的候选人中，若一方已经得称号，另一方具备它全部已采信的标记，就把称号也用于另一方|Anointed.carry|候选人须在大卫王位上在位过且没有最后一次在位。跨语境的推广是强假设。""")
J=[]
for x in table("约旦"):
    i,k,c,p,ref,note,f=x
    if int(i) in [6,7,8,9,10,11,17]:
        J.append(row('J'+i.zfill(2),c,p,'',ref,f,'Jordan.road0 / '+k,note))
N=[row('N%02d'%i,'答话',p,source='第五册《认出基督》答话记录',ref='可 14:60-64') for i,p in enumerate([
    '大祭司的问题里用了“基督”这个词','此处的“基督”指正在辨认的身份','回答承接的是这个问题',
    '答话在这里是肯定的','叙事把答话记在耶稣名下','未加限定的肯定回答认领了问题所问的身份',
    '这场对话确实发生','实际回答者正是记录中的那一位','记录准确传达了他所认领的内容'],1)]
W=[row(i,'选择判断',p,source='Replies.Correction / '+k,note=note) for i,k,label,p,note in table('选择')]
def scheme(k,title,desc,data):
    assert len(data)==len({x['id'] for x in data}),(k,len(data))
    return (k,dict(title=title,desc=desc,rows=data))
s83=pick(q22,keys["short"])
sets=dict([
    scheme("final","122 项　未来亲见，且有人蒙接纳","正文方案用 20 和 F10。保留 113，在 142 个候选中已达最少。反推标记以 114 项版的目标为准。",rows("final")),
    scheme("literal","121 项　未来亲见，按第 31 题字面","只去掉 113，不要求确有蒙接纳者。此目标也已达最少。反推标记仍以 114 项版的目标为准。",rows("literal")),
    scheme("catalogue","142 项　全部候选，含未采用项","1 项存在、118 个基础候选、5 个 B 项、7 个 C 项、11 个 F 项。共 142 个可供选择的条件。只有 114 项版采用的条目保留反推标记。",
        [dict(main[j],rev=main[j]['rev'] if j in keys['broad'] else '',
            note=('正文选用。' if j in keys['final'] else '正文未选。')+main[j]['note']) for j in sorted(keys['catalogue'])]),
    scheme("waiting","123 项　删去 118 前的方案","从 114 项撤下 74、78，再补 F01 至 F11。已经证明足够。反推标记沿用 114 项表，只对其中保留的条目标注。",rows("waiting")),
    scheme("broad","114 项　31 题、唯一基督、三职与权柄","102 项再给 B01 至 B05、C01 至 C07。可选“额外”查看 31 项反推不回的内容。",rows("broad")),
    scheme("title","107 项　31 题、唯一基督与西面","在 102 项上加五项。反推标记沿用 114 项表。",rows("title")),
    scheme("base","102 项　31 题，乙表","选较弱的第 20 项。存在另计为 A0，101 项有 76 项直接可回推、2 项借助其他条件、23 项额外接受。",rows("base")),
    scheme("alternative","102 项　31 题，甲表","改用第 46 项。与乙表同样长，要求更强。",rows("alternative")),
    scheme("royal","106 项　31 题与称号，王职路线","乙表加四项。推广旧例需有独立理由。反推标记只评估基础 31 题。",rows("base")+R),
    scheme("royalunique","108 项　王职路线再求称号唯一","另给在位和无最后一次在位的必要条件。在这里 B02、B03 指王职路线的对应条件。",rows("base")+R+[dict(x,rev="",source="Anointed.extra") for x in bonus[1:3]]),
    scheme("jordan","109 项　31 题与称号，圣灵与火路线","乙表加七项。这里尚未取得称号唯一性。反推标记只评估基础 31 题。",rows("base")+J),
    scheme("earlier","120 项　旧的扩展清单","目标与 114 项方案相同，使用较早的 107 条基础判断。旧表与新表同号时，内容也可能不同。",pick(prior,keys['earlier'])),
    scheme("short","83 项　原 22 题及第 05 题","使用当时的 82 条具体判断，另计存在。编号独立，判据可能与全题版不同。",s83),
    scheme("answer","96 项　原 22 题与答话选择","旧 83 项加九项答话与四项选择判断。以大祭司问话为例，W3 的动机判断仍须论证。反推列仅针对原题。",s83+N+W),
    scheme("old48","48 项　第四册 N4901","第四册另用一种计数法，22 道原题整道接受，外加 25 项和存在。含有终审职分辨认的循环风险。",old48),
    scheme("old33","33 项　第四册 J1194","第四册的一个最短方案。27 道原题整道接受，外加 5 项和存在。",old33)
])
assert [len(x["rows"]) for x in sets.values()]==[122,121,142,123,114,107,102,102,106,108,109,120,83,96,48,33]
for positive in (1,0):
    for a,r in ((1,0),(0,1),(1,1)):
        key=f"plan{positive}{a}{r}"
        title=f"{121+positive} 项　另选 {46 if a else 20} 和 {'74' if r else 'F10'}"
        desc=("保留 113。" if positive else "不要求确有蒙接纳者。")+("改用涵盖所有位格的 46。" if a else "保留 20。")+("直接引入 74 的再来保证。" if r else "保留 F10。")+"同样最短。反推栏只标示与 114 项正文相同的条目。"
        sets[key]=dict(title=title,desc=desc,rows=[dict(main[j],rev=main[j]['rev'] if j in keys['broad'] else '') for j in sorted(keys[key])])
assert len(sets)==22
for p in (0,1):
    for a in (0,1):
        for r in (0,1):
            k=f'plan{p}{a}{r}' if a or r else ('final' if p else 'literal')
            assert [t['id'] for t in sets[k]['rows']]==[main[j]['id'] for j in sorted(keys[f'plan{p}{a}{r}'])]
assert set(keys['literal'])-{20,410}==set.intersection(*(set(keys[f"plan0{x}{y}"]) for x in (0,1) for y in (0,1)))
queries=json.loads(read(DOC/'问题.json'))
answers="""恰有一个共同根据，在每个所论情境中实在，具备所选的正面性质，也是各位格共有的本体。
所论每个人的祷告都指向父。所有人共同祈求的对象恰有一位。
凭根源所见，可以回答关于这些情境的任一是非问题。其他地方能给出的选择，根源也能给出。
根源先于每一受造物。可见与不可见的受造物中，各有藉耶稣而有的实例。
耶稣与道是同一位。耶稣受生，且凡受生者都与他同一。
耶稣在每个所论情境中都在场，创世前与父共享荣耀。受生者恰有一位。
按模型对“像”的解释，耶稣的像能够分辨所论情境中的问题。
父、耶稣、圣灵彼此有别，穷尽所论位格，共有同一必然且完满的本体。
耶稣受生，他的本体没有受造。这里区分了受生与受造。
每一个受造物都藉耶稣而有。
确实有人被托付给耶稣。他的使命是赐给他们生命，使他们复起。他也获准且有能力承担他们的需要。
出生记录称马利亚是童女，同房前已从圣灵怀孕。受孕记录中的孩子指道。
从指定时刻起，耶稣兼有相异的两性。神性永恒，人性并非永恒。
只有耶稣获准且能承担各级需要。他符合人性和神性两项判据。
交付、受刑、断气、安葬都指向道。交付早于断气和安葬，受刑早于安葬。按人性来说，那一天他确实死了。
同一位为罪而死并被安葬。医治覆盖所设范围，且有人确实得到医治。
按所给见证和生命判据，耶稣复活了。他死后第一次重新活着，恰在表中所说的第三日。
人性死亡当日神性生命仍在。从第三日起，他持续承载人性并活着。
耶稣升天、得荣、登位，并在指定日显现。只凭本题，不能确定那一天在提问者的今天之前还是之后。
耶稣审判所论每个人，其中确有彼此不同的活人和死者。
从升天日开始，每一天在位的都是同一位耶稣。
保惠师和圣灵都称为主，圣灵与耶稣有别。“主”不只可指一位。
确有人由父藉圣灵复生。这也适用于模型中每位有圣灵内住的人。
保惠师就是圣灵。从父出来又被耶稣差遣的，恰有一位。
父、耶稣和圣灵都配得敬拜与荣耀。
指定先知受圣灵感动发言，起始话语与末端传述都保留圣灵为来源。
所有成员共有的身体恰有一个。确有两个成员同属这身体而恩赐有别。
每个成员都被分别出来，所受的传授都可追溯到使徒。每个族群都有成员受派前往，且与起始者同属一体。
众成员的洗礼同属一个类型。悔改的成员得赦，且有这样的实例。
所论死者都听见、出来、复起，且至少有一位这样的死者。
新创造不早于再来。蒙接纳者从起点起持续同住、活着，无泪无死，且有人一直活着。""".splitlines()
assert len(answers)==len(queries)==31
headers = ['编号','类别','中文前提','按114项目标反推','经文线索','形式表达或定义','Lean 定位','备注']
fields = ['id','kind','plain','rev','ref','lean','source','note']
def write_csv():
    for path,key in [(CSV,"final"),(LITERAL,"literal"),(POOL,"catalogue")]:
        with path.open('w',encoding='utf-8-sig',newline='') as out:
            writer=csv.writer(out)
            writer.writerow(headers)
            for r in sets[key]["rows"]:
                writer.writerow([r[k] for k in fields])
def write_plain():
    lines=['# 正文采用的 122 项前提','',
      '按正文顺序逐条列出。每行都算一项。左列从 1 数到 122，第二列沿用原来的候选编号，方便查阅证明。','',
      '用这份清单，可在模型中得到选定的 31 题、耶稣是唯一的基督、西面生前见过他、三职与权柄、今天以后亲见耶稣，以及至少一人蒙接纳。这里仍需接受经文解释和信仰前提。','',
      '若不要求确实有人蒙接纳，正文只需删掉原编号 113。第 31 题原文所要求的“一直有人活着”仍然成立。','',
      '[查看 20 页说明](../output/pdf/我们的公理清单.pdf)　·　[逐项查依据、切换方案和试删](公理清单.html)　·　[查看 122 项原表](公理清单_122项.csv)','']
    groups=[('存在',0,0),('基础判断',1,118),('辨认基督与西面的保证',201,205),('三职、主称与权柄',301,307),('今天以后的亲见',401,411)]
    sequence=[]
    for title,lo,hi in groups:
        js=[j for j in sorted(keys['final']) if lo<=j<=hi]
        lines.extend([f'## {title}（{len(js)} 项）','',
            '| 顺序 | 原编号 | 类别 | 具体接受什么 |','|---:|:---:|---|---|'])
        for j in js:
            r=main[j]
            sequence.append(j)
            lines.append(f'| {len(sequence)} | {r["id"]} | {r["kind"]} | {r["plain"]}。 |')
        lines.append('')
    assert sequence==sorted(keys['final'])
    lines+=['## 阅读边界','',
      '原编号 61 直接给出“为罪而死”的解释。B04 认定西面得到的保证为真。在已经接受其余身份判据的条件下，B04 与“耶稣是基督且西面生前见过他”同样强。F07 预先要求应许兑现会带来亲身相见。三者都需要独立根据。','',
      '在规定的 142 个候选中，正文有四套同样短的选法。其余三套分别把 20 换为 46，把 F10 换为 74，或同时进行两次替换。改变候选表或目标，要重新证明最少数。','']
    PLAIN.write_text('\n'.join(lines),encoding='utf-8',newline='\n')
