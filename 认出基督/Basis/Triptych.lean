import Basis.Clues

/-!
The ecclesial comparison motivates three questions, not the individual
answers. The working paragraph about preaching contains no form of "anoint"
in this edition. No individual verdict of a catechism is read here.
-/
namespace Basis.Triptych
open Letters Clues

def calling := "但耶稣对他们说：「我也必须在别城传　神国的福音，因我奉差原是为此。」" -- LUK 4:43
def visits := "过了不多日，耶稣周游各城各乡传道，宣讲　神国的福音。和他同去的有十二个门徒，" -- LUK 8:1
def teach := "他在各会堂里教训人，众人都称赞他。" -- LUK 4:15
def galilee := "耶稣满有圣灵的能力，回到加利利；他的名声就传遍了四方。" -- LUK 4:14
def initial := "同蒙天召的圣洁弟兄啊，你们应当思想我们所认为使者、为大祭司的耶稣。" -- HEB 3:1
def intercede := "凡靠着他进到　神面前的人，他都能拯救到底；因为他是长远活着，替他们祈求。" -- HEB 7:25
def speak := "我必在他们弟兄中间给他们兴起一位先知，像你。我要将当说的话传给他；他要将我一切所吩咐的都传给他们。" -- DEU 18:18
def commission := "因为我没有凭着自己讲，惟有差我来的父已经给我命令，叫我说什么，讲什么。" -- JHN 12:49
def sayings := "我也知道他的命令就是永生。故此，我所讲的话正是照着父对我所说的。」" -- JHN 12:50
def given := "因为你所赐给我的道，我已经赐给他们，他们也领受了，又确实知道，我是从你出来的，并且信你差了我来。" -- JHN 17:8

def ministry := [galilee,teach,calling,visits,initial,named,late,continuing,intercede,
  speak,commission,sayings,given]
def announced := has galilee "耶稣满有圣灵的能力" && has teach "在各会堂里教训人" &&
  has calling "耶稣" && has calling "传神国的福音因我奉差原是为此" &&
  has visits "耶稣周游各城各乡传道宣讲神国的福音"
def priesthood := has initial "为大祭司的耶稣" && has named "已经升入高天尊荣的大祭司" &&
  has named "神的儿子耶稣" && has late "有死阻隔不能长久" &&
  has continuing "他祭司的职任就长久不更换" && has intercede "他是长远活着替他们祈求"
def pattern := has speak "将我一切所吩咐的都传给他们" &&
  has commission "差我来的父已经给我命令叫我说什么" &&
  has sayings "我所讲的话正是照着父对我所说的" &&
  has given "你所赐给我的道我已经赐给他们"

set_option maxHeartbeats 8000000
set_option maxRecDepth 20000

theorem recorded : announced ∧ priesthood ∧ pattern := by decide
theorem no_tag : ministry.any direct = false ∧
    ministry.any (fun s => has s "膏") = false := by decide

end Basis.Triptych
