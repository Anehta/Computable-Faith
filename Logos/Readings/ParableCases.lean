import Logos.Logic

/- Generated from data/论证/18_ParableCases.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- L01 · 两个欠债的人
   在耶稣所设的情形中，两位欠债人都无力清偿，债主开恩免了两人的债。因此不能把先还得更多当作获免更多的原因。
   A = 两位欠债人都无力偿还
   B = 债主白白免了两人的债
   C = 较大一笔免债正是因为当事人先偿还了更多
   经 LUK 7:41-42  A  采用故事的设定。
   释 LUK 7:42  B  按开恩免债作白白给出的解释。
   释   ((A ∧ B) → ¬C)  在无力偿还且白白获免的读法下，排除因多还而多免这一原因。
   这里用的是比喻内的两人及先后关系，未把人的爱换算成货币。
-/
def L01 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem L01_audit : Audited L01 :=
  certify L01 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- L02 · 倒在路上的人和未曾施助的路人
   在好撒马利亚人的比喻里，有人看见伤者却走开，因此仅有看见不足以保证已经施行怜悯。
   A = 有路过的人看见受伤者
   B = 其中有看到而走开未施援的人
   C = 凡看到伤者的人都已施援
   经 LUK 10:31-32  A  保留看见这一动作。
   释 LUK 10:31-32  B  按从旁走过而没有施援理解本例。
   释   (C → (A → ¬B))  有一位看见却没有施援者便足以反驳保证。
   此处只用一个反例检验充分条件，没有凭职业推断整类人的品格。
-/
def L02 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem L02_audit : Audited L02 :=
  certify L02 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- L03 · 马大与马利亚
   马利亚在这次接待中选择坐下听道，耶稣也肯定这个选择，是否表示任何时候实际服事都没有价值？
   A = 马利亚在这次探访中坐着听耶稣的话
   B = 耶稣肯定她选择了上好的福分
   C = 任何时候的实际服事都毫无价值
   经 LUK 10:38-40  A  本次接待的情境。
   经 LUK 10:41-42  B  耶稣的评价。
   一次优先次序的判断不等于对所有服事的全称否定。
-/
def L03 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem L03_open : Open L03 :=
  certify_open L03 [true, true, true] [true, true, false] (by decide)

/- L04 · 无知财主与今晚
   财主储备充足而生命仍被索回的故事，反驳了足够库存无条件保证多年生命的说法。
   A = 故事中财主认为自己的积存足供多年
   B = 在故事中这人当晚就被索取生命
   C = 凡有他这般积存的人都保证在此后存活多年
   经 LUK 12:18-19  A  财主的储存和自我评估。
   经 LUK 12:20  B  故事中的反转。
   释   (C → (A → ¬B))  对故事中的积存情况应用该保证。
   反驳对寿命的保证，未把所有储备都判为愚昧。
-/
def L04 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem L04_audit : Audited L04 :=
  certify L04 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- L05 · 西罗亚塔的死者
   耶稣拒绝用西罗亚塔的遭遇证明死者比耶路撒冷的其他人更有罪。
   A = 这十八人遭遇塔倒塌而死
   B = 耶稣否定他们因此比其他居民更有罪的判断
   C = 该遭遇本身按耶稣的判断必定证明他们更有罪
   经 LUK 13:4  A  列出所讨论的遭遇。
   经 LUK 13:4-5  B  保留回答的否定。
   释   (C → (A → ¬B))  按同一位回答者的立场检验那项充分条件。
   他随即提出悔改的呼召。拒绝比较定罪不等于否认人人需要悔改。
-/
def L05 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem L05_audit : Audited L05 :=
  certify L05 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- L06 · 无花果树再留一年
   园丁请求暂缓砍下树木，又保留以后检验果子的安排，所以暂缓处置的请求本身没有取消结果的要求。
   A = 园丁请求再留一段时间
   B = 请求中仍保留结果与否的后续差别
   C = 凡提出宽限就是取消结果的要求
   经 LUK 13:8  A  延期与照料。
   经 LUK 13:9  B  保留两种后果。
   释   (C → (A → ¬B))  用后续检验反驳取消要求的概括。
   一年是故事中的期限，不据此推定每个人的悔改时限。
