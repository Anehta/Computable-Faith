import Logos.Logic

/- Generated from data/论证/15_Faith.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- F01 · 独一的父与独一的主
   依保罗对偶像之祭的答复，承认这段认信，同时承认万物本于父且借着主耶稣基督而有。
   A = 接受保罗这里对独一神和独一主的认信
   B = 万物本于所认的父
   C = 万物借着所认的主耶稣基督而有
   经 1CO 8:5-6  (A → B)  保罗把父与万物的来源联系起来。
   经 1CO 8:6  (A → C)  同一节也把基督与万物的形成联系起来。
   “本于”和“借着”都是关系用语。这条推论没有将父子当成同一位格，也没凭语法处理两者的本体。
-/
def F01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem F01_audit : Audited F01 :=
  certify F01 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- F02 · 父的名与我们的祈祷
   按照耶稣给出的祷告方式，可以同时以父称呼神，又愿他的名被尊为圣。
   A = 按这一祷文向神祷告
   B = 称他为我们的父
   C = 祈愿他的名被尊为圣
   经 MAT 6:9  (A → B)  开头采用共同的称呼。
   经 MAT 6:9  (A → C)  第一项祈愿紧跟此称呼。
   亲近与敬畏在这个祷告范本中同在。称呼父不等于把受造者的生理性别移进神性。
-/
def F02 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem F02_audit : Audited F02 :=
  certify F02 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- F03 · 光辉和真像要怎样用在基督身上
   “光辉”和“真像”两种表述本身，能否唯一决定一套永恒受生的哲学解释？
   A = 希伯来书以神荣耀的光辉称子
   B = 以神本体的真像称子
   C = 这两处称谓唯一确定了受生的哲学机制
   经 HEB 1:3  A  关于荣耀的表述。
   经 HEB 1:3  B  关于本体的表述。
   这是信经关于光的语言的经文背景之一。将比喻直接换成物理光学模型或唯一的本体论，还要有解释理由。
-/
def F03 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem F03_open : Open F03 :=
  certify_open F03 [true, true, true] [true, true, false] (by decide)

/- F04 · 降下与拯救的目的
   若所差的子降下是遵行差他者的旨意，且这里的旨意包括赐生命，就不能说此使命完全没有救人的目的。
   A = 领受耶稣在此对降下使命的解释
   B = 降下是要遵行差他来者的意思
   C = 此使命包括赐永生与末日使人复活的旨意
   D = 此使命完全没有救人的目的
   经 JHN 6:38  (A → B)  采用经文本身给出的目的。
   释 JHN 6:39-40  (B → C)  以后两节说明这里的旨意，保留其中信子和所赐之人的限定。
   释   (C → ¬D)  赐永生的旨意排除了全无救人目的的说法。
   论此使命的目的，不以此否认另处关于审判的陈述，也没有从目的直接推出每个人最终的命运。
-/
def F04 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2)),
  (.arrow (.atom 2) (.neg (.atom 3)))
], (.arrow (.atom 0) (.neg (.atom 3)))⟩
theorem F04_audit : Audited F04 :=
  certify F04 [true, true, true, false] [
    [true, false, false, true],
    [true, true, false, true],
    [true, true, true, true]] (by decide)

/- F05 · 童女、圣灵与所生的耶稣
   马太的叙述把马利亚在同居之前从圣灵怀孕，与她所生的儿子被取名为耶稣连在一起。
   A = 马利亚在与约瑟同居之前被发现从圣灵怀孕
   B = 约瑟按照吩咐，等她生了儿子便取名耶稣
   C = 马太把这次怀孕解释为从圣灵而来
   D = 马太把这次怀孕与耶稣的出生相联
   经 MAT 1:18, MAT 1:20  A  叙事开头与天使的解释。
   经 MAT 1:24-25  B  叙事结尾与命名。
   释   (A → C)  从带有时间说明的陈述抽取来源。
   释   ((A ∧ B) → D)  追踪同一次怀孕和出生的指称。
   这是对叙事内容的重建。它没有根据生理规律推演神迹，也未判定相关预言的全部解释史。
-/
def F05 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 0) (.atom 2)),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 3))
], (.both (.atom 2) (.atom 3))⟩
theorem F05_audit : Audited F05 :=
  certify F05 [true, true, true, true] [
    [false, true, false, false],
    [true, false, true, false],
    [true, true, false, true],
    [true, true, true, false]] (by decide)

/- F06 · 彼拉多、十字架与埋葬
   按马可的叙事，同一位耶稣被彼拉多交出，受钉而死，随后安葬。
   A = 记载彼拉多把耶稣交出受钉
   B = 记载耶稣受钉并断气
   C = 记载亚利马太的约瑟安葬他
   D = 在马可同一叙事链中交出、受钉而死和埋葬的对象相同
   经 MRK 15:15  A  交出。
   经 MRK 15:24-26, MRK 15:37  B  受难与死亡。
   经 MRK 15:43-46  C  安葬。
   释   ((A ∧ (B ∧ C)) → D)  接续代词指向同一个人，并采用叙述顺序。
   目标只是马可所叙次序。考察这些事件在历史中如何发生，仍须独立考察资料。
