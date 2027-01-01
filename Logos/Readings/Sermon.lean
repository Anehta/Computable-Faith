import Logos.Logic

/- Generated from data/论证/16_Sermon.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- Q01 · 光与灯的位置
   在把门徒群体比作灯的情境中，使邻人无从看见并因此无从归荣耀给父，不能满足此处要灯照亮人的目的。
   A = 采取使灯完全无法照亮屋里人的做法
   B = 达不到使屋里人得到光的目的
   C = 充分实现此处所说灯台的功用
   经 MAT 5:14-15  (A → B)  从器物比喻读出功用。
   释 MAT 5:16  (B → ¬C)  按门徒之光的目的判断此做法。
   只讨论该比喻的功用，没有用它要求公开所有私人善行。动机与可见性另见 M04。
-/
def Q01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q01_audit : Audited Q01 :=
  certify Q01 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q02 · 成全与废掉
   若接受马太这里对耶稣使命的说明，就不能把他的来意概括为废除律法和先知。
   A = 按这段话承认耶稣所说的来意
   B = 他以成全描述来意，并排除以废掉为来意
   C = 他的来意恰是废掉而非成全
   经 MAT 5:17  (A → B)  记录所用的肯定与否定。
   释   (B → ¬C)  两个全称概括在同一意义下冲突。
   经文明确对比两种来意。哪些条文怎样在新约中应用仍需分论。
-/
def Q02 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q02_audit : Audited Q02 :=
  certify Q02 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q03 · 超过文士和法利赛人的义
   将耶稣给的否定条件按逆否读，进入天国者的义不能停在这里所说的标准以内。
   A = 义没有超过所说的标准
   B = 义超过所说的标准
   C = 能进天国
   经 MAT 5:20  (A → ¬C)  没有超过就不能进入。
   释   (¬B → A)  对同一个比较标准作二分。
   取必要条件。不从这里证明只要增加可见行为的次数就足够。
-/
def Q03 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 2))),
  (.arrow (.neg (.atom 1)) (.atom 0))
], (.arrow (.atom 2) (.atom 1))⟩
theorem Q03_audit : Audited Q03 :=
  certify Q03 [false, true, true] [
    [true, false, true],
    [false, false, true]] (by decide)

/- Q04 · 祷告需要堆积字数吗
   若父在祈求以前已知人的所需，便不能用“让父第一次得到这项信息”来证明必须反复堆字。
   A = 接受耶稣对此处父的认识之说明
   B = 祈求前父已知所需
   C = 只能靠这次重复的话使父初次知道所需
   经 MAT 6:7-8  (A → B)  取祷告前已经知道的前提。
   释   (B → ¬C)  同一主体同一所需不能既先已知又刚刚初知。
   没有禁止恒切祷告。同一请求再次提出和靠冗言传递未知信息是两个问题。
-/
def Q04 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q04_audit : Audited Q04 :=
  certify Q04 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q05 · 禁食与被人看见
   若刻意以憔悴的外表招人注意自己的禁食，就不符合这段话所要求的动机。
   A = 故意改变外貌让人知道自己禁食
   B = 把向人显示禁食当作目的
   C = 符合这段禁食教导所说的目的
   例 MAT 6:16  (A → B)  按耶稣举的实例识别动机。
   规 MAT 6:17-18  (B → ¬C)  不要把给人看当作目的。
   这里检验目的，没有把无意中被看见也定为相同动机。
-/
def Q05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q05_audit : Audited Q05 :=
  certify Q05 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q06 · 财宝与心在哪里
   采用耶稣关于财宝与心的关系，就不能说人的财宝全在一处而心与之毫无关联。
   A = 在这段所说的意义上财宝所在是某处
   B = 人的心也向着那里
   C = 心与此处的财宝毫无关联
   经 MAT 6:19-21  (A → B)  从财宝的所在到心的所在。
   释   (B → ¬C)  向着与全无关联互斥。
   这里以财宝指人实际看作珍贵之物。读者不能只看银行数额便判断一个人的内心。
-/
def Q06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q06_audit : Audited Q06 :=
  certify Q06 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q07 · 飞鸟、百合花与明天
   山上宝训把寻求神的国和义，与不让明日忧虑支配今日放在一起。
   A = 按这一段关于日用需要的教导来安排优先次序
   B = 以寻求神的国和义为先
   C = 不让对明日的忧虑支配今日
   规 MAT 6:31-33  (A → B)  先求的对象。
   规 MAT 6:34  (A → C)  今日与明日的区分。
   这是优先次序的教导。句内不含不用劳动、不可规划或绝不会遭遇匮乏的保证。
