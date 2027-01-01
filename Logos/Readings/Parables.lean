import Logos.Logic

/- Generated from data/论证/08_Parables.txt by tools/arguments.py. -/
namespace Logos.Readings
open Logic

/- K01 · 天国临近的回应
   在马可所记的宣告中，听见这召唤者面对悔改与信福音两项要求。
   A = 是此宣告召唤的听者
   B = 被要求悔改
   C = 被要求信福音
   经 MRK 1:14-15  (A → B)  按主宣告中的第一个命令。
   经 MRK 1:15  (A → C)  按同一宣告中的第二个命令。
   命令提出回应的要求，不能推出每位听者事实上都已回应。
-/
def K01 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem K01_audit : Audited K01 :=
  certify K01 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- K02 · 谁成为受伤者的邻舍
   若按结尾所给的判断标准，比喻中成为伤者邻舍的是施怜悯的撒马利亚人。
   A = 撒马利亚人实际照料伤者
   B = 他向伤者施了怜悯
   C = 他成为伤者的邻舍
   经 LUK 10:33-35  A  叙事记载照料和承担费用。
   释   (A → B)  把具体照护识别为怜悯。
   释 LUK 10:36  (B → C)  解读耶稣问题中的邻舍判准。该判准本身需要解释。
   将回答保留作核对。结论没有把某个族群整体贴成善或恶。
-/
def K02 : Argument := ⟨[
  (.atom 0),
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.atom 2)⟩
theorem K02_audit : Audited K02 :=
  certify K02 [true, true, true] [
    [false, false, false],
    [true, false, false],
    [true, true, false]] (by decide)

/- K03 · 撒种与结果
   按好土的解释，听见并持守的人要在忍耐中结实。
   A = 比喻中落在好土的种子所表征的人
   B = 用诚实善良的心听道并持守
   C = 忍耐着结实
   经 LUK 8:15  (A → B)  好土对应的听受。
   释 LUK 8:15  (B → C)  将经文连列的持守和结实读成该比喻中的发展关系。
   按路加的解释把“好土”拆成听受、持守与结实，不对每个人的收成倍数作预测。
-/
def K03 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem K03_audit : Audited K03 :=
  certify K03 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- K04 · 迷羊与悔改者
   按耶稣对比喻的解释，一个罪人悔改也能成为天上喜乐的缘由。
   A = 一个罪人悔改
   B = 对应迷羊被寻回
   C = 成为天上喜乐的缘由
   释 LUK 15:4-7  (A → B)  按经文将悔改与寻回对应。
   经 LUK 15:5-7  (B → C)  寻获的喜乐是比喻的要点。
   没有从九十九和一的数字推导个人价值比例。
-/
def K04 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem K04_audit : Audited K04 :=
  certify K04 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- K05 · 小儿子与雇工的身份
   小儿子回来后，父亲的接纳超出了只把他当雇工的安排。
   A = 父亲在他回来时给袍子、戒指并摆宴
   B = 父亲仍称他为自己的儿子
   C = 父亲此后只把他当作与家庭无关的雇工
   经 LUK 15:20-23  A  叙事中父亲主动的接纳行动。
   经 LUK 15:24  B  父亲对归来者的称呼。
   释   ((A ∧ B) → ¬C)  结合公开接纳和称谓来判断家中关系。
   区分小儿子预想的说辞与父亲实际的回应。叙事没有给出另一套财产分配公式。
-/
def K05 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 1)) (.neg (.atom 2)))
], (.neg (.atom 2))⟩
theorem K05_audit : Audited K05 :=
  certify K05 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- K06 · 葡萄园里相同的工钱
   若先来和最后来的人实际工时不同却领到同样的一钱，那么该比喻中的给付并非严格按工时成正比。
   A = 先来和最后来的人工作时长不同
   B = 两者领到相同的正数工钱
   C = 同按一个正的时薪严格结算
   经 MAT 20:1-7, MAT 20:12  A  时长不同。
   经 MAT 20:9-10  B  领得相同。
   释   ((A ∧ C) → ¬B)  不同正工时乘同一正时薪，数值不相等。
   论证限于这一故事，不把比喻变成一般工薪制度。