-/
def F06 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.atom 2),
  (.arrow (.both (.atom 0) (.both (.atom 1) (.atom 2))) (.atom 3))
], (.atom 3)⟩
theorem F06_audit : Audited F06 :=
  certify F06 [true, true, true, true] [
    [false, true, true, false],
    [true, false, true, false],
    [true, true, false, false],
    [true, true, true, false]] (by decide)

/- F07 · 为罪而死和照着圣经
   在保罗所领受又传递的内容中，死与复活都有“照圣经”的解释，前者另有为罪的说明。
   A = 采用保罗所概述的福音传述
   B = 传述称基督照圣经所说为我们的罪死了
   C = 传述称基督照圣经所说第三天复活了
   经 1CO 15:1-3  (A → B)  列出死亡的目的和经文关系。
   经 1CO 15:4  (A → C)  列出复活的时间和经文关系。
   这是保罗对事件意义及经文关系的宣称，不代表已逐条证实每一种预言应验方案。
-/
def F07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem F07_audit : Audited F07 :=
  certify F07 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- F08 · 升天与仍然代求
   按罗马书的安慰，基督在神右边与他为信徒祈求可以同时说。
   A = 采纳保罗在此关于基督的安慰
   B = 他在神的右边
   C = 他替所论的人祈求
   经 ROM 8:33-34  (A → B)  升高的位置。
   经 ROM 8:34  (A → C)  仍然施行的代求。
   两项可同真，未从空间位置计算代求的机制和效果。
-/
def F08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem F08_audit : Audited F08 :=
  certify F08 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- F09 · 审判活人与死人
   按呈给哥尼流一家的这项见证，活人和死人都在受命审判者的范围之内。
   A = 属于这里所称活人
   B = 属于这里所称死人
   C = 属于这段见证所列的受审者
   D = 属于被指为审判者的耶稣所审判的范围
   释 ACT 10:42  ((A ∨ B) → C)  把经文并列的两类都列入对象。
   经 ACT 10:38-42  (C → D)  承接前文以耶稣为被设立者。
   判断的是审判范围，没有由此决定每一位受审者的结局。
-/
def F09 : Argument := ⟨[
  (.arrow (.either (.atom 0) (.atom 1)) (.atom 2)),
  (.arrow (.atom 2) (.atom 3))
], (.arrow (.either (.atom 0) (.atom 1)) (.atom 3))⟩
theorem F09_audit : Audited F09 :=
  certify F09 [true, true, true, true] [
    [false, true, false, false],
    [false, true, true, false]] (by decide)

/- F10 · 圣灵是主这句话的范围
   单凭保罗这里把主和灵相联，并说有主的灵之处有自由，能否推出父、子、灵只是一位格的三个名称？
   A = 保罗在这句话中将主与灵相联
   B = 保罗也将主的灵与自由相联
   C = 此处已经决定父子灵是同一位格的不同名称
   经 2CO 3:17  A  记录主与灵的表述。
   经 2CO 3:17  B  记录与自由的联系。
   此案保留所用称谓的解释问题。不能预先把所有“是”都固定为数值同一。
-/
def F10 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem F10_open : Open F10 :=
  certify_open F10 [true, true, true] [true, true, false] (by decide)

/- F11 · 一洗、悔改与赦罪
   依彼得在此给问众的答复，所传的回应并列了悔改与奉耶稣基督的名受洗，且与罪得赦的应许相联。
   A = 按彼得向这群听众所说的整体回应来理解这一段
   B = 这回应包括悔改与奉耶稣的名受洗
   C = 这回应被置于罪得赦的应许中
   经 ACT 2:37-38  (A → B)  众人的提问以及彼得的两个要求。
   经 ACT 2:38-39  (A → C)  赦免和应许的关系。
   保留这一次答复的整体，不凭一条命题裁判受洗方式、特例或各传统有关施恩途径的分歧。
-/
def F11 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem F11_audit : Audited F11 :=
  certify F11 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- F12 · 将来的世界与复活的生命
   依路加所述耶稣的答复，在他所说得以进入那世界和复活的人中，死亡不再支配其生命。
   A = 属于耶稣所说得以进入那世界且从死里复活的人
   B = 在那个复活的状态中仍会再死
   C = 在这答复中被称为神的儿子
   经 LUK 20:35-36  (A → ¬B)  表述不再死。
   经 LUK 20:36  (A → C)  表述在复活中所得称谓。
   只处理这一段明确限定的人群，保留有关审判和最终结局的其他问题。
-/
def F12 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 1))),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.neg (.atom 1)) (.atom 2)))⟩
theorem F12_audit : Audited F12 :=
  certify F12 [true, false, true] [
    [true, true, true],
    [true, false, false]] (by decide)

end Logos.Readings