-/
def Q07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem Q07_audit : Audited Q07 :=
  certify Q07 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- Q08 · 量给别人的量器
   若以同一把量器衡量别人也受衡量，就不能要求一条仅凭“这是我”而免除同类衡量的特例。
   A = 接受量给人的量器也要量给自己的准则
   B = 同类处境下那个标准也适用于我
   C = 同类处境下只因是我就可对该标准例外
   经 MAT 7:1-2  (A → B)  接受所量和被量的对应。
   释   (B → ¬C)  个人名字本身不是这条对应里的豁免条款。
   同类处境才能比较。这并未取消第六节和后文所需的分辨。
-/
def Q08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q08_audit : Audited Q08 :=
  certify Q08 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q09 · 窄门与多数选择
   按宽门之路的描述，许多人选择它并不保证它通向生命。
   A = 有许多人走所举的那条宽路
   B = 这路在比喻里通向灭亡
   C = 只要人多就必定不通向灭亡
   经 MAT 7:13  A  取人数描述。
   经 MAT 7:13-14  B  取目的地描述。
   释   (C → (A → ¬B))  把多数保证应用于这一例。
   反驳从多数直接推出得生命。也不由此反推少数选择的每一条路都对。
-/
def Q09 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem Q09_audit : Audited Q09 :=
  certify Q09 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- Q10 · 磐石和沙土都遇到风雨
   两座屋子都经受风雨，所以不能把遵行主言的应许解释为绝无风雨。
   A = 在比喻里听且行者的房屋也遭遇风雨
   B = 听而不行者的房屋也遭遇风雨
   C = 这一对比明确按所遇风雨有无来区分两种建造者
   经 MAT 7:24-25  A  第一座屋子遭遇风雨。
   经 MAT 7:26-27  B  第二座屋子同样遇见。
   释   (C → ¬(A ∧ B))  用风雨有无来区分，至少要求有一方不遭遇。
   这里反驳对比喻的一个读法，不据具体灾祸给人定罪。
-/
def Q10 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.neg (.both (.atom 0) (.atom 1))))
], (.neg (.atom 2))⟩
theorem Q10_audit : Audited Q10 :=
  certify Q10 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- Q11 · 怜悯和召罪人
   若耶稣以病人需要医生解释与税吏罪人同席，把有罪本身看成不得接近他的充分条件就与这个例子冲突。
   A = 接受这次与被称为罪人的人同席的叙事和解释
   B = 至少有一位这样的人是耶稣愿意接近的对象
   C = 只要被归入这类罪人便必然不能被他接近
   经 MAT 9:10-13  (A → B)  由同席与召罪人得到一个具体反例。
   释   (C → ¬B)  无例外排除和实例不相容。
   接近与接纳悔改不等于称一切行为为善。
-/
def Q11 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 2) (.neg (.atom 1)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q11_audit : Audited Q11 :=
  certify Q11 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q12 · 白白得来和白白舍去
   若接受十二人这次受差时白白领受也白白给出的命令，就不能把对方先付交换价款当作这项恩赐的绝对条件。
   A = 这次受托的人把所领受的恩赐按命令给出去
   B = 给出这一恩赐不以出售为条件
   C = 取得这项恩赐必先支付其出售价格
   规 MAT 10:7-8  (A → B)  采用白白给出的要求。
   释   (B → ¬C)  以出售为必要条件与白白给予不合。
   约束在这一次差遣所指的恩赐。工人得供给与出售恩赐在这里分开。
-/
def Q12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q12_audit : Audited Q12 :=
  certify Q12 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q13 · 灵巧和驯良能否互相替代
   只具备审慎却完全缺少驯良，不能算遵守了耶稣给受差者的整条指示。
   A = 这人谨慎却完全不驯良
   B = 这人不具备所说的驯良
   C = 同时具备耶稣所说的两种品性
   D = 遵行了这里关于两种品性的整条指示
   例   (A → B)  提取反例的欠缺。
   释   (B → ¬C)  缺少其中一项就不能两项俱备。
   规 MAT 10:16  (D → C)  两种要求同时给出。
   只比较所要求的两个方面，不提供具体危险处境的行动指令。
-/
def Q13 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2))),
  (.arrow (.atom 3) (.atom 2))
], (.arrow (.atom 0) (.neg (.atom 3)))⟩
theorem Q13_audit : Audited Q13 :=
  certify Q13 [true, true, false, false] [
    [true, false, true, true],
    [true, true, true, true],
    [true, true, false, true]] (by decide)

