import Logos.Logic

/- Generated from data/论证/10_Grace.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- G01 · 救恩的来源与夸口
   按以弗所书，所领受的救恩作为恩赐，排除把它说成可供自夸的个人工资。
   A = 按所说的恩典藉信得救
   B = 所领受的是神的礼物
   C = 可作为自己赚取的工资夸口
   经 EPH 2:8  (A → B)  这里把救恩整体读作神所赐。
   释 EPH 2:9, ROM 4:4  (B → ¬C)  在同一取得理由上区别恩赐和应得报酬。
   保留经文对恩赐和夸口的区分，未把信心变成一件可定价的功劳。
-/
def G01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem G01_audit : Audited G01 :=
  certify G01 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- G02 · 不靠行为与为行善受造
   在这段经文中，否定以行为作为自夸的取得根据，与肯定行善是受造目的可以同时成立。
   A = 所论那在基督里蒙恩的人
   B = 救恩是可供夸口的行为工资
   C = 在基督里被造是为行善
   经 EPH 2:8-9  (A → ¬B)  取得救恩的理由。
   经 EPH 2:10  (A → C)  所赐新生命的目的。
   “根据”与“目的”是两个不同关系。不能把这个区分当作对各教派称义之争的完整裁决。
-/
def G02 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 1))),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.neg (.atom 1)) (.atom 2)))⟩
theorem G02_audit : Audited G02 :=
  certify G02 [true, false, true] [
    [true, true, true],
    [true, false, false]] (by decide)

/- G03 · 没有行动的口头信心
   按雅各所举的缺衣少食案例，只有祝愿却不给所需，不能作为活信心的充分表现。
   A = 有实际能力却只说好话、不予帮助
   B = 属于雅各所举有宣称却无相应行为的例子
   C = 这种表现足以显明所说的是活信心
   经 JAS 2:15-16  (A → B)  雅各的实例。
   释 JAS 2:17-18, JAS 2:26  (B → ¬C)  从死的、不能显明的信心理解其批评。
   把雅各批评的空洞宣称与保罗论述的信心区分开来。两段用词是否完全同义仍属解释问题。
-/
def G03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem G03_audit : Audited G03 :=
  certify G03 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- G04 · 义人之外还有谁需要恩典
   在保罗所说的犹太人与外邦人中，没有人能以自己未曾犯罪为得救理由。
   A = 属于保罗所论犹太人和外邦人这一受审群体
   B = 有罪的事实适用于他
   C = 不能如实主张自己从未犯罪
   经 ROM 3:9-12  (A → B)  保罗把两群人都置于罪之下。
   释   (B → C)  事实上的犯罪排除从未犯罪的实话。
   讨论罗马书所指的人类光景。基督无罪的见证另列，不能把量词不加区分地套到中保身上。
-/
def G04 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem G04_audit : Audited G04 :=
  certify G04 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- G05 · 信与承认
   若按罗马书所说心里相信并口里承认，就在这段得救应许的范围内。
   A = 口认耶稣为主
   B = 心信神叫他从死里复活
   C = 同时满足这段宣认与相信的描述
   D = 落在得救的应许之内
   释   ((A ∧ B) → C)  结合两项描述。
   经 ROM 10:9-10  (C → D)  文本给出的应许。
   不由充分条件的正向推理断言其他每一种特殊处境的结局。
-/
def G05 : Argument := ⟨[
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2)),
  (.arrow (.atom 2) (.atom 3))
], (.arrow (.both (.atom 0) (.atom 1)) (.atom 3))⟩
theorem G05_audit : Audited G05 :=
  certify G05 [true, true, true, true] [
    [true, true, false, false],
    [true, true, true, false]] (by decide)

/- G06 · 因信称义与和好
   按罗马书的进路，因信称义使人经由基督得以与神相和。
   A = 在该段所说意义下因信称义
   B = 得藉主进入所站的恩典
   C = 经由基督得与神相和
   释 ROM 5:1-2  (A → B)  保罗把称义与进入恩典并列。
   释 ROM 5:1-2, ROM 5:10-11  (B → C)  以和好解释在恩典中的地位，这一串联属于读者的综合。
   将“藉着基督”保留在论证中，不把相和解释为人生不再发生冲突。
