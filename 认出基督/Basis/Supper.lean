import Basis.Letters

/-! Literal data for a reading of the reported purpose of the death.
Mark and Luke are comparisons and do not fill out a missing clause.
No confession from a letter is used as a warrant. -/
namespace Basis.Supper
open Letters

def nailed := "他们既将他钉在十字架上，就拈阄分他的衣服，" -- MAT 27:35
def ask := "这人去见彼拉多，求耶稣的身体；彼拉多就吩咐给他。" -- MAT 27:58
def joseph := "到了晚上，有一个财主，名叫约瑟，是亚利马太来的，他也是耶稣的门徒。" -- MAT 27:57
def speak := "耶稣说完了这一切的话，就对门徒说：" -- MAT 26:1
def son := "人子必要去世，正如[经上]指着他所写的；但卖人子的人有祸了！那人不生在世上倒好。」" -- MAT 26:24
def feast := "到了晚上，耶稣和十二个门徒坐席。" -- MAT 26:20
def loaf := "他们吃的时候，耶稣拿起饼来，祝福，就擘开，递给门徒，说：「你们拿着吃，这是我的身体」；" -- MAT 26:26
def cup := "又拿起杯来，祝谢了，递给他们，说：「你们都喝这个；" -- MAT 26:27
def blood := "因为这是我立约的血，为多人流出来，使罪得赦。" -- MAT 26:28
def burial := "她将这香膏浇在我身上是为我安葬做的。" -- MAT 26:12
def plot := "「你们知道，过两天是逾越节，人子将要被交给人，钉在十字架上。」" -- MAT 26:2
def gives := "正如人子来，不是要受人的服事，乃是要服事人，并且要舍命，作多人的赎价。」" -- MAT 20:28
def poured := "耶稣说：「这是我立约的血，为多人流出来的。" -- MRK 14:24
def body := "又拿起饼来，祝谢了，就擘开，递给他们，说：「这是我的身体，为你们舍的，你们也应当如此行，为的是记念我。」" -- LUK 22:19
def cup2 := "饭后也照样拿起杯来，说：「这杯是用我血所立的新约，是为你们流出来的。" -- LUK 22:20
def trial := "于是彼拉多释放巴拉巴给他们，把耶稣鞭打了，交给人钉十字架。" -- MAT 27:26
def sign := "在他头以上安一个牌子，写着他的罪状，说：「这是犹太人的王耶稣。」" -- MAT 27:37
def breath := "耶稣又大声喊叫，气就断了。" -- MAT 27:50
def wrapped := "约瑟取了身体，用干净细麻布裹好，" -- MAT 27:59
def dead := "安放在自己的新坟墓里，就是他凿在磐石里的。他又把大石头滚到墓门口，就去了。" -- MAT 27:60

def speech := [feast,loaf,cup,blood,burial,speak,plot,son,gives]
def passage := [trial,nailed,sign,breath,joseph,ask,wrapped,dead]

def sent := has trial "彼拉多" && has trial "把耶稣鞭打了交给人钉十字架"
def hung := has nailed "将他钉在十字架上"
def placard := has sign "在他头以上" && has sign "这是犹太人的王耶稣"
def endLife := has breath "耶稣又大声喊叫气就断了"
def requested := has joseph "名叫约瑟" && has ask "求耶稣的身体" &&
  has ask "彼拉多就吩咐给他" && has wrapped "约瑟取了身体"
def tomb := has wrapped "细麻布裹好" && has dead "安放在自己的新坟墓里"

def setting := has feast "耶稣和十二个门徒坐席" && has loaf "耶稣拿起饼" &&
  has loaf "这是我的身体" && has cup "又拿起杯来"
def purpose := setting && has blood "我立约的血" && has blood "为多人流出来使罪得赦"
def background := has burial "为我安葬" && has speak "耶稣说完" &&
  has plot "钉在十字架上" && has son "人子必要去世" && has gives "舍命作多人的赎价"

set_option maxRecDepth 16000
set_option maxHeartbeats 9400000

theorem names : sent ∧ hung ∧ placard ∧ endLife ∧ requested ∧ tomb := by decide
theorem language : purpose ∧ background ∧ (speech ++ passage).any direct = false := by decide
theorem compare : has poured "为多人流出来" ∧ has poured "使罪得赦" = false ∧
    has body "为你们舍的" ∧ has cup2 "为你们流出来的" ∧ has cup2 "使罪得赦" = false := by decide

end Basis.Supper
