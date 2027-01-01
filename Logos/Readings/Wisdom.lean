import Logos.Logic

/- Generated from data/论证/04_Wisdom.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- W01 · 约伯能否反驳“受苦必因这人的罪”
   把每场苦难都判为当事人某项罪的惩罚，不能容纳约伯记开头给出的这个实例。
   A = 约伯受了所述苦难
   B = 这次苦难由约伯自己的罪所招致
   C = 每个受苦者的每场患难都是自身犯罪的惩罚
   经 JOB 1:13-19  A  叙述约伯遭受的灾祸。
   经 JOB 2:3  ¬B  把神关于无故毁灭的评价用于这次灾祸。
   释   (C → (A → B))  若全称假说成立，也须适用到本例。
   无故受害针对这一次灾祸，不声称约伯在每一种意义下完全无罪。
-/
def W01 : Argument := ⟨[
  (.atom 0),
  (.neg (.atom 1)),
  (.arrow (.atom 2) (.arrow (.atom 0) (.atom 1)))
], (.neg (.atom 2))⟩
theorem W01_audit : Audited W01 :=
  certify W01 [true, false, false] [
    [false, false, true],
    [true, true, true],
    [true, false, true]] (by decide)

/- W02 · 哀哭与信靠可否同时存在
   同一首诗中既有哀告又有信靠，足以反驳一首祷告不能同时表达两者的说法。
   A = 这首诗表达哀告
   B = 这首诗表达信靠
   C = 没有一首祷告可以表达两者
   经 PSA 13:1-2  A  诗人追问还要等多久。
   经 PSA 13:5-6  B  诗人在结尾表达倚靠。
   释   (C → ¬(A ∧ B))  全称禁令应用到本诗。
   这里说的是一首祷告整体，并未假定所有情绪在同一瞬间同样强烈。
-/
def W02 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.neg (.both (.atom 0) (.atom 1))))
], (.neg (.atom 2))⟩
theorem W02_audit : Audited W02 :=
  certify W02 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- W03 · 仇敌饥渴时的具体援助
   在仇敌同时饥渴的场合，箴言把给食物和给水都列为回应。
   A = 这位仇敌既饿又渴
   B = 仇敌饥饿
   C = 应给他食物
   D = 应给他水喝
   E = 仇敌口渴
   释   (A → (B ∧ E))  拆开场景中的两项需要。
   经 PRO 25:21  (B → C)  饥饿的情形。
   经 PRO 25:21  (E → D)  口渴的情形。
   对照保罗引用的旧约训诲。这里保留积极给与的要求，没有从报复的功利计算推导爱。
-/
def W03 : Argument := ⟨[
  (.arrow (.atom 0) (.both (.atom 1) (.atom 4))),
  (.arrow (.atom 1) (.atom 2)),
  (.arrow (.atom 4) (.atom 3))
], (.arrow (.atom 0) (.both (.atom 2) (.atom 3)))⟩
theorem W03_audit : Audited W03 :=
  certify W03 [true, true, true, true, true] [
    [true, false, false, false, false],
    [true, true, false, true, true],
    [true, true, true, false, true]] (by decide)

/- W04 · 智慧格言是否无条件相撞
   只知有时当回话、有时不当回话，能否判定此刻两种责任一定冲突？
   A = 回话会使人同陷愚昧
   B = 不回话会纵容自以为是
   C = 此时同时有两项相反的要求
   D = 此时有不回话的要求
   E = 此时有回话的要求
   释 PRO 26:4  (A → D)  按该节给的风险说明不回答的情形。
   释 PRO 26:5  (B → E)  按下一节给的风险说明回答的情形。
   释   (C → (D ∧ E))  有冲突须有两项义务。
   释   ((D ∧ E) → C)  把两项视为同一场合下相反的要求。
   必须先判明会不会随同愚昧或让对方自以为有智慧。这里的两个条件是解释者的情境拆分。
-/
def W04 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 3)),
  (.arrow (.atom 1) (.atom 4)),
  (.arrow (.atom 2) (.both (.atom 3) (.atom 4))),
  (.arrow (.both (.atom 3) (.atom 4)) (.atom 2))
], (.atom 2)⟩
theorem W04_open : Open W04 :=
  certify_open W04 [true, true, true, true, true] [false, false, false, false, false] (by decide)

/- W05 · 相伴与扶起
   若二人同行并有一人跌倒，按这段论证，他便具有可由同伴扶起的机会。
   A = 两人结伴
   B = 其中一人跌倒
   C = 跌倒者有同伴在旁
   D = 有得到同伴扶助的机会
   释 ECC 4:9  (A → C)  同路相伴是论证的场景。
   经 ECC 4:10  ((B ∧ C) → D)  诗文以跌倒时的帮助说明相伴的益处。
   可得帮助是机会，并不预言同伴必定出手。
-/
def W05 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 2)),
  (.arrow (.both (.atom 1) (.atom 2)) (.atom 3))
], (.arrow (.both (.atom 0) (.atom 1)) (.atom 3))⟩
theorem W05_audit : Audited W05 :=
  certify W05 [true, true, true, true] [
    [true, true, false, false],
    [true, true, true, false]] (by decide)

/- W06 · 爱情是否可以标价买到
   若一个人倾尽家财仍不能藉交易买得爱情，足够财富必然能买得爱情的说法就站不住。
   A = 设想的买主拿出其全部家产
   B = 只要这位买主倾其所有就必能买得爱情
   C = 这一次交易取得了爱情
   例   A  采用诗中的设想。
   释 SNG 8:7  (A → ¬C)  把被藐视的出价解释为无法以此购买爱情。
   释   (B → (A → C))  把所质疑的保证用到这个买主。
   按雅歌的爱情诗体读作反对交易化的陈述。神与教会的寓意读法另需依据。
-/
def W06 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.neg (.atom 2))),
  (.arrow (.atom 1) (.arrow (.atom 0) (.atom 2)))
], (.neg (.atom 1))⟩
theorem W06_audit : Audited W06 :=
  certify W06 [true, false, false] [
    [false, true, false],
    [true, true, true],
    [true, true, false]] (by decide)

/- W07 · 谁是万物的所有者
   被拿来奉献的受造物本已属主，奉献者不能以原始所有者自居。
   A = 是地上被献的东西
   B = 在地和其中万物之内
   C = 原本就属主
   释   (A → B)  实例化所讨论的范围。
   经 PSA 24:1  (B → C)  以诗人的归属宣告为前提。
   不由此否定人间财产权。比较的是受造者和创造主对同一物的关系。
-/
def W07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem W07_audit : Audited W07 :=
  certify W07 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

end Logos.Readings
