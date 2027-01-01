import Logos.Logic

/- Generated from data/论证/07_Mountain.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- M01 · 八福中的首尾呼应
   在马太的两句祝福中，虚心者和为义受逼迫者都领受天国的应许。
   A = 属于这里所说虚心的人
   B = 属于这里所说为义受逼迫的人
   C = 领受天国是他们的这一应许
   经 MAT 5:3  (A → C)  首项天国宣告。
   经 MAT 5:10  (B → C)  为义受逼迫者的宣告。
   两个充分条件都不构成排他定义。八福是祝福宣告，不能倒读成应当制造苦难。
-/
def M01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 2)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.either (.atom 0) (.atom 1)) (.atom 2))⟩
theorem M01_audit : Audited M01 :=
  certify M01 [true, true, true] [
    [true, false, false],
    [false, true, false]] (by decide)

/- M02 · 温柔、饥渴慕义与怜恤
   同时符合这三项描述的人，在这三句祝福中也同时承受三项应许。
   A = 温柔
   B = 饥渴慕义
   C = 怜恤人
   D = 被应许承受地土
   E = 被应许得饱足
   F = 被应许蒙怜恤
   经 MAT 5:5  (A → D)  温柔者的应许。
   经 MAT 5:6  (B → E)  慕义者的应许。
   经 MAT 5:7  (C → F)  怜恤者的应许。
   分别列出条件，没有把任一项单独变成领取全部应许的充分条件。
-/
def M02 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 3)),
  (.arrow (.atom 1) (.atom 4)),
  (.arrow (.atom 2) (.atom 5))
], (.arrow (.both (.atom 0) (.both (.atom 1) (.atom 2))) (.both (.atom 3) (.both (.atom 4) (.atom 5))))⟩
theorem M02_audit : Audited M02 :=
  certify M02 [true, true, true, true, true, true] [
    [true, true, true, false, true, true],
    [true, true, true, true, false, true],
    [true, true, true, true, true, false]] (by decide)

/- M03 · 哀恸、清心与使人和睦
   对同时具有这三种处境的人，三项祝福可以并读。
   A = 哀恸
   B = 清心
   C = 使人和睦
   D = 有得安慰的应许
   E = 有见神的应许
   F = 有称为神儿子的应许
   经 MAT 5:4  (A → D)  哀恸者。
   经 MAT 5:8  (B → E)  清心者。
   经 MAT 5:9  (C → F)  使人和睦者。
   应许的兑现时点没有被改成即刻。这里核对祝福的逻辑结构。
-/
def M03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 3)),
  (.arrow (.atom 1) (.atom 4)),
  (.arrow (.atom 2) (.atom 5))
], (.arrow (.both (.atom 0) (.both (.atom 1) (.atom 2))) (.both (.atom 3) (.both (.atom 4) (.atom 5))))⟩
theorem M03_audit : Audited M03 :=
  certify M03 [true, true, true, true, true, true] [
    [true, true, true, false, true, true],
    [true, true, true, true, false, true],
    [true, true, true, true, true, false]] (by decide)

/- M04 · 善行要可见，施舍却要隐秘
   让人看见善行荣耀父，是否与不为博取人的称赞行善必然冲突？
   A = 有善行被看见而使人荣耀父的要求
   B = 有不可为了被人称赞而表演施舍的要求
   C = 两个要求在所有处境下不能同守
   经 MAT 5:16  A  保留使人荣耀父的目的。
   经 MAT 6:1-4  B  保留为了博取称赞的动机限定。
   两处目的不同。只比较可见性仍不足以判定动机。另见伦理模块区分行为和目的。
-/
def M04 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem M04_open : Open M04 :=
  certify_open M04 [true, true, true] [true, true, false] (by decide)