/- Q14 · 接待受差者和接待差遣者
   依差遣话语的两项承接，接待这些受差的门徒被算作接待差耶稣来的那一位。
   A = 接待耶稣在这段话中差出的门徒
   B = 按本段的说法被算作接待耶稣
   C = 按本段的说法被算作接待差耶稣来的那一位
   经 MAT 10:40  (A → B)  第一层接待。
   经 MAT 10:40  (B → C)  第二层接待。
   被算作接待同一差遣体系的上游，不表示门徒、耶稣和父是同一个对象。
-/
def Q14 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem Q14_audit : Audited Q14 :=
  certify Q14 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- Q15 · 负轭和安息
   若按这里的呼召来就耶稣，学习他的柔和谦卑与得安息的应许可以并读。
   A = 按耶稣的邀请来到他面前并负他的轭
   B = 受教学习他的柔和谦卑
   C = 在心得安息的应许之内
   规 MAT 11:28-29  (A → B)  学习的方向。
   经 MAT 11:29-30  (A → C)  安息的邀请与应许。
   在本段读法中，安息并没有取消学习和跟从。此处没有为每种痛苦指定解除日期。
-/
def Q15 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem Q15_audit : Audited Q15 :=
  certify Q15 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- Q16 · 失去生命与得到生命
   耶稣所说为他失去生命和得着生命，是否必须读成同一时刻、同一意义下相互矛盾的陈述？
   A = 经文提到为主失去生命
   B = 又对这样的人说要得着生命
   C = 两句强制使用同一时刻同一意义且无法相容
   经 MAT 16:24-25  A  舍己跟从的语境。
   经 MAT 16:25  B  应许的方向。
   须说明今生、生命的终局、为己保全等语义。只把字面相同的词当作同一时点同一谓词会改变问题。
-/
def Q16 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem Q16_open : Open Q16 :=
  certify_open Q16 [true, true, true] [true, true, false] (by decide)

/- Q17 · 孩子、谦卑与大小
   依耶稣给出的孩子之例，自己谦卑不会自动使人在天国中失去为大的可能。
   A = 照所举的小孩子那样谦卑
   B = 耶稣称这样的人在天国里为大
   C = 这样的谦卑必排除在天国里为大的可能
   经 MAT 18:1-4  (A → B)  门徒关于大小的问题和耶稣的回答。
   释   (B → ¬C)  一个肯定实例排除必然否定。
   这里取谦卑的比较点，未把儿童的每一个特性都当作同等要求。
-/
def Q17 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q17_audit : Audited Q17 :=
  certify Q17 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q18 · 得罪、听从与和好的目标
   在耶稣所举已经听从的情形，若已达到得回弟兄的目标，就不能说经文仍要求无条件把每个后续阶段走完。
   A = 所述同伴在第一阶段已听从
   B = 在这段话的意义上已得回弟兄
   C = 不论是否听从都必须以拒不听从者的身份进入后续阶段
   经 MAT 18:15  (A → B)  听从与得回的关系。
   释 MAT 18:16-17  (B → ¬C)  后续处置有未听从的条件。
   只分析这段条件分支。它不能用于要求受害者私下面对危险或阻断保护、报告和求助。
-/
def Q18 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q18_audit : Audited Q18 :=
  certify Q18 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q19 · 富足与得救的可能
   若保留耶稣对人力和神能力的区分，不能把“在人不能”直接读成“在神也不可能”。
   A = 采纳耶稣对谁能得救这一问的回答
   B = 这里所说在人不能的事在神有可能
   C = 这件事对神也绝对不可能
   经 MAT 19:23-26  (A → B)  两个能力主体被区分。
   释   (B → ¬C)  对神而言可能与绝不可能不能同真。
   这没有把神的可能性换成每个具体人得救的实际性，也没有将财富宣称为得救的保证。
-/
def Q19 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem Q19_audit : Audited Q19 :=
  certify Q19 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- Q20 · 凯撒之物与神之物
   区分归给凯撒与归给神两项要求，是否仅凭这两项就能唯一决定一切时代的政教制度？
   A = 有归给凯撒的要求
   B = 有归给神的要求
   C = 两项已唯一决定每一时代的全部政教安排
   经 MAT 22:17-21  A  税钱问答中的一项要求。
   经 MAT 22:21  B  同一句话的另一项要求。
   银钱与形像的具体问答提供区分原则，未在这里形式化现代国家制度或个案法律意见。
-/
def Q20 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem Q20_open : Open Q20 :=
  certify_open Q20 [true, true, true] [true, true, false] (by decide)

end Logos.Readings