-/
def L06 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem L06_audit : Audited L06 :=
  certify L06 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- L07 · 芥菜种、面酵与开端
   按芥菜种的比喻，起初显得微小不足以证明后来的影响也必微小。
   A = 比喻中的种子起初被描绘为微小
   B = 后来被描绘为长成大树
   C = 只要起初微小就不可能长成大树
   经 MAT 13:31-32  A  故事的开端。
   经 MAT 13:32  B  故事中的后果。
   释   (C → (A → ¬B))  把被检验的全称保证用于一例。
   比较点是反差与成长。本项不把比喻语言当作对所有植物作科学排序。
-/
def L07 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem L07_audit : Audited L07 :=
  certify L07 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- L08 · 藏宝和寻珠
   在两则并列比喻里，发现珍宝与寻得重价珠子的人都以变卖一切取得所看中的对象。
   A = 采用这两则比喻的情节
   B = 发现宝贝的人变卖所有以买田
   C = 寻珠的人变卖所有以买珠
   经 MAT 13:44  (A → B)  第一则的选择。
   经 MAT 13:45-46  (A → C)  第二则的选择。
   叙述的是两位比喻人物的相同选择。没有从买卖细节推出天国可以用钱购买。
-/
def L08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem L08_audit : Audited L08 :=
  certify L08 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- L09 · 网与最后的分别
   按撒网比喻结尾的解释，末了的分别交给天使，因此不能仅凭这个角色分派宣称终审权专属眼下的门徒。
   A = 接受耶稣对撒网比喻末了分别的说明
   B = 该段将末后的分别托付给天使
   C = 单凭此段的角色分派即可证明末后的分别只托付给现在的门徒
   经 MAT 13:47-50  (A → B)  保留耶稣指定的执行者。
   释   (B → ¬C)  按天使与现今门徒并非相同群体来读专属主张。
   限定末后的分别，不取消现今生活中的分辨和照顾。
-/
def L09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem L09_audit : Audited L09 :=
  certify L09 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- L10 · 两个儿子与谁真的遵命
   答应去却没有去的儿子构成反例，口头应允不能保证已经遵行父的意思。
   A = 故事中有儿子口头答应
   B = 同一位答应的儿子并未照做
   C = 只要口头答应就必照做
   经 MAT 21:28-31  A  保留肯定的回答。
   经 MAT 21:28-31  B  跟踪同一位的行动。
   释   (C → (A → ¬B))  这个实例不符合口头保证。
   本项不依赖两个儿子在异文里的先后次序，只用应允与行动的差别。
-/
def L10 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem L10_audit : Audited L10 :=
  certify L10 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- L11 · 筵席与回报
   耶稣要求顾念那些无力回请的人，这排除了把有能力回请当成所有受邀者的必要条件。
   A = 依从耶稣在此关于邀请的劝勉
   B = 邀请范围内有不能回请的人
   C = 每个受邀请者都必须有能力回请
   规 LUK 14:12-14  (A → B)  明确纳入不能报答的人。
   释   (B → ¬C)  一个不能回请者反驳普遍必要条件。
   这是对接待动机与范围的检验，未由此禁止一切朋友间的共同进餐。
-/
def L11 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem L11_audit : Audited L11 :=
  certify L11 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- L12 · 计算代价与开始建造
   在耶稣的楼房比喻里，只动工而没有能力完成，不能显示已具备完成的费用。
   A = 比喻中此人已打地基却缺少完成所需费用
   B = 此人开始建造而当时并没有足额费用
   C = 只要已开始建造就必定已有足额费用
   例 LUK 14:28-30  (A → B)  具体化未先计算能否盖成的情境。
   释   (B → ¬C)  给出一个开工而没有足额费用的反例。
   只处理楼房的类比，未把门徒的代价化约为金钱。
-/
def L12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem L12_audit : Audited L12 :=
  certify L12 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- L13 · 失钱与找回的喜乐
   按耶稣对失钱比喻的说明，罪人悔改属于在神的使者面前有欢喜的情形。
   A = 在比喻所指的范围有一个罪人悔改
   B = 出现了所喻的失而复得的情形
   C = 按耶稣所说，在神的使者面前有欢喜
   释 LUK 15:8-10  (A → B)  以悔改对应找回。
   经 LUK 15:9-10  (B → C)  以找回的喜乐说明悔改的喜乐。
   喜乐指向找回，不能倒推先故意失落是好的。
