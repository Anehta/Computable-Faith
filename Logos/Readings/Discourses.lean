import Logos.Logic

/- Generated from data/论证/17_Discourses.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- J01 · 这殿与他的身体
   若按约翰所加的解释读，耶稣谈到三日内再建立时，所指是自己的身体。
   A = 按叙述者的解释理解拆毁与再建立的这殿
   B = 把这个用语指向耶稣自己的身体
   C = 三日内再建立一说在这里指向他的身体
   经 JHN 2:20-21  (A → B)  采用作者的解说。
   释 JHN 2:19, JHN 2:22  (B → C)  将同一所指带入前面的应答及后面的回忆。
   叙述者的解释解决所指。它并未把听众提到的建造年数变成身体复活的算术证据。
-/
def J01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem J01_audit : Audited J01 :=
  certify J01 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- J02 · 重生与进神的国
   进入神的国在这段话里要求从水和圣灵而生，因而也要求有圣灵这一面。
   A = 从这里所指的水和圣灵而生
   B = 能够进神的国
   C = 在这里所指的圣灵生发范围内
   经 JHN 3:5  (¬A → ¬B)  把经文的若不就不能保留下来。
   释 JHN 3:5-8  (A → C)  保留圣灵的作用。
   只取必要性，不把必要条件倒成充分条件，也没有在这里裁断“水”的全部含义。
-/
def J02 : Argument := ⟨[
  (.arrow (.neg (.atom 0)) (.neg (.atom 1))),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 1) (.atom 2))⟩
theorem J02_audit : Audited J02 :=
  certify J02 [true, true, true] [
    [false, true, false],
    [true, true, false]] (by decide)

/- J03 · 在心灵和诚实里敬拜
   若采用耶稣给撒马利亚妇人的两个敬拜要求，地点即便合宜，缺少其中一面也不能满足这里对真正敬拜的完整要求。
   A = 是耶稣这里所说真正的敬拜
   B = 有心灵这一面
   C = 有诚实这一面
   D = 这一次虽然地点合宜，却实际缺少心灵与诚实中的至少一面
   经 JHN 4:21-24  (A → B)  从本段读出心灵。
   经 JHN 4:23-24  (A → C)  从本段读出诚实。
   释   (D → ¬(B ∧ C))  考察地点合宜而实际缺少一面的例子。
   所用词义依本中文译本。没有从这里否定所有共同聚会和具体礼仪的意义。
-/
def J03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2)),
  (.arrow (.atom 3) (.neg (.both (.atom 1) (.atom 2))))
], (.arrow (.atom 0) (.neg (.atom 3)))⟩
theorem J03_audit : Audited J03 :=
  certify J03 [true, true, true, false] [
    [true, false, true, true],
    [true, true, false, true],
    [true, true, true, true]] (by decide)

/- J04 · 听子与出死入生
   约翰所记的应许将听从子的话和信差他来者相联，结论包括出死入生与不至于定罪。
   A = 听见这里所说主的话
   B = 信差他来者
   C = 被宣告已经出死入生
   D = 在这项应许所说的意义上被定罪
   经 JHN 5:24  ((A ∧ B) → C)  保留两个前件。
   经 JHN 5:24  ((A ∧ B) → ¬D)  保留否定的后果。
   在该应许的语义范围内，不把不至于定罪理解作现今身体不再经历死亡。
-/
def J04 : Argument := ⟨[
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2)),
  (.arrow (.both (.atom 0) (.atom 1)) (.neg (.atom 3)))
], (.arrow (.both (.atom 0) (.atom 1)) (.both (.atom 2) (.neg (.atom 3))))⟩
theorem J04_audit : Audited J04 :=
  certify J04 [true, true, true, false] [
    [true, true, false, false],
    [true, true, true, true]] (by decide)

/- J05 · 生命的粮和不再饥渴
   在生命之粮的讲论中，来就耶稣且信他的人，同时落在不饿与不渴的应许中。
   A = 来就耶稣
   B = 信耶稣
   C = 在这讲论所指的意义上不饿
   D = 在这讲论所指的意义上不渴
   经 JHN 6:35  (A → C)  来就和不饿。
   经 JHN 6:35  (B → D)  相信和不渴。
   这是对讲论的两项并读。没有借此否认信徒实际会有饥饿和饮水的需要。
-/
def J05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 2)),
  (.arrow (.atom 1) (.atom 3))
], (.arrow (.both (.atom 0) (.atom 1)) (.both (.atom 2) (.atom 3)))⟩
theorem J05_audit : Audited J05 :=
  certify J05 [true, true, true, true] [
    [true, true, false, true],
    [true, true, true, false]] (by decide)

