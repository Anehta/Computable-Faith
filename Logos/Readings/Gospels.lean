import Logos.Logic

/- Generated from data/论证/19_Gospels.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- A01 · 博士的来访和所拜的那一位
   依马太的指称连续性，博士寻找新生的王，后来在屋里向那孩子俯伏敬拜。
   A = 博士说要找新生的犹太人之王，并且要拜他
   B = 他们进入屋子，看见孩子而俯伏敬拜
   C = 叙事把所寻的王和后来所拜的孩子连作同一位
   经 MAT 2:1-2  A  来意。
   经 MAT 2:9-11  B  找到孩子与敬拜。
   释   ((A ∧ B) → C)  按前后所寻对象相同来读这一段。
   指称连续属于叙事解释。经文没有给博士总人数，也不能从礼物种类数反推人数。
-/
def A01 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem A01_audit : Audited A01 :=
  certify A01 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- A02 · 受洗场景中有哪些行动
   在耶稣受洗的相应记载中，灵的降临与从天而来的爱子宣告同时属于这一场景。
   A = 将马太和路加记载的受洗当作所考察的同一场景
   B = 叙事有圣灵降临在耶稣身上的描写
   C = 叙事有从天来的声音称耶稣为爱子
   经 MAT 3:16  (A → B)  灵的行动。
   经 LUK 3:21-22  (A → C)  天上的声音。
   同一场景中的多重行动为位格分别提供材料。该合取没有证明本体数目或穷尽性。
-/
def A02 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem A02_audit : Audited A02 :=
  certify A02 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- A03 · 试探中也会引用经文
   试探者也会引用经上的话，而耶稣拒绝他建议的行动。因此出现引文不足以保证应用正确。
   A = 试探者用经上的话支持一项行动
   B = 耶稣以不可试探主回应，没有认可该应用
   C = 任何应用只要伴随一条经文引语就必获耶稣认可
   经 LUK 4:9-11  A  提取引用行为。
   经 LUK 4:12  B  保留答复。
   释   (C → (A → ¬B))  将不附条件的引用保证应用于本例。
   只检验引文与应用的关系，不把引语的真假、说话者和行动命令混成一项。
-/
def A03 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem A03_audit : Audited A03 :=
  certify A03 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- A04 · 百夫长的信心和外来者
   在迦百农的故事里，耶稣称赞一位百夫长的信心，这给“受称许者只能来自以色列内部”提供反例。
   A = 此例中百夫长被视为以色列以外的人
   B = 清楚记有耶稣称许这位百夫长的信心
   C = 耶稣所称许信心的人全在以色列内部
   释 MAT 8:5-11  A  依据以色列和东西来客的对照识别人物处境。
   经 MAT 8:10  B  信心的称许。
   释   (C → (A → ¬B))  将只限内部的假设用于此人。
   把这位百夫长当作以色列以外的人，是依据紧邻的比较与东西来客之说作出的解释。
-/
def A04 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem A04_audit : Audited A04 :=
  certify A04 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- A05 · 赦罪的宣告和可见的记号
   按马可和路加所述瘫子一例，耶稣把可见的行动当作说明赦罪权柄的记号。
   A = 在路加和马可共有的这则记载中解释耶稣让人起来行走的命令
   B = 把命令放在瘫子得赦罪宣告所引发的争议里
   C = 把命令和随后的行动按作者所记耶稣的目的读作赦罪权柄的记号
   经 LUK 5:20-24  (A → B)  辨认争议由何而起。
   经 MRK 2:9-12  (B → C)  按耶稣自己说明的目的识别记号。
   目标是叙事赋予记号的用途。由一个可见现象推断任何不可见权柄并非纯逻辑规则。
-/
def A05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem A05_audit : Audited A05 :=
  certify A05 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- A06 · 安息日的反问和沉默
   马可记有耶稣提出行善与行恶的反问，对方不作声。仅由这两件事，能否推知每位在场者内心都已赞同他？
   A = 耶稣提出安息日行善的反问
   B = 被问者不作声
   C = 所有在场者内心都已赞同耶稣
   经 MRK 3:4  A  反问。
   经 MRK 3:4  B  沉默。
   沉默并不等于明确赞同。同章随后出现的反应需要另作证据。
-/
def A06 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem A06_open : Open A06 :=
  certify_open A06 [true, true, true] [true, true, false] (by decide)

