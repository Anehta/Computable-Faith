import Logos.Logic

/- Generated from data/论证/12_Hope.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- E01 · 愿你的国降临
   按马太的主祷文，愿神的名为圣、愿神的旨意行在地上同属祈求的内容。
   A = 采用马太所记主祷文的祈求
   B = 求父的名为圣
   C = 求国降临并求父的旨意行在地上
   经 MAT 6:9  (A → B)  面向父与圣名。
   经 MAT 6:10  (A → C)  国与旨意。
   这是祷告方向的并列，对照文本的措辞和长度可以不同。
-/
def E01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem E01_audit : Audited E01 :=
  certify E01 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- E02 · 为什么说“我们”的饮食
   若以全体祷告者为“我们”的指称，就不能把这项祈求限成只求自己一人的需要。
   A = 按主祷文求我们日用的饮食
   B = 祈求的我们包括自己和同祷者
   C = 祷告关切的范围不只自己一人
   释 MAT 6:11  (A → B)  按共同祷告的复数范围理解。
   释   (B → C)  该解释下共同范围至少包括另一人。
   “我们”所涵盖的具体群体需要解释。未从代词推出特定经济制度。
-/
def E02 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem E02_audit : Audited E02 :=
  certify E02 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- E03 · 求赦免和自己饶恕人
   依主祷文求赦免，也承认自己饶恕亏负者这一关系。
   A = 照马太的主祷文祈祷
   B = 向父求赦免
   C = 在祈祷中承认自己饶恕亏负者的关系
   经 MAT 6:12  (A → B)  求父免债。
   经 MAT 6:12  (A → C)  同一句中的人际关系。
   叙述祷告的内容。不能从说出口推出人已经做到，也不能把饶恕和恢复信任等同。
-/
def E03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem E03_audit : Audited E03 :=
  certify E03 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- E04 · 脱离试探与救拔
   这段祷告同时包含面对试探时的保护与脱离恶的祈求。
   A = 按这段主祷文祈求
   B = 求不陷入试探
   C = 求从恶中得拯救
   经 MAT 6:13  (A → B)  有关试探的祈求。
   经 MAT 6:13  (A → C)  有关救拔的祈求。
   不依一处译法裁决“恶”与“那恶者”之间的全部翻译问题。
-/
def E04 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem E04_audit : Audited E04 :=
  certify E04 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- E05 · 警醒能否被用来推算时刻
   按这里的论证，被要求警醒的门徒不能同时声称已经知道主来到的准确时间。
   A = 属于主当时所说不知道时辰的听者
   B = 在当时确实不知道主何日来到
   C = 在当时已经知道准确时刻
   经 MAT 24:42-44  (A → B)  按照说话的时点应用。
   释   (B → ¬C)  同一时间、同一问题上的知与不知相斥。
   把时间限定在这段话发出之时。未从未知推出将来没有事件。
-/
def E05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem E05_audit : Audited E05 :=
  certify E05 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- E06 · 在等候中仍要尽责
   照帖撒罗尼迦书信的劝勉，警醒与安静做工可以同为等候者的责任。
   A = 属于被劝勉警醒且有劳动能力的群体
   B = 应警醒谨守
   C = 当安静做工，尽本分
   经 1TH 5:5-8  (A → B)  白昼之子的警醒。
   经 2TH 3:10-13  (A → C)  分辨不肯做工，并劝其安静做工。
   不把不肯做工与失去工作能力混为一谈。
-/
def E06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem E06_audit : Audited E06 :=
  certify E06 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- E07 · 应许延迟与忍耐
   若按彼得后书把所说的迟延理解为宽容，就不能以这一次迟延本身当作应许已落空的充分证据。
   A = 发生本段所说的等候
   B = 文本给出与持守应许相容的宽容解释
   C = 这次等候本身排除一切应许仍成立的可能
   经 2PE 3:8-9  (A → B)  作者反对把主的忍耐等同于失信。
   释   (B → ¬C)  存在相容解释使逻辑排除失败。
   取作者给的解释，未测定任何末世日期。
