import Logos.Logic

/- Generated from data/论证/06_Word.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- T01 · 一同受洗之名与位格数
   只据一项列举父、子、圣灵的洗礼命令，能否推出位格恰好有三且同一本体？
   A = 经文列举父子圣灵
   B = 经文把三者置于同一洗礼命令中
   C = 三者是穷尽全部神圣位格的三个不同位格且同一本体
   经 MAT 28:19  A  提取称谓。
   经 MAT 28:19  B  提取同一礼仪中的并列关系。
   列举了三个称谓，但“称谓对应彼此有别的位格”“列举穷尽”“本体同一”仍须论证。
-/
def T01 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem T01_open : Open T01 :=
  certify_open T01 [true, true, true] [true, true, false] (by decide)

/- T02 · 道与神同在、道就是神
   按位格与神性分开的解释，道具有神性，且道与父有别。
   A = 经文说太初道与神同在
   B = 经文说道就是神
   C = 道具神性
   D = 道与父是同一位格
   经 JHN 1:1-2  (A ∧ B)  同时保留这两项表述。
   释   (A → ¬D)  把“同在”的另一方理解为父，并视为位格区别。
   释   (B → C)  把第二个“神”读作神性述谓。
   “与”指有别的位格，“是”按神性述谓理解。这正是需要明示的诠释选择。
-/
def T02 : Argument := ⟨[
  (.both (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.neg (.atom 3))),
  (.arrow (.atom 1) (.atom 2))
], (.both (.atom 2) (.neg (.atom 3)))⟩
theorem T02_audit : Audited T02 :=
  certify T02 [true, true, true, false] [
    [false, false, false, false],
    [true, true, true, true],
    [true, true, false, false]] (by decide)

/- T03 · 从道到有血有肉的耶稣
   若福音见证中的耶稣与成肉身的道是同一位，便可把道的先在和真正人性归给同一主语。
   A = 道在太初已存在
   B = 道成了肉身
   C = 耶稣有先在
   D = 耶稣具有真实人性
   E = 耶稣就是这里所说的道
   经 JHN 1:1  A  先在的见证。
   经 JHN 1:14  B  成肉身的见证。
   释 JHN 1:14-18, 1JN 4:2  E  根据序言和对耶稣成肉身的宣认作同一指称。
   释   ((A ∧ (B ∧ E)) → (C ∧ D))  将同一对象的述语转移，并把肉身理解作真实的人性。
   两个谓词归于同一人并未说明一切二性论问题，特别是意志与知识的关系。
-/
def T03 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.atom 4),
  (.arrow (.both (.atom 0) (.both (.atom 1) (.atom 4))) (.both (.atom 2) (.atom 3)))
], (.both (.atom 2) (.atom 3))⟩
theorem T03_audit : Audited T03 :=
  certify T03 [true, true, true, true, true] [
    [false, true, false, false, true],
    [true, false, false, false, true],
    [true, true, false, false, false],
    [true, true, false, false, true]] (by decide)

/- T04 · 马利亚所生者为何称神的儿子
   路加的报信叙事把这一称号和圣灵临到、至高者的能力荫庇相联。
   A = 圣灵临到马利亚
   B = 至高者的能力荫庇她
   C = 所生的圣者要称为神的儿子
   经 LUK 1:35  (A ∧ B)  采用报信内容为前提。
   经 LUK 1:35  ((A ∧ B) → C)  按经文的连接语重建其内部推理。
   该推理检验报信叙事内的理由，不能用它替代对怀孕事件的历史考察。