-/
def L13 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem L13_audit : Audited L13 :=
  certify L13 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- L14 · 财主、拉撒路与听从
   照亚伯拉罕在故事末尾的回答，若不听摩西和先知，便不能保证即使有人从死里复活也一定说服他们。
   A = 这些人不听从摩西和先知
   B = 按故事的答复，即使出现这记号他们也不听劝
   C = 对这些人出现这记号足以保证听劝
   经 LUK 16:29-31  (A → B)  保留反事实语境。
   释   (B → ¬C)  同一反事实条件下检验说服保证。
   这里考察说服的充分性，和复活事件是否发生分属两个问题。
-/
def L14 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem L14_audit : Audited L14 :=
  certify L14 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- L15 · 不义的官与恒切祷告
   若接受路加说明的比喻目的，不能把延迟本身当作必须放弃祈祷的命令。
   A = 按路加指明的目的应用本比喻
   B = 在等候中仍应祷告，不可灰心
   C = 每次等候一有延迟就必须放弃祷告
   经 LUK 18:1-8  (A → B)  采用叙述者明确给的目的。
   释   (B → ¬C)  继续与必须放弃在这个等候情境中相斥。
   由不义者作比较不表示神也不义，更没有给出应允的具体时刻。
-/
def L15 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem L15_audit : Audited L15 :=
  certify L15 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- L16 · 撒该与补偿
   撒该的表态把对穷人的分给与对所讹诈者的补偿并列。
   A = 按路加记录的撒该表态来理解他的回应
   B = 有分给穷人的许诺
   C = 有若曾讹诈就补偿的许诺
   经 LUK 19:8  (A → B)  分给穷人的部分。
   经 LUK 19:8  (A → C)  有条件的偿还部分。
   这是个人回应，不能把数额直接定为所有时期、所有个案的统一规则。
-/
def L16 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem L16_audit : Audited L16 :=
  certify L16 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- L17 · 穷寡妇的两个小钱
   耶稣对穷寡妇奉献的评价表明，投入的绝对金额不是这里判定谁投得更多的唯一根据。
   A = 按钱数比较，有比寡妇投得更多的人
   B = 耶稣在这个评价中称她投得比众人更多
   C = 这次评价只按投入的绝对金额排序
   释 MRK 12:41-42  A  采用好些财主投若干钱与两个小钱之间的数量反差。
   经 MRK 12:43-44  B  保留耶稣给的评价与解释。
   释   (C → (A → ¬B))  只按金额排序便不允许该评价反转。
   只反驳把评语化约为绝对金额。没有要求贫困者重复此举，也没有排除上下文中对压榨寡妇的批评。
-/
def L17 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem L17_audit : Audited L17 :=
  certify L17 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- L18 · 灯油与未知时刻
   按十个童女比喻的结尾，日期时辰未明的应用是警醒，不能借此支持完全不准备。
   A = 按比喻结尾应用不知道日子和时辰的处境
   B = 应当警醒预备
   C = 完全不警醒也充分履行此项要求
   规 MAT 25:10-13  (A → B)  取耶稣给出的应用。
   释   (B → ¬C)  完全欠缺警醒无法满足警醒要求。
   保留警醒这一应用，不强行为每件器物指定唯一教义对应。
-/
def L18 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem L18_audit : Audited L18 :=
  certify L18 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- L19 · 托付数额与同一句称许
   在才干比喻中，领五份和领两份者得同样的关键称许，因此托付数量不同并不要求忠心的评价也不同。
   A = 两个仆人初次受托数额不同
   B = 主人都称这两人为良善忠心
   C = 凡受托额不同就不可能在忠心上同得这句称许
   经 MAT 25:14-15  A  初始数额不同。
   经 MAT 25:20-23  B  两次称许的共同点。
   释   (C → (A → ¬B))  将数额决定论应用于这两位仆人。
   本项比较称许措辞。没有将经济回报率定为衡量信仰的普遍尺度。
-/
def L19 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem L19_audit : Audited L19 :=
  certify L19 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

end Logos.Readings