-/
def G06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem G06_audit : Audited G06 :=
  certify G06 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- G07 · 恩典增多是否鼓励故意犯罪
   在保罗给出的与基督同死的理解下，继续留在罪里来换取更多恩典的推论被拒绝。
   A = 归入基督，归入他的死
   B = 按保罗的说法已向罪死
   C = 应继续留在罪里使恩典更多
   经 ROM 6:3-6  (A → B)  采用与基督联合的解释。
   经 ROM 6:1-2  (B → ¬C)  保罗反对把恩典推成放纵的理由。
   这是规范性反驳，未推出人从此失去犯罪的可能。
-/
def G07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem G07_audit : Audited G07 :=
  certify G07 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- G08 · 认罪与洁净
   在约翰一书的认罪应许中，赦罪和洁净并列。
   A = 按该段所说承认自己的罪
   B = 领受赦免的应许
   C = 领受洗净不义的应许
   经 1JN 1:9  (A → B)  赦免。
   经 1JN 1:9  (A → C)  洁净。
   这不等于受害者必须停止追责，也没有把口头承认视为自动消去一切后果。
-/
def G08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem G08_audit : Audited G08 :=
  certify G08 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- G09 · 新生与见神国
   按耶稣与尼哥底母的对话，若无所说的新生，便不能见神的国。
   A = 经历这里所说的重生
   B = 符合从上而生的必要条件
   C = 能见神的国
   释 JHN 3:4, JHN 3:6-8  (B → A)  在这个阅读框架内将两种说法指向同一更新。
   经 JHN 3:3  (C → B)  若不如此，就不能见神国。
   把第二个前提标成经文中的必要条件，没有从新生这个字推算具体礼仪次序。
-/
def G09 : Argument := ⟨[
  (.arrow (.atom 1) (.atom 0)),
  (.arrow (.atom 2) (.atom 1))
], (.arrow (.neg (.atom 0)) (.neg (.atom 2)))⟩
theorem G09_audit : Audited G09 :=
  certify G09 [false, false, false] [
    [false, true, true],
    [false, false, true]] (by decide)

/- G10 · 收纳与承受产业
   领受儿女身份的人，按加拉太书的应许也成为承受产业者。
   A = 领受儿子的名分
   B = 在该段所论的家庭关系中是儿女
   C = 靠神承受产业
   经 GAL 4:4-6  (A → B)  承接上下文中的收纳。
   经 GAL 4:7  (B → C)  由儿女身份到后嗣。
   “儿女”表示领受的身份，与独生子的称谓不作无差别等同。
-/
def G10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem G10_audit : Audited G10 :=
  certify G10 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- G11 · 使人和好的职分
   在保罗所说的使徒职分中，已经领受和好信息的人承担劝人与神和好的托付。
   A = 属于所说蒙托付的使徒群体
   B = 领受和好的职分与道理
   C = 当以使者身份劝人与神和好
   经 2CO 5:18-19  (A → B)  职分的来源。
   经 2CO 5:20  (B → C)  职分的实际内容。
   经文中的“我们”按保罗及其同工解读。推广到全体信徒另需一步。
-/
def G11 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem G11_audit : Audited G11 :=
  certify G11 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- G12 · 普遍意愿能否决定每人的结局
   从神愿万人得救与中保的宣告，能否单凭这两项确定每个人最终必得救？
   A = 经文宣告神愿万人得救
   B = 经文宣告神与人之间有一位中保
   C = 每个人最终必得救
   经 1TI 2:3-4  A  所取的是愿望或意旨的表述。
   经 1TI 2:5-6  B  取关于基督为中保的宣告。
   意愿、应许的范围、回应、审判和最终结果没有被并成同一个谓词。模型开放不裁决普救论。
-/
def G12 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem G12_open : Open G12 :=
  certify_open G12 [true, true, true] [true, true, false] (by decide)

/- G13 · 恩典与日常更新
   若接受提多书对恩典之教导功能的理解，恩典会引人弃绝不敬虔并追求端正生活。
   A = 处于这段恩典所教导的群体中
   B = 领受弃绝不敬虔的教导
   C = 所受教导包括在世自守、公义、敬虔
   经 TIT 2:11-12  (A → B)  取得消极面。
   经 TIT 2:12  (A → C)  本段同时列出积极生活方向，不把任何禁止本身当成积极德性的充分条件。
   “受教导”与“已完全做到”分开。
-/
def G13 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem G13_audit : Audited G13 :=
  certify G13 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

end Logos.Readings
