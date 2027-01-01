import Logos.Logic

/- Generated from data/论证/09_Pascha.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- R01 · 受难与安葬的顺序
   依叙事的顺序，交给彼拉多早于安葬。
   A = 交给彼拉多早于死亡
   B = 死亡早于安葬
   C = 交给彼拉多早于安葬
   经 MAT 27:2, MAT 27:50  A  在马太记载内取第一段先后。
   经 MAT 27:50, MAT 27:57-60  B  在相同记载内取第二段先后。
   释   ((A ∧ B) → C)  按同一叙事时间轴使用传递性。
   验证时间关系的传递。材料是文本所陈述的事件，未用数学鉴定这些事件实际发生。
-/
def R01 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem R01_audit : Audited R01 :=
  certify R01 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- R02 · 最后晚餐与新约
   接受杯所指向的立约解释，就能把为多人流血和赦罪放在新约的应许中合读。
   A = 杯所表的是以耶稣的血所立的新约
   B = 所流的立约之血与赦罪相关
   C = 在这次舍身中，新约之血与赦罪同属一项应许
   经 LUK 22:20  A  路加记载杯与新约。
   经 MAT 26:28  B  马太记载流血和赦罪。
   释   ((A ∧ B) → C)  采用同一指称和事件对齐。
   将两处晚餐记载视为指向同一舍身事件。圣餐中临在的方式没有由此决定。
-/
def R02 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem R02_audit : Audited R02 :=
  certify R02 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- R03 · 被爱是否要先成为义人
   保罗所说基督在我们还是罪人时为我们死，反驳了神必须等人先成义才示爱的说法。
   A = 基督为我们死时我们尚是罪人
   B = 这件事显明神的爱
   C = 显明这种爱以人已先成为义人为必要条件
   经 ROM 5:8  A  取保罗给出的时间条件。
   经 ROM 5:8  B  取保罗对事件意义的解释。
   释   ((C ∧ B) → ¬A)  同一时点、同一意义下检验被质疑的先决条件。
   这里检验爱的先后次序，不由此证明每个人的最终结局。
-/
def R03 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 2) (.atom 1)) (.neg (.atom 0)))
], (.neg (.atom 2))⟩
theorem R03_audit : Audited R03 :=
  certify R03 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- R04 · 死人若不复活，传讲还成立吗
   在保罗的论证中，若没有死人复活，关于基督的传讲就落空。
   A = 有死人复活的实例
   B = 基督复活
   C = 关于这一点的传讲落空
   经 1CO 15:13  (¬A → ¬B)  否定全类便否定此例。
   经 1CO 15:14  (¬B → C)  保罗给出的传讲后果。
   一项反事实推论。此处没有把结论的否定当前提。
-/
def R04 : Argument := ⟨[
  (.arrow (.neg (.atom 0)) (.neg (.atom 1))),
  (.arrow (.neg (.atom 1)) (.atom 2))
], (.arrow (.neg (.atom 0)) (.atom 2))⟩
theorem R04_audit : Audited R04 :=
  certify R04 [false, false, true] [
    [false, true, false],
    [false, false, false]] (by decide)

/- R05 · 死人若不复活，与罪有什么关系
   接受哥林多前书的前提，若死人不复活，则信便徒然，信者仍在罪中。
   A = 死人复活确有其事
   B = 基督已复活
   C = 信是徒然
   D = 信者仍在罪中
   经 1CO 15:16  (¬A → ¬B)  从全称否定落到基督。
   经 1CO 15:17  (¬B → C)  没有复活的信仰后果。
   经 1CO 15:17  (¬B → D)  没有复活的救恩后果。
   两个后果都来自使徒的论证。逻辑不自行给出复活与赦罪的救恩关系。
-/
def R05 : Argument := ⟨[
  (.arrow (.neg (.atom 0)) (.neg (.atom 1))),
  (.arrow (.neg (.atom 1)) (.atom 2)),
  (.arrow (.neg (.atom 1)) (.atom 3))
], (.arrow (.neg (.atom 0)) (.both (.atom 2) (.atom 3)))⟩
theorem R05_audit : Audited R05 :=
  certify R05 [false, false, true, true] [
    [false, true, false, false],
    [false, false, false, true],
    [false, false, true, false]] (by decide)

/- R06 · 反推复活要额外付出什么前提
   若排除基督没有复活时信仍有效的可能，又独立承认信确非徒然，则在经典逻辑中可反推基督复活。
   A = 基督复活
   B = 信是徒然
   经 1CO 15:17  (¬A → B)  保罗的反事实条件。
   信   ¬B  额外接受信确非徒然，不能伪作无前提的历史事实。
   第二步属于信仰判断。若只能凭复活本身来保证信非徒然，整个论证就不能作为独立历史证据。
-/
def R06 : Argument := ⟨[
  (.arrow (.neg (.atom 0)) (.atom 1)),
  (.neg (.atom 1))
], (.atom 0)⟩
theorem R06_audit : Audited R06 :=
  certify R06 [true, false] [
    [false, false],
    [false, true]] (by decide)

