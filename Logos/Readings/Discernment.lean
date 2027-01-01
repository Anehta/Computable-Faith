import Logos.Logic

/- Generated from data/论证/14_Discernment.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- D01 · 道路、真理、生命
   经文若以经由基督为到父那里去的必要条件，就排除不经由他的那条路径。
   A = 能到父那里去
   B = 经由耶稣基督
   C = 经由主在此自称的道路
   经 JHN 14:6  (A → C)  没有藉此道路就不能到父那里。
   释 JHN 14:5-6  (C → B)  把所问的道路与回答者本人相联。
   这里的否定是必要条件的逆否。它不说明每个时代的人以何种方式认识基督。
-/
def D01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 2)),
  (.arrow (.atom 2) (.atom 1))
], (.arrow (.neg (.atom 1)) (.neg (.atom 0)))⟩
theorem D01_audit : Audited D01 :=
  certify D01 [false, false, false] [
    [true, false, false],
    [true, false, true]] (by decide)

/- D02 · 常在基督里与结果子
   按葡萄树比喻，离开基督的枝子不能靠自己结出这里所说的果子。
   A = 枝子与基督分离
   B = 仍连在生命所由来的葡萄树上
   C = 凭自己结出这里的果子
   释 JHN 15:5  (A → ¬B)  采用耶稣对葡萄树和枝子的自我解释。
   经 JHN 15:4  (¬B → ¬C)  枝子若不在树上便不能自己结果。
   限定在该比喻所说的果子，不从中推出教会以外的人没有任何可赞之处。
-/
def D02 : Argument := ⟨[
  (.arrow (.atom 0) (.neg (.atom 1))),
  (.arrow (.neg (.atom 1)) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem D02_audit : Audited D02 :=
  certify D02 [true, false, false] [
    [true, true, true],
    [true, false, true]] (by decide)

/- D03 · 爱的起点与人的回应
   依约翰一书，接受神先爱的见证，就有彼此相爱的责任。
   A = 接受神差子显爱与挽回的见证
   B = 承认神是这样先爱了我们
   C = 承认我们也当彼此相爱
   经 1JN 4:9-10  (A → B)  爱的起点在神。
   经 1JN 4:11  (B → C)  作者从先爱转向应当彼此相爱。
   这个从恩赐走向责任的桥由经文明确给出。数学的换位对称本身没有发出命令。
-/
def D03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem D03_audit : Audited D03 :=
  certify D03 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- D04 · 神就是爱，可以倒过来读吗
   由“神就是爱”的述谓，是否已能断言凡被人叫作爱的冲动都具有神性？
   A = 经文以爱说明神是谁
   B = 凡称作爱的冲动都具有神性
   经 1JN 4:8  A  只取约翰的原述谓方向。
   同一个汉字词可能指不同性质。即使同一定义，也不能未经论证就倒转述谓方向。
-/
def D04 : Argument := ⟨[
  (.atom 0)
], (.atom 1)⟩
theorem D04_open : Open D04 :=
  certify_open D04 [true, true] [true, false] (by decide)

/- D05 · 认主与遵行
   主所举的反例排除了“只要口称主就一定进天国”的无条件保证。
   A = 存在口称主的人
   B = 其中有未被接纳的人
   C = 只要口称主就必被接纳
   经 MAT 7:21-23  (A ∧ B)  采用耶稣所举的反例群体。
   释   (C → (A → ¬B))  全称保证若成立就不能有这些反例。
   这里批评有口无实，不是否定一切真诚信仰的宣认。
-/
def D05 : Argument := ⟨[
  (.both (.atom 0) (.atom 1)),
  (.arrow (.atom 2) (.arrow (.atom 0) (.neg (.atom 1))))
], (.neg (.atom 2))⟩
theorem D05_audit : Audited D05 :=
  certify D05 [true, true, false] [
    [false, false, true],
    [true, true, true]] (by decide)

/- D06 · 果子与辨认
   若把明显坏果子作为反证，就不能同时坚持这棵树是比喻所说只结好果子的好树。
   A = 这棵树结出比喻所指的坏果子
   B = 在相同意义上可以结坏果子
   C = 此树是比喻所说不能结坏果子的好树
   释   (A → B)  发生的实例证明其可能。
   经 MAT 7:16-20  (C → ¬B)  按比喻中的排除关系。
   反证以相同的果子意义为限，不鼓励凭一个传闻给人定性。
-/
def D06 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 2) (.neg (.atom 1)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem D06_audit : Audited D06 :=
  certify D06 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- D07 · 婚约中的联合
   在被认作神所配合的婚约里，耶稣以联合为不可任意拆散的理由。
   A = 在这段问答中属于神所配合的一对
   B = 按该段理解已成为一体
   C = 人不应随意拆散此联合
   经 GEN 2:24, MAT 19:4-6  (A → B)  把受造叙事应用于婚姻。
   释 MAT 19:6  (B → C)  按耶稣给出的规范理解一体关系。
   只处理这项原则。没有判定任何具体婚姻、例外、保护措施或法律关系。
-/
def D07 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem D07_audit : Audited D07 :=
  certify D07 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- D08 · 安息日与怜悯
   在耶稣所举的安息日案例中，帮助受苦者属于行善，因此并非因那天是安息日就当被禁止。
   A = 所指安息日情境中的这一帮助
   B = 是耶稣所论的行善
   C = 属于该问答中安息日可以行的事
   释 MAT 12:10-13  (A → B)  把这个实例归于行善。
   经 MAT 12:12  (B → C)  耶稣明确论证安息日可以行善。
   只重建经文对安息日和行善关系的论证，不给出现代医疗指令。
-/
def D08 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem D08_audit : Audited D08 :=
  certify D08 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- D09 · 人的遗传可否废掉命令
   按所举赡养父母的例子，借传统使神的诫命失效，便不能以传统本身证明做法合宜。
   A = 以奉献名义拒绝该例中的赡养责任
   B = 这做法使当遵的诫命失效
   C = 单凭这项传统便可证明做法合宜
   经 MRK 7:9-13  (A → B)  按耶稣对该例的评价。
   规 MRK 7:6-8  (B → ¬C)  传统不可凭自身地位推翻所承认的神命。
   未将所有传统一概列为有害。冲突必须落实到具体内容。
-/
def D09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem D09_audit : Audited D09 :=
  certify D09 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- D10 · 人的计划、神的旨意与责任
   神预知并定旨与人须为所作的事负责，是否已唯一指定自由意志的形上学模型？
   A = 使徒讲论把这事置于神的定旨先见之中
   B = 使徒也向人提出行为责任
   C = 两句已排除其他一切自由模型
   经 ACT 2:23  A  保留关于神的描述。
   经 ACT 2:23  B  保留对人的归责。
   经文把两类陈述放在一起，没有在此给出因果决定、相容论或自由意志论的整套定义。
-/
def D10 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem D10_open : Open D10 :=
  certify_open D10 [true, true, true] [true, true, false] (by decide)

/- D11 · 祈求与所求的内容
   若把所说的“照他旨意”纳入这项祈求保证的条件，不合此条件的例子便不能单凭这条保证取得结论。
   A = 这次祈求同时满足有求与合乎旨意
   B = 所求合乎这里讲的旨意
   C = 此人可直接使用本句所给的充分条件
   释   (C → A)  适用这一条件式要求其前件得到满足。
   释 1JN 5:14-15  (A → B)  从该条件中取出合旨意这一项。
   这不等于神必不听见，也没有对具体祷告作答复预测。
-/
def D11 : Argument := ⟨[
  (.arrow (.atom 2) (.atom 0)),
  (.arrow (.atom 0) (.atom 1))
], (.arrow (.neg (.atom 1)) (.neg (.atom 2)))⟩
theorem D11_audit : Audited D11 :=
  certify D11 [false, false, false] [
    [false, false, true],
    [true, false, true]] (by decide)

/- D12 · 最后有权审判的是谁
   若有人承认自己要向神交账，就不能仅凭自己属于某一群体便主张最终免于交账。
   A = 是保罗这里所论的一员
   B = 要为自己向神交账
   C = 可凭群体身份免于交账
   经 ROM 14:10-12  (A → B)  应用各人交账的论述。
   释   (B → ¬C)  交账与免于同一交账不相容。
   个人承担责任和由人僭越终审的权柄须区别。
-/
def D12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.neg (.atom 2)))
], (.arrow (.atom 0) (.neg (.atom 2)))⟩
theorem D12_audit : Audited D12 :=
  certify D12 [true, true, false] [
    [true, false, true],
    [true, true, true]] (by decide)