-/
def E07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem E07_audit : Audited E07 :=
  certify E07 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- E08 · 审判与最小者
   在采纳这段比喻的认同关系时，向其中最小者所作的照顾也算向王所作。
   A = 给所指最小者中的饥饿者食物
   B = 对所指最小者做了比喻列举的事
   C = 比喻中的王视为向自己所做
   经 MAT 25:35-36  (A → B)  给饥者食物属于所列照顾。
   经 MAT 25:40  (B → C)  王给出认同关系。
   先限定在经文所说的“这些弟兄中最小的”范围，不偷偷预决其在不同释经传统中的范围。
-/
def E08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem E08_audit : Audited E08 :=
  certify E08 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- E09 · 都有交账的责任
   在提摩太后书的宣告里，活人和死人都没有因属于其中一类而被排除在审判范围之外。
   A = 是所指的活人
   B = 是所指的死人
   C = 在基督将施行的审判范围内
   经 2TI 4:1  (A → C)  活人。
   经 2TI 4:1  (B → C)  死人。
   没有据此给具体人物判定最后的结果。
-/
def E09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 2)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.either (.atom 0) (.atom 1)) (.atom 2))⟩
theorem E09_audit : Audited E09 :=
  certify E09 [true, true, true] [
    [true, false, false],
    [false, true, false]] (by decide)

/- E10 · 身体复活与生命的盼望
   按保罗对末次号筒的描述，在所论更新中必朽坏者要变为不朽坏，必死者要穿上不死。
   A = 在这段号筒与改变的应许范围内
   B = 朽坏被不朽坏所取代
   C = 必死被不死所取代
   经 1CO 15:51-53  (A → B)  朽坏与不朽坏。
   经 1CO 15:53-54  (A → C)  必死与不死。
   使用保罗的身体变化语言，并不提出自然科学的复活机理。
-/
def E10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem E10_audit : Audited E10 :=
  certify E10 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- E11 · 新创造中眼泪与死亡
   在启示录所描绘的终局里，神与人同住，并且不再有死亡。
   A = 进入这段新天新地应许的终局
   B = 神与人同住
   C = 死亡仍然存在
   经 REV 21:1-3  (A → B)  帐幕与同住。
   经 REV 21:4  (A → ¬C)  死亡和悲哀不再有。
   这是一项异象内的应许，不是对当今世界死亡率的经验断言。
-/
def E11 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.neg (.atom 2)))
], (.arrow (.atom 0) (.both (.atom 1) (.neg (.atom 2))))⟩
theorem E11_audit : Audited E11 :=
  certify E11 [true, true, false] [
    [true, false, false],
    [true, true, true]] (by decide)

/- E12 · 恶者与恶的终局
   当启示录把古蛇称作魔鬼、撒但，又叙述魔鬼受审，采用书内同一指称便可把审判述语归给同一叙事角色。
   A = 接受二十章的角色指称
   B = 本章所指的撒但与这里的魔鬼是同一叙事角色
   C = 撒但属于本章描述受审的对象
   经 REV 20:2  (A → B)  古蛇、魔鬼和撒但在此相连。
   释 REV 20:10  (B → C)  同一角色在后文接受审判。
   不从人间有欺骗行为直接推出这一位格存在。把创世记中的蛇等同于这一形象还需跨书解释。
-/
def E12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem E12_audit : Audited E12 :=
  certify E12 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- E13 · 等候与怜悯疑惑者
   犹大书中的等候包含持守在神的爱中，也包含向存疑者施怜悯的责任。
   A = 是犹大书劝勉的收信者
   B = 当持守在神的爱中等候
   C = 当怜悯所说存疑的人
   经 JUD 1:20-21  (A → B)  信徒的等候。
   经 JUD 1:22  (A → C)  对疑惑者的态度。
   按本译本对犹大书二十二节的读法。未把不同处境都交给一种处理方式。
-/
def E13 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem E13_audit : Audited E13 :=
  certify E13 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- E14 · 末后的邀请
   照这句邀请，愿意的人可以来白白取生命的水，无需先把它当作一项买卖。
   A = 属于经文所说愿意来取的人
   B = 可白白取生命的水
   C = 不须以购买价款换取这份邀请
   经 REV 22:17  (A → B)  取邀请中的愿意与白白领受。
   释   (B → C)  白白领受排除以买卖取得同一恩赐。
   采用启示录的意象。开放邀请不等同于所有人已经接受。
-/
def E14 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem E14_audit : Audited E14 :=
  certify E14 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

end Logos.Readings
