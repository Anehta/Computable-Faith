import Logos.Logic

/- Generated from data/论证/01_Creation.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- C01 · 道也在受造物之内吗
   若一切受造物都由道而成，且没有自造，道就不在受造物之列。
   A = 道是受造物
   B = 道使自己成为受造物
   经 JHN 1:3  (A → B)  将经文的全称范围应用于道自身的假设。
   释   ¬B  使某物开始存在须区别于使自己开始存在。
   结论依赖“凡被造的”没有预先排除道。这里检验自我创造的逻辑，未单凭此步推出完整神性。
-/
def C01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.neg (.atom 1))
], (.neg (.atom 0))⟩
theorem C01_audit : Audited C01 :=
  certify C01 [false, false] [
    [true, false],
    [true, true]] (by decide)

/- C02 · 只敬拜创造主
   若对象是受造物，就不应把只归创造主的敬拜给它。
   A = 对象是受造物
   B = 对象是独一创造主
   C = 当把只属神的敬拜给该对象
   释 GEN 1:1, ISA 44:24  (A → ¬B)  区分创造者与被造者。
   经 DEU 6:13-14, MAT 4:10  (C → B)  将专属的敬拜限于主。
   对敬拜的限定取自诫命，不能从“被造”这个描述单独推出。
-/
def C02 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 1))),
  (.arrow (.atom 2) (.atom 1))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem C02_audit : Audited C02 :=
  certify C02 [true, false, false] [
    [true, true, true],
    [true, false, true]] (by decide)

/- C03 · 受造形象与咒诅
   对按神形象而造的人，不能一边称颂主，一边以同一口咒诅他，并称之为合宜。
   A = 眼前的人有人类身份
   B = 他是照神形象造的
   C = 一口称颂主又咒诅此人是合宜的
   例   A  指定一个人作为讨论对象。
   经 GEN 1:26-27  (A → B)  形象赋予人类，包括男女。
   释 JAS 3:9  (B → ¬C)  把责问理解成对这种双重言语的否定。
   对伦理方向的判断来自雅各的责问，形象命题本身不含义务算子。
-/
def C03 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem C03_audit : Audited C03 :=
  certify C03 [true, true, false] [
    [false, false, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- C04 · 创造完成与安息
   在叙事的第七日，百姓安息的仿效依据已经成立。
   A = 创造之工已完成
   B = 神在第七日歇了创造之工
   C = 以色列有仿效神安息的依据
   经 GEN 2:1  A  天地万物已经造成。
   释 GEN 2:2-3  (A → B)  此处按叙事中的完成与歇工相接来读。
   经 EXO 20:8-11  (B → C)  诫命以神的工作与安息为理由。
   仅讨论出埃及记给以色列的理据，没有把具体日历制度移给所有群体。
-/
def C04 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.atom 2)⟩
theorem C04_audit : Audited C04 :=
  certify C04 [true, true, true] [
    [false, false, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- C05 · 有治理权就能任意毁坏吗
   “能够治理”是否蕴含“可以任意毁坏”？
   A = 人受造
   B = 人获授治理责任
   C = 获准任意毁坏受托之物
   经 GEN 1:27  A  叙事断言人受造。
   经 GEN 1:28  (A → B)  在这段授命叙事中，受命的人获得治理责任。
   授权范围和善待受托物的原则仍待补充。两种赋值只针对列出的前提。
-/
def C05 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1))
], (.atom 2)⟩
theorem C05_open : Open C05 :=
  certify_open C05 [true, true, true] [true, true, false] (by decide)

/- C06 · 彩虹之约涵盖谁
   在约的范围内，有血肉的活物也属于洪水之约所顾念的对象。
   A = 是与挪亚一家同出方舟的活物
   B = 在这次立约的对象之内
   C = 在不再用洪水灭绝一切有血肉者的应许范围内
   经 GEN 9:9-10  (A → B)  约的对象延及活物。
   经 GEN 9:11  (B → C)  立约之言给出这项应许。
   只限该约所说的洪水和范围，不能推出今后绝无局部洪灾。
-/
def C06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem C06_audit : Audited C06 :=
  certify C06 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- C07 · 一位神和多种服事
   若这两类服事归于同一位独一的主，就不能从服事不同推出有两位主。
   A = 只有一位主
   B = 两种服事都以这位主为主
   C = 两种服事各以不同的主为主
   经 EPH 4:5-6  A  在保罗所论合一的范围内主是独一的。
   例   B  给定两种都属于这信仰群体的服事。
   释   ((A ∧ B) → ¬C)  “同一位独一的主”和“不同的主”在同一意义下不相容。
   只排除由职分差异直接推出多个主的论法，未给出三一位格的数目。
-/
def C07 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem C07_audit : Audited C07 :=
  certify C07 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- C08 · 共因就具有意志吗
   有共同源头并且该源头唯一，能否已经决定它有意志？
   A = 有共同源头
   B = 共同源头唯一
   C = 共同源头有意志
   释 GEN 1:1  A  只抽取起源层面的弱读法，暂且搁置经文中的人格描述。
   释   B  把数学部分的唯一性作为额外假设。
   启示录的意志语言作为对照保留在前提之外。形式系统中的反例见 Origin.rooted_without_a_mind。
-/
def C08 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem C08_open : Open C08 :=
  certify_open C08 [true, true, true] [true, true, false] (by decide)

end Logos.Readings