/- D13 · 一本书能以自我宣称完成外部验证吗
   文本声称其来源并且声称具有造就功用，能否仅凭这两句话保证文本以外的一切历史主张都真？
   A = 文本记载圣经由神默示的主张
   B = 文本也说明教导与装备的功用
   C = 所选正典中每一个被提出的历史断言都真实
   经 2TI 3:16  A  所输入的是有此陈述。
   经 2TI 3:16-17  B  所输入的是有这些功用陈述。
   保留关于默示的信仰主张和历史评价之间的差别。这里只测试自述的逻辑力量。
-/
def D13 : Argument := ⟨[
  (.atom 0),
  (.atom 1)
], (.atom 2)⟩
theorem D13_open : Open D13 :=
  certify_open D13 [true, true, true] [true, true, false] (by decide)

/- D14 · 同一章引用了不同说话者
   若文本如实记载了蛇说的一句话，而那句话可以是假的，便须拒绝“凡被记录的话都被作者断言为真”这条规则。
   A = 叙事确实报告了蛇的说法
   B = 所引蛇的话在这一读法中为真
   C = 凡叙事记录的发言都必须被接受为真
   经 GEN 3:4  A  保留发言者。
   释 GEN 2:17, GEN 3:19  ¬B  在“死”的语义对齐下，以警告和宣判为准。
   释   (C → (A → B))  将不区分引述与断言的规则用于这一次说话。
   报告某人如此说，和认同所说内容需要两种不同的谓词。
-/
def D14 : Argument := ⟨[
  (.atom 0),
  (.neg (.atom 1)),
  (.arrow (.atom 2) (.arrow (.atom 0) (.atom 1)))
], (.neg (.atom 2))⟩
theorem D14_audit : Audited D14 :=
  certify D14 [true, false, false] [
    [false, false, true],
    [true, true, true],
    [true, false, true]] (by decide)

end Logos.Readings