-/
def T04 : Argument := ⟨[
  (.both (.atom 0) (.atom 1)),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem T04_audit : Audited T04 :=
  certify T04 [true, true, true] [
    [false, false, false],
    [true, true, false]] (by decide)

/- T05 · 子受差与受造是同一个意思吗
   被差遣以及顺服能否单独推出子属于受造界？
   A = 父差遣子
   B = 子顺服
   C = 子是受造物
   经 JHN 3:17  A  差遣进入世界。
   经 PHP 2:8  B  取顺服至死的见证。
   差遣是关系或使命，受造涉及存在的起源。这里只检验前两项。
-/
def T05 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem T05_open : Open T05 :=
  certify_open T05 [true, true, true] [true, true, false] (by decide)

/- T06 · 保惠师和耶稣是否同一位格
   在“另一位”明确指位格有别的前提下，耶稣所应许的圣灵与耶稣有别。
   A = 耶稣应许另一位保惠师
   B = 这里的保惠师就是圣灵
   C = 圣灵与说话者耶稣为同一位格
   经 JHN 14:16-17  A  保留另一位和真理的灵的称谓。
   经 JHN 14:26  B  叙事明确使用圣灵一名。
   释   ((A ∧ B) → ¬C)  把“另一位”按位格有别解释。
   不由此裁决圣灵永恒发出的完整教义，也不把时间中的差遣等同于永恒关系。
-/
def T06 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem T06_audit : Audited T06 :=
  certify T06 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- T07 · 欺哄圣灵与欺哄神
   同一事件被描述为欺哄圣灵和欺哄神，能否仅由共同述语证明严格对象同一？
   A = 彼得称事件为欺哄圣灵
   B = 彼得也称其为欺哄神
   C = 两个称谓在所有意义下都指同一对象
   经 ACT 5:3  A  保留第一个描述。
   经 ACT 5:4  B  保留第二个描述。
   共同受冒犯可以有代理、归属等解释。开放结果没有否定圣灵的神性。
-/
def T07 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem T07_open : Open T07 :=
  certify_open T07 [true, true, true] [true, true, false] (by decide)

/- T08 · 同受试探却无罪
   既承认耶稣真受过试探且没有犯罪，就不能把受试探本身定义为已经犯罪。
   A = 耶稣受试探
   B = 耶稣犯了罪
   C = 凡受试探就已经犯罪
   经 HEB 4:15  (A ∧ ¬B)  保留两项同时成立的见证。
   释   (C → (A → B))  将被测试的全称说法用于耶稣。
   这里的区分不解决内在欲念、同意与犯罪之间的全部问题。
-/
def T08 : Argument := ⟨[
  (.both (.atom 0) (.neg (.atom 1))),
  (.arrow (.atom 2) (.arrow (.atom 0) (.atom 1)))
], (.neg (.atom 2))⟩
theorem T08_audit : Audited T08 :=
  certify T08 [true, false, false] [
    [false, false, true],
    [true, false, true]] (by decide)

/- T09 · 他能体恤软弱吗
   在希伯来书的论证内，耶稣亲历试探说明他能帮助受试探者。
   A = 耶稣亲自受试探而受苦
   B = 他与弟兄在所论处境中相同
   C = 他能帮助受试探的人
   经 MRK 1:12-13, HEB 2:18  A  采用他亲自经历试探的叙述。
   经 HEB 2:14-17  B  取同有血肉并与弟兄相同的理由。
   释 HEB 2:18  ((A ∧ B) → C)  按本段对大祭司身份的说明读其能力。
   使用经文提供的同情与帮助之间的理由，没有推断凡经历苦难的人必有完全同理心。
-/
def T09 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem T09_audit : Audited T09 :=
  certify T09 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- T10 · 灵所结的果子与彼此相待
   如果某人的行为展现所列完整果子，就会同时表现出忍耐和恩慈。
   A = 行为呈现经文列举的整组果子
   B = 包含经文所列人际品格
   C = 表现忍耐
   D = 表现恩慈
   释 GAL 5:22-23  (A → B)  按整组理解。
   经 GAL 5:22  (B → (C ∧ D))  从所列品格中读出两项。
   以完整列举为条件，未说每位信徒每一刻已达完全。
-/
def T10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.both (.atom 2) (.atom 3)))
], (.arrow (.atom 0) (.both (.atom 2) (.atom 3)))⟩
theorem T10_audit : Audited T10 :=
  certify T10 [true, true, true, true] [
    [true, false, false, false],
    [true, true, false, false]] (by decide)

/- T11 · 恩赐不同是否表示有多个源头
   在保罗说的这些恩赐之内，多样性不要求有多个分赐之灵。
   A = 这里确有不同的恩赐
   B = 这里是同一位灵按己意分赐
   C = 恩赐有别必定要求分赐者为不同的灵
   经 1CO 12:4-10  A  列举差异。
   经 1CO 12:11  B  确认同一分赐者。
   释   (C → (A → ¬B))  把被测试的必然关系实例化。
   只涉及恩赐及其分配的主语。
-/
def T11 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem T11_audit : Audited T11 :=
  certify T11 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

end Logos.Readings
