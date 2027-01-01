import Logos.Logic

/- Generated from data/论证/11_Church.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- B01 · 一个身体与不同肢体
   肢体众多和身体合一在保罗的比喻中并存，故多样本身不必破坏合一。
   A = 在基督里是一个身体
   B = 成员和功用有分别
   C = 功用一有分别就不可能是一个身体
   经 1CO 12:12-13  A  取身体的合一。
   经 1CO 12:14-20  B  保留各肢体之别。
   释   (C → (B → ¬A))  将排斥多样性的假设应用于本例。
   合一没有被解释为行政组织必须只有一种形式。
-/
def B01 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 1) (.neg (.atom 0))))
], (.neg (.atom 2))⟩
theorem B01_audit : Audited B01 :=
  certify B01 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- B02 · 不可说我用不着你
   对保罗比作软弱却不可少的肢体，不能以看来较弱为理由断言不需要他。
   A = 是所说看来较软弱的肢体
   B = 在身体中仍是不可少的
   C = 可恰当地宣称完全不需要它
   经 1CO 12:21-22  (A → B)  把软弱与无用分开。
   释   (B → ¬C)  同一身体中不可少与完全不需要互斥。
   只从成员相互依存说起。个别职分的具体资格仍需分别讨论。
-/
def B02 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem B02_audit : Audited B02 :=
  certify B02 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- B03 · 洗礼与成为门徒
   按马太所记差遣，使万民作门徒包括施洗，也包括教导遵守主所吩咐的。
   A = 承担大使命所描述的使人作门徒之工
   B = 领受施洗的托付
   C = 领受教导遵守的托付
   经 MAT 28:19  (A → B)  为父子圣灵之名施洗。
   经 MAT 28:20  (A → C)  教导遵守。
   这两项没有自动决定施洗对象年龄、方式或救恩次序。
-/
def B03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem B03_audit : Audited B03 :=
  certify B03 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- B04 · 一洗与众人的合一
   只据“一洗”以及洗礼与归入基督的联系，能否唯一指定施洗的水量和手法？
   A = 以弗所书宣告一洗
   B = 归入基督的描述与洗礼相连
   C = 可以由这两条唯一决定施洗细节
   经 EPH 4:4-6  A  合一的宣告。
   经 GAL 3:27-28  B  在基督里身份的描述。
   只检验所列两条能否决定细节。该版使徒行传八章三十七节见三十六节的异文脚注，未当作独立正文前提。
-/
def B04 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem B04_open : Open B04 :=
  certify_open B04 [true, true, true] [true, true, false] (by decide)

/- B05 · 主餐中的记念与宣告
   按保罗传下的主餐实践，吃饼喝杯包括记念主和宣告他的死，直等到他来。
   A = 按所传的方式举行主餐
   B = 当记念主
   C = 所行宣告主的死，直等到他来
   经 1CO 11:23-25  (A → B)  饼与杯的记念。
   经 1CO 11:26  (A → C)  宣告及盼望。
   这组命题没有规定饼与杯的形上学变化。
-/
def B05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem B05_audit : Audited B05 :=
  certify B05 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- B06 · 同领一饼与彼此等候
   若参与同一身体的聚餐，富足者不能把穷乏者当成无须顾念的局外人。
   A = 在同领一饼的群体中
   B = 与其他参与者同属一身
   C = 应顾念困乏者，不在吃喝中羞辱他们
   经 1CO 10:16-17  (A → B)  共领与一身。
   规 1CO 11:20-22  (B → C)  以保罗对分裂聚餐的责备为伦理根据。
   经文指向群体中的分裂和羞辱。不能把共同参与简化为没有责任的共同出现。
-/
def B06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem B06_audit : Audited B06 :=
  certify B06 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- B07 · 恩赐若没有爱
   即便有分赐一切的表现，若没有爱，照保罗所言也不能藉此得益。
   A = 作了本段所说倾尽财物的施舍
   B = 有爱
   C = 给与者因此得到保罗所说的益处
   D = 这些行为被保罗判为于己无益
   经 1CO 13:3  (¬B → (A → D))  保罗在无爱的假设中说明这种施舍于己无益。
   释   (D → ¬C)  “于己无益”否定此处论及的同一种益处。
   这里区分给与行为、动机和给与者之益，不否认受助者可能实际得到帮助。
