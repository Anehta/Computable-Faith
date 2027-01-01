import Logos.Logic

/- Generated from data/论证/03_History.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- H01 · 拯救是否自动带来持久忠诚
   在士师记的循环里，曾获拯救与后来背离可以同见，因此获救经历不逻辑保证持久忠诚。
   A = 群体曾在士师手下获救
   B = 群体后来又转离
   C = 该次获救必然保证该群体此后一直忠诚
   经 JDG 2:16-18  A  兴起士师拯救。
   经 JDG 2:19  B  士师去世后重新败坏。
   释   ((A ∧ B) → ¬C)  曾获救而后来背离的实例足以否定该保证。
   用叙事的群体层面作反例，没有据此评断个别信徒的最终结局。
-/
def H01 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem H01_audit : Audited H01 :=
  certify H01 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- H02 · 路得的选择与外族身份
   “外族出身必定排除在大卫家谱之外”不成立。
   A = 路得是摩押女子
   B = 路得在大卫祖系内
   C = 凡外族出身者都排除在大卫祖系外
   经 RUT 1:4, RUT 1:22  A  叙述指明出身。
   经 RUT 4:13, RUT 4:17  B  路得生俄备得，俄备得是耶西之父，耶西是大卫之父。
   释   (C → (A → ¬B))  将普遍排除应用到路得本人。
   使用路得这一反例，未主张所有家谱的记录原则完全相同。
-/
def H02 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem H02_audit : Audited H02 :=
  certify H02 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- H03 · 神看内心与外貌推断
   在撒母耳见以利押的事件中，外貌出众不足以确认他就是受膏者。
   A = 以利押的外貌引人注目
   B = 外貌引人注目足以确保当选
   C = 以利押为此次所拣选者
   经 1SA 16:6-7  A  先知看重外貌和身量。
   经 1SA 16:7  ¬C  经文明确记下他被弃绝。
   释   ((A ∧ B) → C)  若真是充分条件，便应适用于该人。
   约翰福音论公义判断，只作比较。这里反驳的是充分条件。
-/
def H03 : Argument := ⟨[
  (.atom 0),
  (.neg (.atom 2)),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.neg (.atom 1))⟩
theorem H03_audit : Audited H03 :=
  certify H03 [true, false, false] [
    [false, true, false],
    [true, true, true],
    [true, true, false]] (by decide)

/- H04 · 大卫之约与耶稣的王权
   合读两段应许，可把耶稣所受之位理解为大卫家王权的延续。
   A = 神应许大卫的家与国位得坚立
   B = 报信者将大卫的位指给耶稣
   C = 耶稣的王权在这读法中接续大卫之约
   经 2SA 7:12-16, 1CH 17:11-14  A  平行叙事见证王朝应许。
   经 LUK 1:31-33  B  天使的话把王位与所生之子联系起来。
   释   ((A ∧ B) → C)  把两段所说的大卫家王位视为同一个应许脉络。
   使用基督教正典内部的应验读法，历史语境中所罗门的角色并未被删去。
-/
def H04 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem H04_audit : Audited H04 :=
  certify H04 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- H05 · 圣殿能容尽神吗
   若连天和天上的天都不能容尽神，比其更小的殿也不能。
   A = 诸天能容尽神
   B = 凡此殿能容尽的也能为诸天所容
   C = 此殿能容尽神
   经 1KI 8:27, 2CH 6:18  ¬A  提取祷告中的较大项。
   释   B  在承载能力的同一比较维度内，较大项涵盖较小项。
   释   (B → (C → A))  把包含原则应用到关于神的这一问。
   重建所罗门的从大到小论证。未否定神在殿中临在。
-/
def H05 : Argument := ⟨[
  (.neg (.atom 0)),
  (.atom 1),
  (.arrow (.atom 1) (.arrow (.atom 2) (.atom 0)))
], (.neg (.atom 2))⟩
theorem H05_audit : Audited H05 :=
  certify H05 [false, true, false] [
    [true, true, true],
    [false, false, true],
    [false, true, true]] (by decide)

/- H06 · 乃缦的例子与外族蒙恩
   若所记的乃缦确为亚兰人且蒙了洁净，外族人绝不蒙此恩的全称断言便失败。
   A = 乃缦为亚兰人
   B = 乃缦得洁净
   C = 这项恩典绝不会临到外族人
   经 2KI 5:1  A  交代乃缦身份。
   经 2KI 5:14  B  叙事记录洁净。
   释   (C → (A → ¬B))  应用排外的全称假说。
   一个反例并不等于每一个人都会在今生痊愈。
-/
def H06 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem H06_audit : Audited H06 :=
  certify H06 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- H07 · 学习、遵行与教导
   若照以斯拉自定的志向，只有研究和讲授、没有遵行，便不算完成志向。
   A = 已完成以斯拉所定全套志向
   B = 已经遵行
   C = 仅研究与讲授、没有遵行也已完成全套志向
   经 EZR 7:10  (A → B)  这套志向包括遵行。
   释   (C → (A ∧ ¬B))  将声称的例外按同一目标解释。
   结论关乎自定目标的构成，不能据此断定一个教师从未遵行。
-/
def H07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 2) (.both (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem H07_audit : Audited H07 :=
  certify H07 [true, true, false] [
    [true, false, true],
    [false, false, true]] (by decide)

/- H08 · 穷困中的同胞与债务
   在尼希米记记载的这次纠纷中，领袖所要求的归还也应落实到行动。
   A = 贵胄承诺归还
   B = 承诺内容合乎本次纠正的要求
   C = 应按已作的正当承诺去行
   经 NEH 5:10-12  A  记录归还的承诺。
   释 NEH 5:7-11  B  以尼希米对该纠纷的判断为准。
   规 NUM 30:2  ((A ∧ B) → C)  把信守所许之言的要求应用于这项承诺。
   具体处理办法来自该次叙事。没有将别的时代的一切交易归入同一制度。
-/
def H08 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.atom 2))
], (.atom 2)⟩
theorem H08_audit : Audited H08 :=
  certify H08 [true, true, true] [
    [false, true, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- H09 · 以斯帖所得的地位
   能否仅从王后身份和危机，确定她得位的唯一隐秘目的？
   A = 以斯帖已经成为王后
   B = 族人面临危机
   C = 已能确定她得位的唯一隐秘目的
   经 EST 2:17  A  王后身份。
   经 EST 4:13-14  B  危机和劝告同时出现。
   末底改以反问提出可能性。决定冒险代求和穷尽天意属于不同命题。
-/
def H09 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem H09_open : Open H09 :=
  certify_open H09 [true, true, true] [true, true, false] (by decide)

end Logos.Readings