/- M05 · 发怒、和好与献礼
   献礼时既想起弟兄对自己有所怨，遵从这里的指示便要把和好置于继续献礼之前。
   A = 献礼时想起弟兄对自己有怨
   B = 应先留下礼物去寻求和好
   C = 寻求和好应优先于继续献礼
   经 MAT 5:23-24  (A → B)  从具体情境读出指令。
   释   (B → C)  将“先去、然后来”的次序表达为优先关系。
   先主动寻求和好不等于保证对方同意，也不能用来取消保护与公义。
-/
def M05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem M05_audit : Audited M05 :=
  certify M05 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- M06 · 内心与外在守法
   若按耶稣对动机的教导，单凭没有实施外在行为不足以证明内心无过。
   A = 有经文所说的蓄意贪恋
   B = 内心已有所违背
   C = 在这件事上内心全然无过
   经 MAT 5:27-28  (A → B)  责任延伸到心中的意向。
   释   (B → ¬C)  “已有所违背”和“全然无过”不相容。
   限定为经文所说的蓄意动念，不把一切无意感受混同于选择。
-/
def M06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem M06_audit : Audited M06 :=
  certify M06 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- M07 · 是就说是
   在有意给出诚实、直接答复的情形，以诚实的话本身为凭便符合所给的言语准则。
   A = 如实而直接给出肯定或否定的答复
   B = 没有靠额外的誓词提高可信度，且是非分明
   C = 满足该段所要求的朴实言语方式
   例   (A → B)  本例限定简单答复，不另加誓言。
   经 MAT 5:33-37  (B → C)  把经文的具体表达作为言语准则。
   没有由这个范围裁决所有教会对宣誓的看法。
-/
def M07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem M07_audit : Audited M07 :=
  certify M07 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- M08 · 爱仇敌能否只靠互惠
   若连不回报爱的人也在命令范围内，“只爱回报者”不足以守命。
   A = 有一个不回报爱且与我为敌的人
   B = 命令也要求我爱这个人
   C = 只爱回报者已经完全守命
   例   A  给出一个不回报的仇敌。
   经 MAT 5:44-47  (A → B)  命令越过互惠边界。
   释   ((A ∧ B) → ¬C)  若漏掉一个必要对象，就不能说已完全遵守。
   命令本身来自经文。这和数学中收益大于成本时才得出的有限互助结论不同。
-/
def M08 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.both (.atom 0) (.atom 1)) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem M08_audit : Audited M08 :=
  certify M08 [true, true, false] [
    [false, false, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- M09 · 为逼迫者祷告
   同一个人既是仇敌又是逼迫者时，爱与代祷两项要求同时适用。
   A = 同一人既是仇敌又逼迫我
   B = 应爱此人
   C = 应为此人祷告
   经 MAT 5:44  (A → B)  把爱仇敌的指令用于该人。
   经 LUK 6:28  (A → C)  把代祷的指令用于该人。
   祷告并未取消对不义行为的辨别。
-/
def M09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem M09_audit : Audited M09 :=
  certify M09 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- M10 · 黄金法则与主动行善
   若我在相应处境确愿得到帮助，并采用黄金法则，就有主动帮助对方的要求。
   A = 我处在对方的相应需要中会愿意被帮助
   B = 此项帮助属于我愿人向我所做的同类行为
   C = 应向对方施行此项帮助
   释   (A → B)  把处境和帮助内容作恰当的角色对应。
   经 MAT 7:12  (B → C)  引用规范性的黄金法则。
   必须核对处境和真实需要。推论中从愿望走向义务的关键前提正是耶稣的命令。
-/
def M10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem M10_audit : Audited M10 :=
  certify M10 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- M11 · 不报复与积极给与
   在所举请求与冲突并存的场景里，拒绝报复和积极给与可以是同时的要求。
   A = 处在该段所举的报复诱因和可施舍请求同时出现的场景
   B = 不以同样的恶回应
   C = 对所说请求作出给与
   释 MAT 5:38-41  (A → B)  按非报复的方向理解例证。
   经 MAT 5:42  (A → C)  将给予的命令应用于本例。
   对夸张表达、强迫和具体处境的解释另需审慎，未导出应留在危险处境中的规则。
-/
def M11 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem M11_audit : Audited M11 :=
  certify M11 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- M12 · 一个人能奉两个主吗
   以神为唯一所事奉的主，排除了同时以财富为终极主人。
   A = 以神为主
   B = 以财富为主
   C = 同时把两者当作所事奉的主
   释   ((A ∧ B) → C)  把两项同意义的效忠合并。
   经 MAT 6:24  ¬C  禁绝双重主人这一情形。
   “事奉”按终极效忠读，不把日常使用钱财和以钱财为主混同。
-/
def M12 : Argument := ⟨[
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2)),
  (.neg (.atom 2))
], (.arrow (.atom 0) (.neg (.atom 1)))⟩
theorem M12_audit : Audited M12 :=
  certify M12 [true, false, false] [
    [true, true, false],
    [true, true, true]] (by decide)