-/
def B07 : Argument := ⟨[
  (.arrow (.neg (.atom 1)) (.arrow (.atom 0) (.atom 3))),
  (.arrow (.atom 3) (.neg (.atom 2)))
], (.arrow (.both (.atom 0) (.neg (.atom 1))) (.neg (.atom 2)))⟩
theorem B07_audit : Audited B07 :=
  certify B07 [true, false, false, true] [
    [true, false, true, false],
    [true, false, true, true]] (by decide)

/- B08 · 阿尼西母与弟兄身份
   若接受保罗所求的接待方式，阿尼西母应被当作亲爱的弟兄接纳。
   A = 腓利门按保罗的请求接待阿尼西母
   B = 接待他如同接待保罗
   C = 应承认其在主里为弟兄的身份
   经 PHM 1:17  (A → B)  按同伴关系提出请求。
   释 PHM 1:15-16  (B → C)  用保罗对其新关系的说明解释接待方式。
   不把书信中的请求伪作所有法律和社会制度已经改变的史实。
-/
def B08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem B08_audit : Audited B08 :=
  certify B08 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- B09 · 监督的职分与待客
   按这两封牧函所列资格，监督既须善于接待，又须有持守真道教导人的能力。
   A = 按这两处牧函承担监督责任
   B = 须乐意接待
   C = 须能按所持守的道教导劝勉
   经 1TI 3:2  (A → B)  接待与教导。
   经 TIT 1:8-9  (A → C)  持守可信的话并劝勉。
   只摘出共同的责任，并非完整任职规则。
-/
def B09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem B09_audit : Audited B09 :=
  certify B09 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- B10 · 圣经、教导与行善
   按提摩太后书的目的陈述，借经文的教导和归正所受的装备面向善行。
   A = 领受此处所论经文的装备
   B = 得教训、督责、归正和义的训练
   C = 被装备去实行各样善事
   经 2TI 3:16  (A → B)  使用经文所列的功用。
   释 2TI 3:17  (B → C)  按上下文把这些训练联于装备的目的。
   这是经文的自我见证及其功能主张。不能从“经文自述受默示”单独获得对整本正典的独立证明。
-/
def B10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem B10_audit : Audited B10 :=
  certify B10 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- B11 · 接待与分辨需不需要区分情境
   拒绝为特定教训背书与接待为真理出行的人，是否要求对同一来客作相反决定？
   A = 约翰二书拒绝接待传播指定错误教训者
   B = 约翰三书称许接待为真理出行的人
   C = 两段必然命令在同一处境对同一来客采取相反行动
   经 2JN 1:7-11  A  将具体教导条件保留在描述中。
   经 3JN 1:5-8  B  将接待的对象和目的保留。
   要证明同一场合的冲突，须证明两封信说的来客、行为含义和场合重叠。
-/
def B11 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem B11_open : Open B11 :=
  certify_open B11 [true, true, true] [true, true, false] (by decide)

/- B12 · 爱与在真理中行
   按约翰二书，遵行从起初所领的诫命包含彼此相爱。
   A = 按约翰所论在真理中遵行诫命
   B = 所遵行的包括起初所受的命令
   C = 彼此相爱是当行之事
   经 2JN 1:4-6  (A → B)  连结真理与所领命令。
   经 1JN 3:11  (B → C)  起初所听见的命令指向彼此相爱。
   从规范内容走向门徒可辨认的生活，未断言所有声称遵行的人都已做到。
-/
def B12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem B12_audit : Audited B12 :=
  certify B12 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- B13 · 温柔地挽回
   遇到有人被过犯所胜，受托挽回的属灵者既要温柔，又要留意自己。
   A = 处在加拉太书所述挽回者的位置
   B = 应以温柔挽回
   C = 应小心自己也受试探
   经 GAL 6:1  (A → B)  向着对方的态度。
   经 GAL 6:1  (A → C)  向着自己的警醒。
   挽回和自省并行，未把温柔等同于放任。
-/
def B13 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem B13_audit : Audited B13 :=
  certify B13 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- B14 · 无论说话行事
   在歌罗西书的劝勉中，日常的言行也落在奉主名并向父感恩的范围里。
   A = 是信徒日常可选择的合宜言行
   B = 属于经文所说言语或行动的范围
   C = 应奉主名并藉他向父感恩
   释   (A → B)  日常情境不构成例外。
   经 COL 3:17  (B → C)  将全称劝勉用于具体行动。
   所指为合宜的门徒生活，不是把任意行为冠以主名就使之正当。
-/
def B14 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem B14_audit : Audited B14 :=
  certify B14 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

end Logos.Readings