/- A07 · 有根和暂时欢喜
   在撒种比喻里，有人听道时立刻欢喜，后来却退去。起初的欢喜不足以保证一直持守。
   A = 有一类人起初听见就欢喜领受
   B = 其中有在患难中跌倒的例子
   C = 凡起初欢喜的人必定一直持守
   经 MRK 4:16  A  最初接受。
   经 MRK 4:17  B  后来遭遇。
   释   (C → (A → ¬B))  保证不能容许这一反例。
   这里只用比喻中的一种土壤作反例。未据此判定一个真实人物最终能否得救。
-/
def A07 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem A07_audit : Audited A07 :=
  certify A07 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- A08 · 回家述说和实际见证
   按格拉森一例，受恩者蒙吩咐回去讲述怜悯，随后所传的是耶稣为他做的事。
   A = 把马可记载的吩咐和执行接续起来读
   B = 该人受托告诉亲属主怎样怜悯他
   C = 他述说耶稣所做的事，被叙事置于回应所托的位置
   经 MRK 5:18-19  (A → B)  回去告诉亲属。
   释 MRK 5:20  (B → C)  把随后宣讲的内容读成对先前差遣的回应。
   这条叙事连接值得留意。它本身没有裁定所有场合都应以同一种方式公开讲述个人经历。
-/
def A08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem A08_audit : Audited A08 :=
  certify A08 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- A09 · 怜悯、休息和众人的需要
   在这次离开人群的记载中，对门徒休息的关切与看见众人便怜悯的行动均被保留。
   A = 采纳马可这段连续叙事
   B = 耶稣说门徒可以到旷野歇息
   C = 他看见众人如羊无牧便怜悯并教导
   经 MRK 6:30-32  (A → B)  门徒有休息的需要。
   经 MRK 6:33-34  (A → C)  众人得到怜悯与教导。
   同一叙事同时顾及两方面，没有推出任何一次他人的要求都必须压倒休息。
-/
def A09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem A09_audit : Audited A09 :=
  certify A09 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- A10 · 递给门徒与分给众人
   按给众人吃饼的记载，门徒接过所给的饼，再把食物分给人群。
   A = 合读马太和马可关于五饼一例的分发过程
   B = 门徒从耶稣接过所给的饼
   C = 门徒成为把饼分给众人的传递者
   经 MAT 14:19  (A → B)  耶稣递给门徒。
   释 MRK 6:41-42  (B → C)  按事先说明的分发目的和众人吃饱的记载承接。
   只对齐叙述中的行动者和传递关系。此处不从余下的筐数推出最初的食物以何种机制增多。
-/
def A10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem A10_audit : Audited A10 :=
  certify A10 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- A11 · 迦南妇人与终局
   按这段问答的结局，不能只截取先前沉默就说耶稣到最后都没有回应那位妇人。
   A = 起初耶稣没有回答求助的迦南妇人
   B = 后来耶稣称许同一位妇人的信心并回应所求
   C = 该叙事中凡起初没有得到答复者到最后必然得不到答复
   经 MAT 15:22-23  A  最初的沉默。
   经 MAT 15:27-28  B  后来的答复。
   释   (C → (A → ¬B))  检验从沉默推至永远不回答的概括。
   这里考察叙事先后，没有抹去段落中关于差遣范围的困难用语。
-/
def A11 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem A11_audit : Audited A11 :=
  certify A11 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- A12 · 认出基督和接受受苦的道路
   彼得可以正确说出基督的称号，又立即抗拒受苦的预告。因此说对称号不能保证已经接受使命的全部内容。
   A = 彼得说耶稣是基督
   B = 同一次叙事中他对受苦的预告提出抗拒
   C = 正确说出基督称号者必定已经全然接受这项受苦使命
   经 MRK 8:27-29  A  认信。
   经 MRK 8:31-33  B  干预与被责备。
   释   (C → (A → ¬B))  以称号保证接受全部使命就不能留下本例。
   这是对叙事中同一人物的两个反应作比较，没有据一幕决定其终身的信仰。
-/
def A12 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem A12_audit : Audited A12 :=
  certify A12 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- A13 · 山上的声音和听从
   将两处登山变像的记载对读，云中声音既指认爱子，也要求门徒听他。
   A = 按马太和马可共同描述的变像场景来读
   B = 声音指认耶稣为爱子
   C = 声音吩咐听他
   经 MAT 17:5  (A → B)  宣告身份。
   经 MRK 9:7  (A → C)  要求听从。
   保留身份宣告与听从的命令。两卷记载并列没有自动增加两份独立的历史证据。