/- R07 · 一个复活实例能推出人人复活吗
   从“基督复活”这个单一实例，能否不加任何普遍化原则便推出所有死人都要复活？
   A = 基督已经从死里复活
   B = 所有死人都会复活
   经 1CO 15:20  A  这里只取基督复活这一项，暂不输入初熟果子的普遍效力。
   把普遍应许留在对照栏。单一存在见证与全称判断不同。
-/
def R07 : Argument := ⟨[
  (.atom 0)
], (.atom 1)⟩
theorem R07_open : Open R07 :=
  certify_open R07 [true, true] [true, false] (by decide)

/- R08 · 初熟果子与属基督的人
   加上保罗关于与基督联合者的应许，就能从基督已复活走到属于他之人的盼望。
   A = 此人属基督
   B = 基督已经复活
   C = 按这应许此人在主来时要复活
   经 1CO 15:20  B  取基督复活为保罗的主张。
   经 1CO 15:22-23  ((A ∧ B) → C)  初熟果子与随后属他之人的次序。
   限定为“属基督的人”，没有悄悄把范围替换成所有人或所有人最终得救。
-/
def R08 : Argument := ⟨[
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem R08_audit : Audited R08 :=
  certify R08 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- R09 · 空墓本身是否唯一决定复活
   仅有墓中未见遗体及门徒得知这件事，是否逻辑排除了所有其他解释？
   A = 墓中未见遗体
   B = 消息已传给门徒
   C = 耶稣已经复活
   经 JHN 20:1-2, JHN 20:5-7  A  把目击到的墓中情形作为记录。
   经 JHN 20:2  B  马利亚报告了自己的发现和理解。
   此处故意保留显现见证在外。开放指证据不足以决定，不给两种解释指定相同概率。
-/
def R09 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem R09_open : Open R09 :=
  certify_open R09 [true, true, true] [true, true, false] (by decide)

/- R10 · 见证和事件相隔哪一步
   若承认所选核心见证在此事上保真，复活陈述便可传到事件层。
   A = 保罗传递了基督已复活的见证
   B = 耶稣实际从死里复活
   C = 这项传递在复活事件上可靠到不会误报
   经 1CO 15:3-8  A  只输入存在这段见证。
   信   C  明列此事上的保真假设。
   释   ((A ∧ C) → B)  保真的陈述可推出相应事件。不能用这一规则证明保真本身。
   信任条件必须另行论证。删掉它，保留同样陈述的正反事件模型都会存在。
-/
def R10 : Argument := ⟨[
  (.atom 0),
  (.atom 2),
  (.arrow (.both (.atom 0) (.atom 2)) (.atom 1))
], (.atom 1)⟩
theorem R10_audit : Audited R10 :=
  certify R10 [true, true, true] [
    [false, false, true],
    [true, false, false],
    [true, false, true]] (by decide)

/- R11 · 身体性与纯粹幻影的解读
   若按路加叙事采纳可触摸且有骨肉的见证，就排除“只是经文所说无骨无肉的灵”这一读法。
   A = 路加所叙显现者有可触摸的骨肉
   B = 若只是所说的灵就无骨肉
   C = 显现者只是所说无骨肉的灵
   经 LUK 24:39-43  A  照叙事内容读取。
   经 LUK 24:39  B  记录耶稣给出的区别。
   释   (B → (C → ¬A))  把这一区分施于当时所见者。
   不把叙事证词自动视作外部史学核验，也不把复活身体简化成普通生物学状态。
-/
def R11 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 1) (.arrow (.atom 2) (.neg (.atom 0))))
], (.neg (.atom 2))⟩
theorem R11_audit : Audited R11 :=
  certify R11 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- R12 · 复活与再死
   按罗马书的理解，复活的基督不再被死亡支配。
   A = 基督已从死里复活
   B = 他不再死
   C = 死亡仍对他拥有最终支配权
   经 ROM 6:9  (A → B)  复活与不再死。
   释 ROM 6:9  (B → ¬C)  按保罗的措辞理解死亡不再作主。
   这是一项关于基督的宣告，不能直接推到听者当下不会死亡。
-/
def R12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem R12_audit : Audited R12 :=
  certify R12 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- R13 · 升天与再临能否算出日期
   从升天和再来的宣告，能否算出确定的日历日期？
   A = 耶稣在叙事中升天
   B = 使者宣告他还要再来
   C = 能由两项叙事计算唯一的再临日期
   经 ACT 1:9  A  升天的叙述。
   经 ACT 1:10-11  B  再来的宣告。
   只有事件与应许，未给定推算日期所需的时间参数。对照经文还直接限制这种主张。
-/
def R13 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem R13_open : Open R13 :=
  certify_open R13 [true, true, true] [true, true, false] (by decide)

end Logos.Readings
