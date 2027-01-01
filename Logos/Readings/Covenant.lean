import Logos.Logic

/- Generated from data/论证/02_Covenant.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- V01 · 树上的果子与违命
   在叙事设定内，人作了明令禁止的事，构成违命。
   A = 神已禁止吃分别善恶树的果子
   B = 人实际吃了那树的果子
   C = 这一行为违背命令
   经 GEN 2:16-17  A  命令指明范围。
   经 GEN 3:6  B  叙事记载二人吃了。
   释   ((A ∧ B) → C)  同一对象、同一命令、命令仍然有效时才作此归类。
   这里没有证明后代承担相同罪责，也没有把果子补成苹果。
-/
def V01 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem V01_audit : Audited V01 :=
  certify V01 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- V02 · 蛇的否定能与警告同真吗
   若同一动作确实导致警告所指的死，蛇所作的相反保证就不真。
   A = 吃了被禁止的果子
   B = 吃的后果包括警告所指的死
   C = 吃了却绝不会遭遇那种死亡的保证为真
   经 GEN 2:17  (A → B)  把神的警告按条件句读。
   释 GEN 3:4  (B → ¬C)  把蛇所否定的死与警告中的死取为同一意义。
   “死”的意义和期限必须相同。保留这种解释条件，不从故事推出精确死亡时刻。
-/
def V02 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem V02_audit : Audited V02 :=
  certify V02 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- V03 · 万族与亚伯拉罕的福
   按加拉太书对后裔的解释，属于基督的人承受应许。
   A = 属于基督
   B = 按应许计入亚伯拉罕的后裔
   C = 在应许的承受者之列
   释 GAL 3:16, GAL 3:26-28  (A → B)  把在基督里合一与承受后裔身份联系起来。
   经 GEN 22:18, GAL 3:18  (B → C)  应许确定承受关系，非靠律法取得。
   这是保罗式的基督论阅读。仅凭希伯来文中“后裔”一个词，不足以独立确定这项识别。
-/
def V03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem V03_audit : Audited V03 :=
  certify V03 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- V04 · 先获拯救再领诫命
   在出埃及这件事上，以色列不能先靠履行后来在西奈颁布的律法来赚取已经发生的释放。
   A = 已经从埃及被领出
   B = 正式颁布这组诫命晚于此次释放
   C = 履行这组后来颁布的诫命是取得此前释放的先行条件
   经 EXO 19:1-4  A  到西奈时已出埃及。
   释 EXO 20:1-3  (A → B)  按叙事顺序，宣告释放在先，颁命在后。
   释   (B → ¬C)  不容许后来才可能满足的条件成为此前完成事件的先行条件。
   只论这两件事的先后与因果关系，不能推出诫命此后无关紧要。
-/
def V04 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem V04_audit : Audited V04 :=
  certify V04 [true, true, false] [
    [false, false, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- V05 · 寄居者算不算邻舍
   利未记把在以色列中寄居者也纳入爱如己的要求。
   A = 是住在以色列民中的寄居者
   B = 应按本地人相待
   C = 应爱他如己
   经 LEV 19:33-34  (A → B)  禁止欺负，按本地人相待。
   释 LEV 19:18  (B → C)  把同等对待应用到爱人如己的命令。十九章三十四节也直接重申这条命令。
   路加福音的比喻谈谁成为邻舍，两段角度不同。这里的对象是明文所指的寄居者。
-/
def V05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem V05_audit : Audited V05 :=
  certify V05 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- V06 · 圣洁与不偏待
   对参与该约的审判者，追求圣洁包括不因贫富而偏断。
   A = 审判者属于被呼召的会众
   B = 应在生活中分别为圣
   C = 审判时贫富双方都不可偏待
   经 LEV 19:1-2  (A → B)  命令面向全会众。
   释 LEV 19:15  (B → C)  以同章的具体判例说明圣洁在审判中的要求。
   对富人和穷人同样不偏待，未要求忽略各人实际需要。
-/
def V06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem V06_audit : Audited V06 :=
  certify V06 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- V07 · 旷野中的不信与安息
   希伯来书所指那一代中被拒绝者，并未进入所应许的安息。
   A = 是发怨言且在判决范围内、没有获豁免的一员
   B = 受不得入地的宣誓约束
   C = 进入这段论述所说的安息
   例   A  选取一名处在判决范围内的成员。
   经 NUM 14:26-30  (A → B)  经文同时列出豁免者。
   释 HEB 3:16-18  (B → ¬C)  按作者的预表性解释读应许之地。
   特指经文论及的不信者，保留约书亚和迦勒等例外。
-/
def V07 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem V07_audit : Audited V07 :=
  certify V07 [true, true, false] [
    [false, false, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- V08 · 只归主与异神
   若依约书亚的选择专一服事主，就不能继续敬奉列祖的异神。
   A = 采纳约书亚为自己家所作的选择
   B = 承认专一事奉耶和华的责任
   C = 继续事奉异神仍符合这一责任
   经 JOS 24:14-15  (A → B)  所作选择包含除去异神。
   经 EXO 20:3  (B → ¬C)  以第一诫约束同时效忠的可能。
   马太的对照对象是财富。这里只作效忠结构的对照。
-/
def V08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem V08_audit : Audited V08 :=
  certify V08 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- V09 · 遵行和被称义的方向
   遵诫的人是否必能以自己的功劳要求神称义？
   A = 人领受命令
   B = 此人遵守眼前的命令
   C = 因此拥有凭功劳要求称义的权利
   经 DEU 6:4-5  A  把诫命应用到一个听者。
   例   B  假设他履行了此项命令。
   命令规定应做的事。功劳、报酬与称义之间另有神学争论。
-/
def V09 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem V09_open : Open V09 :=
  certify_open V09 [true, true, true] [true, true, false] (by decide)

/- V10 · 爱神与爱近人不可择一
   若要兼守两条大诫命，就不能自称爱神同时选择恨弟兄。
   A = 两条大诫命都要守
   B = 遵守了爱近人的要求
   C = 持守对弟兄的爱
   D = 以恨弟兄为可接受的生活方式
   经 MAT 22:37-40  (A → B)  要兼守就须守第二条。
   释 LEV 19:17-18  (B → C)  弟兄包含在命令范围内。
   释 1JN 4:20  (C → ¬D)  对同一弟兄的爱与所说的恨不相容。
   “爱”不被压缩成一个情绪分数。这里取相斥的实践态度。
-/
def V10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2)),
  (.arrow (.atom 2) (.neg (.atom 3)))
], (.arrow (.atom 0) (.neg (.atom 3)))⟩
theorem V10_audit : Audited V10 :=
  certify V10 [true, true, true, false] [
    [true, false, false, true],
    [true, true, false, true],
    [true, true, true, true]] (by decide)

end Logos.Readings