-/
def A13 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem A13_audit : Audited A13 :=
  certify A13 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- A14 · 求赦与饶恕别人
   按祷告中的教导，若祈祷时想起对人怀怨，应将对人的饶恕也放在自己祈求赦免的处境中。
   A = 祈求自己蒙赦时也正有得罪自己的人在心上
   B = 属于经文所论祷告而与人有嫌隙的处境
   C = 被要求也去饶恕人
   释 LUK 11:4  (A → B)  把所论的祷告和人际亏欠放在同一处境。
   规 MRK 11:25  (B → C)  取站着祷告有嫌隙时的劝勉。
   饶恕、恢复信任、重新接触和免除一切责任没有在这里等同。
-/
def A14 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem A14_audit : Audited A14 :=
  certify A14 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- A15 · 神的国在心里还是在中间
   本译本正文采用“心里”且脚注列“中间”。仅据这一版的排印先后，是否已排除后一解释？
   A = 此译本正文使用心里的措辞
   B = 译本同时列出中间的异译
   C = 仅由正文和脚注的排列就能排除中间的解释
   经 LUK 17:20-21  A  读取本版正文。
   释 LUK 17:21  B  读取此节脚注，未将脚注当第二次发言。
   这项问题特别保留译本脚注。若要裁决原意，还要研究原文、听众和上下文。
-/
def A15 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem A15_open : Open A15 :=
  certify_open A15 [true, true, true] [true, true, false] (by decide)

/- A16 · 无人知道日子与警醒
   按马可这段话，不知道时刻是对众人发出警醒要求的理由。
   A = 将自己包括在这里所指不知时刻的听众内
   B = 属于不知道何时临到却要预备的仆人所比喻的人
   C = 应当警醒
   释 MRK 13:32-36  (A → B)  应用远行主人和看门者的比喻。
   规 MRK 13:37  (B → C)  末句扩大劝勉范围。
   “子也不知道”所涉及的基督论问题在另一案讨论，未把警醒变成可以推算日期的许可。
-/
def A16 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem A16_audit : Audited A16 :=
  certify A16 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- A17 · 客西马尼的祈祷
   在园中的祷告中，表达希望苦杯离开和愿父的意思成全同时出现。不能把真诚表达所愿一概等同于拒绝顺服。
   A = 耶稣在祷告中表达苦杯离开的愿望
   B = 他在同一祷告中以父的意思为归向
   C = 任何表达个人愿望的祷告都不可能同时顺服父的意思
   经 MRK 14:35-36  A  陈明所愿。
   经 MRK 14:36  B  交托父意。
   释   (C → (A → ¬B))  两个要素在同一祷告中出现。
   只比较祈祷里显明的两层意思，没有据此完成一切有关基督意志的教义论证。
-/
def A17 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem A17_audit : Audited A17 :=
  certify A17 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- A18 · 妇女、害怕与一度没有传话
   马可记下妇女领受传话吩咐及因惧怕没有告诉人，是否由这两句就能推出她们往后一生都没有开口？
   A = 妇女听见要去告诉门徒的吩咐
   B = 记有她们出来时害怕，没有告诉人
   C = 她们此后一生在任何时刻都没有再提这件事
   经 MRK 16:7  A  吩咐。
   经 MRK 16:8  B  害怕与沉默。
   只检验时间量词。这里不以马可长结尾解决问题，也不预先裁定不同记述的历史关系。
-/
def A18 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem A18_open : Open A18 :=
  certify_open A18 [true, true, true] [true, true, false] (by decide)

/- A19 · 末期以前的动荡
   按路加这段警告，听见动荡的消息不等于可以断言末期立刻到了。
   A = 听见此处所指的动荡消息
   B = 按照此处的教导末期不能因此被断言立刻临到
   C = 单靠这消息就可断言末期已经即刻来临
   经 LUK 21:8-9  (A → B)  保留经文所给的次序和限制。
   释   (B → ¬C)  受限制的断言不能作无条件推断。
   没有对具体时代作末日日期预测。