-/
def K06 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 0) (.atom 2)) (.neg (.atom 1)))
], (.neg (.atom 2))⟩
theorem K06_audit : Audited K06 :=
  certify K06 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- K07 · 谁在两个人中被称义
   税吏在比喻中蒙称义，反驳了必须先靠向人夸耀自己的表现才能称义的说法。
   A = 该税吏没有向人夸耀自己
   B = 他在故事里被宣告为义
   C = 向人夸耀表现是称义的必要条件
   经 LUK 18:13  A  税吏求怜悯。
   经 LUK 18:14  B  采用比喻所给的结局。
   释   ((C ∧ B) → ¬A)  把必要条件应用于被称义者。
   不由此给所有法利赛人或税吏断定结局。
-/
def K07 : Argument := ⟨[
  (.atom 0),
  (.atom 1),
  (.arrow (.both (.atom 2) (.atom 1)) (.neg (.atom 0)))
], (.neg (.atom 2))⟩
theorem K07_audit : Audited K07 :=
  certify K07 [true, true, false] [
    [false, true, true],
    [true, false, true],
    [true, true, true]] (by decide)

/- K08 · 饶恕能设一个用完即止的次数吗
   仅把七十个七相乘，能否从所得的数目推出下一次便有拒绝饶恕的许可？
   A = 经文以显著超过七次的数回答彼得
   B = 超出该数字以后自然获得拒绝饶恕的许可
   经 MAT 18:21-22  A  只输入数词对比，不先置入停止条款。
   没有把修辞数字直接改写成上限。悔改、和解、信任与保护自己的条件仍需分别处理。
-/
def K08 : Argument := ⟨[
  (.atom 0)
], (.atom 1)⟩
theorem K08_open : Open K08 :=
  certify_open K08 [true, true] [true, false] (by decide)

/- K09 · 从领受饶恕到饶恕人
   接受比喻中的效法要求后，自己蒙怜悯给出了怜悯同伴的理由。
   A = 仆人获免债务
   B = 他已经蒙主人怜悯
   C = 他理当怜悯同伴
   经 MAT 18:26-27  (A → B)  主人以怜悯免债。
   经 MAT 18:32-33  (B → C)  主人说明受怜悯者应如何待人。
   施恩者的榜样被视为规范，这条联系取自主人对仆人的责问。
-/
def K09 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem K09_audit : Audited K09 :=
  certify K09 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- K10 · 大与服事
   若在主所教的秩序中愿为首，就应当以服事表明所求的首位。
   A = 盼在门徒中为首
   B = 应作众人的仆人
   C = 应承担服事他人的责任
   经 MRK 10:42-45  (A → B)  以人子来服事为榜样。
   释   (B → C)  按实践责任来解释仆人角色。
   以门徒中的地位为范围，不把被他人奴役说成美德。
-/
def K10 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 1) (.atom 2))
], (.arrow (.atom 0) (.atom 2))⟩
theorem K10_audit : Audited K10 :=
  certify K10 [true, true, true] [
    [true, false, false],
    [true, true, false]] (by decide)

/- K11 · 背起十字架与每日跟从
   在路加所记的邀请中，跟从要求舍己，并要天天背起自己的十字架。
   A = 愿意照这邀请跟从主
   B = 领受舍己的要求
   C = 领受每日背起自己十字架的要求
   经 LUK 9:23  (A → B)  舍己。
   经 LUK 9:23  (A → C)  每日跟从的代价。
   不把舍己解释为应主动寻求伤害，或丧失自己作为人的尊严。
-/
def K11 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem K11_audit : Audited K11 :=
  certify K11 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

/- K12 · 律法与先知的总纲
   按耶稣对总纲的回答，爱神与爱近人两方面缺一不可。
   A = 接受并要践行主所说的两条总纲
   B = 应尽心、尽性、尽意爱神
   C = 应爱近人如己
   经 MAT 22:37-38, DEU 6:5  (A → B)  总纲的首要诫命。
   经 MAT 22:39-40, LEV 19:18  (A → C)  第二条与第一条相联。
   由此尚不能自动恢复每条具体礼仪、历史规例和应用方式。
-/
def K12 : Argument := ⟨[
  (.arrow (.atom 0) (.atom 1)),
  (.arrow (.atom 0) (.atom 2))
], (.arrow (.atom 0) (.both (.atom 1) (.atom 2)))⟩
theorem K12_audit : Audited K12 :=
  certify K12 [true, true, true] [
    [true, false, true],
    [true, true, false]] (by decide)

end Logos.Readings