/- J06 · 吃喝的讲论与圣餐的解释
   约翰六章同时讲到信与吃喝，是否因此只容许一种关于圣餐临在方式的解释？
   A = 本章把信和永生相联
   B = 本章也把吃喝主的肉血与生命相联
   C = 仅这两句话已唯一决定圣餐中临在的方式
   经 JHN 6:47  A  信与永生。
   经 JHN 6:53-56  B  吃喝与生命。
   没有在这两条记录上直接裁判象征、属灵领受、真实临在及其不同说明。
-/
def J06 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem J06_open : Open J06 :=
  certify_open J06 [true, true, true] [true, true, false] (by decide)

/- J07 · 活水与圣灵
   采用作者所加的解释，活水江河的应许与信者将要领受的圣灵相联。
   A = 按叙述者的解释理解耶稣在节期的邀请
   B = 把所说的活水与这里所指的圣灵相联
   C = 把这应许与信者将要领受的灵相联
   经 JHN 7:37-39  (A → B)  叙述者说明耶稣所指。
   释 JHN 7:39  (B → C)  保留经文对领受者及时间的说明。
   灵的赐下和实际水流分属所指与喻体。这里没有把这节用作自然现象的预测。
-/
def J07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem J07_audit : Audited J07 :=
  certify J07 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- J08 · 世界的光与跟从
   在世界之光的自称中，跟从者所得的应许有不在黑暗里行和得生命之光两方面。
   A = 按此处的意思跟从耶稣
   B = 在所说的黑暗里行
   C = 得着生命的光
   经 JHN 8:12  (A → ¬B)  负面的排除。
   经 JHN 8:12  (A → C)  正面的应许。
   黑暗与光按照上下文来解，不能用物理照度替代。
-/
def J08 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 1))),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.neg (.atom 1)) (.atom 2)))⟩
theorem J08_audit : Audited J08 :=
  certify J08 [true, false, true] [
    [true, true, true],
    [true, false, false]] (by decide)

/- J09 · 真理与自由
   若常守主道而进入他所说认识真理的关系，依据后句，真理就使人得自由。
   A = 照耶稣所说常守他的道
   B = 按这段话所论，得以晓得真理
   C = 得到真理所带来的自由
   经 JHN 8:31-32  (A → B)  以常守为条件。
   经 JHN 8:32  (B → C)  以真理使人得自由为后果。
   自由在段落中涉及罪与奴仆。此处没有把技术上的全部可行动作数等同于这种自由。
-/
def J09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem J09_audit : Audited J09 :=
  certify J09 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- J10 · 生来瞎眼与归罪
   耶稣就这位生来瞎眼者给的答复，反驳了每一个类似处境都必须归因于本人或父母某项罪的概括。
   A = 该人是这类生来瞎眼者的一例
   B = 耶稣否定门徒提出的这两种归因
   C = 凡是这一类处境都必须归因于本人或父母的罪
   经 JHN 9:1-2  A  保留门徒提问的对象。
   经 JHN 9:3  B  按所问因果关系读回答。
   释   (C → (A → ¬B))  把必然归因的全称主张用于这个人。
   这不表示当事人和父母从未犯过罪，也不许可把别人的苦难都归入一种目的。
-/
def J10 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem J10_audit : Audited J10 :=
  certify J10 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- J11 · 门与牧人
   耶稣在同一讲论中先后以门和好牧人自称，是否要求把两个比喻中一切物理性质都归给他？
   A = 经文有以门的自称
   B = 经文有以好牧人的自称
   C = 读者必须把门和牧人的全部物理性质都归给耶稣
   经 JHN 10:7-9  A  关于进门的比喻。
   经 JHN 10:11-14  B  关于牧人和羊的比喻。
   比喻的论域和映射维度须先确定。自称中的“是”并不会自行给出无条件的物理同一。
-/
def J11 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem J11_open : Open J11 :=
  certify_open J11 [true, true, true] [true, true, false] (by decide)

/- J12 · 羊、认识与跟从
   好牧人的讲论把听他的声音和跟随他归于同一群羊。
   A = 是这段话中主所说的羊
   B = 听他的声音
   C = 跟着他
   经 JHN 10:27  (A → B)  听见。
   经 JHN 10:27  (A → C)  跟从。
   描述羊的特征，没有给出凭一次外在表现就能无误判定某人身份的逆命题。