-/
def A19 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem A19_audit : Audited A19 :=
  certify A19 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- A20 · 求被记念者与乐园的应许
   按路加的记载，那位求耶稣记念他的人得到同主在乐园里的应许。
   A = 是这段记载中请求耶稣记念的那位同钉者
   B = 是耶稣随即作答所指的那个人
   C = 在这次回答里领受与主同在乐园的应许
   释 LUK 23:40-42  (A → B)  把相邻回答的对象认作发问者。
   经 LUK 23:43  (B → C)  取答复的内容。
   指向这里的一位受应许者，未把个例变成主对所有人的无条件保证，也不由标点裁断中间状态。
-/
def A20 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem A20_audit : Audited A20 :=
  certify A20 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- A21 · 一粒麦子、死亡与结果
   按麦粒比喻，不死仍旧是一粒，所以在本比喻中要结出许多子粒就必须经过所说的死。
   A = 在此比喻中仍旧只是一粒
   B = 经历比喻所说的死
   C = 在这个比喻中结出许多子粒
   经 JHN 12:24  (¬B → A)  取若不死的结果。
   释   (A → ¬C)  以仍只是一粒和已结出许多子粒作对照。
   这是关于比喻的必要条件。没有把所有生命与成果的关系都约化为一条植物学定律。
-/
def A21 : Argument := ⟨[
  (.arrow (.neg (.atom 1)) (.atom 0)),
  (.arrow (.atom 0) (.neg (.atom 2)))
], (.arrow (.atom 2) (.atom 1))⟩
theorem A21_audit : Audited A21 :=
  certify A21 [false, true, true] [
    [false, false, true],
    [true, false, true]] (by decide)

/- A22 · 王权与真理的见证
   在彼拉多前的答话中，耶稣拒绝以这个世界为王国来源，并以给真理作见证说明自己的来意。
   A = 按约翰所记耶稣对彼拉多的答话来理解
   B = 他的国属于这里所说的这世界
   C = 他以给真理作见证说明来意
   经 JHN 18:36  (A → ¬B)  王国的归属。
   经 JHN 18:37  (A → C)  真理与来意。
   讨论国的来源和使命，不从这两节直接推出整套政治制度。
-/
def A22 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 1))),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.neg (.atom 1)) (.atom 2)))⟩
theorem A22_audit : Audited A22 :=
  certify A22 [true, false, true] [
    [true, true, true],
    [true, false, false]] (by decide)

/- A23 · 真实受死与所叙的见证
   约翰记述兵丁见耶稣已经死去，并保留见证者的申明。这段叙述明确把耶稣写为已死。
   A = 采用约翰在这里的叙述及其关于见证的说明
   B = 叙事说观察者见耶稣已经死了
   C = 文本报告了真实死亡，不能概括为只说身体从视野中消失
   经 JHN 19:33-35  (A → B)  取观察者的报告。
   释   (B → C)  区分死亡陈述与不再看见。
   本案重建叙事所作的断言。没有仅凭自述就完成独立的历史鉴定。
-/
def A23 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem A23_audit : Audited A23 :=
  certify A23 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- A24 · 主说若要他等候，是否保证不死
   书末保留了耶稣的条件句和作者对传闻的更正。不能把这句话转述成主保证那位门徒不死。
   A = 耶稣以若要他等候为条件说话
   B = 叙述者明说耶稣并没有说那门徒不死
   C = 凡出现此等候条件句就构成耶稣对不死的无条件断言
   经 JHN 21:22  A  保留若字。
   经 JHN 21:23  B  保留叙述者的更正。
   释   (C → (A → ¬B))  若条件句本身等于无条件断言，作者这项更正便不能同时成立。
   转述把一个假设改成了断言。约翰在此亲自纠正了这种读法。
-/
def A24 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem A24_audit : Audited A24 :=
  certify A24 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- A25 · 轻重的事与其余的事
   按耶稣论律法的轻重，公义怜悯信实不可忽略，且较轻的事项也不能借这个比较全部废掉。
   A = 遵循耶稣在这一次责备中所要求的次序
   B = 重视公义、怜悯、信实
   C = 可以因有较重之事就全部忽略所提的其他事项
   规 MAT 23:23  (A → B)  肯定较重的要求。
   规 MAT 23:23  (A → ¬C)  保留其他也不可不行的限制。
   这是耶稣对当时听众的纠正，不以这一条直接规定所有现今教会的奉献细节。
-/
def A25 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.neg (.atom 2)))
], (.arrow (.atom 0) (.both (.atom 1) (.neg (.atom 2))))⟩
theorem A25_audit : Audited A25 :=
  certify A25 [true, true, false] [
    [true, false, false],
    [true, true, true]] (by decide)

end Logos.Readings