/- M13 · 求、寻找与叩门
   按三重应许的并列结构，求、找、叩门各有对应的回应。
   A = 在本段意义下祈求
   B = 寻找
   C = 叩门
   D = 有得着的应许
   E = 有寻见的应许
   F = 有开门的应许
   经 MAT 7:7-8  (A → D)  祈求。
   经 MAT 7:7-8  (B → E)  寻找。
   经 MAT 7:7-8  (C → F)  叩门。
   对照经文谈到所赐的善与圣灵。没有把祈求读作获得任意指定财物的算法。
-/
def M13 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 3)),
  (.arrow (.atom 1) (.atom 4)),
  (.arrow (.atom 2) (.atom 5))
], (.arrow (.both (.atom 0) (.both (.atom 1) (.atom 2))) (.both (.atom 3) (.both (.atom 4) (.atom 5))))⟩
theorem M13_audit : Audited M13 :=
  certify M13 [true, true, true, true, true, true] [
    [true, true, true, false, true, true],
    [true, true, true, true, false, true],
    [true, true, true, true, true, false]] (by decide)

/- M14 · 先去掉自己眼中的梁木
   若尚未处理自身严重的问题，便不合这里所设想的先后次序。
   A = 自己的梁木仍在
   B = 已先去掉自己的梁木
   C = 符合这段所说看清楚再帮助弟兄的先后次序
   释   (A → ¬B)  保留同一时点。
   经 MAT 7:3-5  (C → B)  恰当的帮助须先有自我省察和改正。
   先省察自己与永远不能辨别是非是不同主张。
-/
def M14 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 1))),
  (.arrow (.atom 2) (.atom 1))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem M14_audit : Audited M14 :=
  certify M14 [true, false, false] [
    [true, true, true],
    [true, false, true]] (by decide)

/- M15 · 听见与实行的地基
   听见却不实行，对应比喻中没有稳固地基的一方。
   A = 听见这话
   B = 照着去行
   C = 被比作在沙土上盖房
   D = 具备比喻中的稳固地基
   经 MAT 7:26-27  ((A ∧ ¬B) → C)  把听见却不行的听者和愚拙的建造者相连。
   释 MAT 7:24-25  (C → ¬D)  两种地基按比喻所强调的稳固性作相反理解。
   房屋的稳固作门徒生活的比喻，不把自然灾害当作信心测试。
-/
def M15 : Argument := ⟨[
  (.arrow (.both (.atom 0) (.neg (.atom 1))) (.atom 2)),
  (.arrow (.atom 2) (.neg (.atom 3)))
], (.arrow (.both (.atom 0) (.neg (.atom 1))) (.neg (.atom 3)))⟩
theorem M15_audit : Audited M15 :=
  certify M15 [true, false, true, false] [
    [true, false, false, true],
    [true, false, true, true]] (by decide)

end Logos.Readings