-/
def J12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem J12_audit : Audited J12 :=
  certify J12 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- J13 · 复活在我、生命也在我
   按耶稣对马大的话，信者即使经历死亡，仍在复活生命的应许中。
   A = 此人信耶稣
   B = 这人经历肉身死亡
   C = 这人是话中所指已经死去的信者
   D = 这人被应许仍要活
   释   ((A ∧ B) → C)  选取同时具备两项描述的人。
   经 JHN 11:23-26  (C → D)  将耶稣对马大的话按条件使用。
   不把拉撒路复生后的时间直接等同于末日复活的一切性质。
-/
def J13 : Argument := ⟨[
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2)),
  (.arrow (.atom 2) (.atom 3))
], (.arrow (.both (.atom 0) (.atom 1)) (.atom 3))⟩
theorem J13_audit : Audited J13 :=
  certify J13 [true, true, true, true] [
    [true, true, false, false],
    [true, true, true, false]] (by decide)

/- J14 · 洗脚的主和作仆人的门徒
   接受耶稣所给的榜样与主仆比较，门徒就有彼此俯就服事的责任。
   A = 接受主和老师给门徒洗脚这件事对自己的规范意义
   B = 承认主已给门徒彼此照样行的榜样
   C = 承认有彼此俯就服事的责任
   经 JHN 13:13-15  (A → B)  耶稣说明榜样的方向。
   规 JHN 13:16-17  (B → C)  按仆人与主人关系理解服事要求。
   这里读出彼此服事的要求，没有据此决定每个教会是否必须把洗脚立为相同形式的礼仪。
-/
def J14 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem J14_audit : Audited J14 :=
  certify J14 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- J15 · 新命令与门徒的记号
   门徒若依新命令彼此相爱，就具有耶稣所说让人认出门徒的记号。
   A = 在这些门徒中奉行主给的新命令
   B = 门徒照耶稣爱他们的样式彼此相爱
   C = 具有此处给人辨认门徒的记号
   规 JHN 13:34  (A → B)  新命令的内容。
   经 JHN 13:35  (B → C)  群体生活的可辨认性。
   从相爱到辨认记号的推论，没有把每个爱人的人都自动识别为某个组织的成员。
-/
def J15 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem J15_audit : Audited J15 :=
  certify J15 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- J16 · 平安与患难可以并存吗
   若接受耶稣的话，门徒在主里面有平安与在世上有苦难可以并存。
   A = 所论的门徒可以在基督里有平安
   B = 同一群门徒同时面临世上的苦难
   C = 凡在基督里能有平安者都不可能同时面临世上苦难
   经 JHN 16:33  A  保留平安的关系限定。
   经 JHN 16:33  B  保留世上的处境。
   释   (C → (A → ¬B))  检验一概排除并存的断言。
   把前者和后者分别置于经文限定的关系中。没有否定苦痛的真实性。
-/
def J16 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem J16_audit : Audited J16 :=
  certify J16 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- J17 · 合一与世界相信
   耶稣为门徒合一祈求并将此与见证相联，能否由此唯一确定所有教会必须采取的行政组织结构？
   A = 耶稣为后来的信者合一祈求
   B = 他将合一与世人认识差遣相联
   C = 祈祷文字唯一指定一种行政结构
   经 JHN 17:20-21  A  所祈求的合一。
   经 JHN 17:21-23  B  合一的见证意义。
   祈求有清楚方向。将它落实为特定组织结构还需进一步的教会论理由。
-/
def J17 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem J17_open : Open J17 :=
  certify_open J17 [true, true, true] [true, true, false] (by decide)

/- J18 · 记号的选择与写作目的
   约翰明确说还有未写下的记号，故这卷书不自称穷尽了耶稣所行的一切记号。
   A = 耶稣另外行过一些所说的记号
   B = 这些记号有未写在本书的
   C = 本书一致地宣称列尽了耶稣的所有记号
   经 JHN 20:30  (A ∧ B)  按作者的自述保留反例。
   释   (C → (A → ¬B))  穷尽性宣称若与自述一致，在已有另外记号的情况下不能同时承认遗漏。
   选择性和写作目的不能单独推出记述真实或虚假。这里仅处理“全都写下”这一全称主张。
-/
def J18 : Argument := ⟨[
  (.both (.atom 0) (.atom 1)),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem J18_audit : Audited J18 :=
  certify J18 [true, true, false] [
    [false, false, true],
    [true, true, true]] (by decide)

end Logos.Readings
