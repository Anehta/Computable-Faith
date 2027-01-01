import Basis.Letters
import Basis.RoyalUsage

/-! Edition controls. The phrases are data, while classifying them
as evidence and linking their subjects are explicit readings.
The Greek items are short manual transcriptions from 1 Sam 26:16,
2 Sam 19:21 and Isa 45:1 (GreekDoc) and Luke 2:26 (Greek text,
Westcott-Hort). No inference from capitalization to identity. -/
namespace Basis.RoyalText
open Letters
set_option maxHeartbeats 16800000
set_option maxRecDepth 10000

def saulOil := "撒母耳拿瓶膏油倒在扫罗的头上，与他亲嘴，说：「这不是耶和华膏你作他产业的君吗？" -- 1SA 10:1
def saulSpirit := "扫罗到了那山，有一班先知遇见他，　神的灵大大感动他，他就在先知中受感说话。" -- 1SA 10:10
def saulChosen := "撒母耳对众民说：「你们看耶和华所拣选的人，众民中有可比他的吗？」众民就大声欢呼说：「愿王万岁！」" -- 1SA 10:24
def saulRefused := "撒母耳对扫罗说：「我不同你回去；因为你厌弃耶和华的命令，耶和华也厌弃你作以色列的王。」" -- 1SA 15:26
def eliabGuess := "他们来的时候，撒母耳看见以 利押，就心里说，耶和华的受膏者必定在他面前。" -- 1SA 16:6
def eliabNo := "耶和华却对撒母耳说：「不要看他的外貌和他身材高大，我不拣选他。因为，[耶和华]不像人看人：人是看外貌；耶和华是看内心。」" -- 1SA 16:7
def davidOil := "撒母耳就用角里的膏油，在他诸兄中膏了他。从这日起，耶和华的灵就大大感动大卫。撒母耳起身回拉玛去了。" -- 1SA 16:13
def saulLate := "耶和华的灵离开扫罗，有恶魔从耶和华那里来扰乱他。" -- 1SA 16:14
def spearman := "于是大卫和亚比筛夜间到了百姓那里，见扫罗睡在辎重营里；他的枪在头旁，插在地上。押尼珥和百姓睡在他周围。" -- 1SA 26:7
def saulLord := "你这样是不好的！我指着永生的耶和华起誓，你们都是该死的；因为没有保护你们的主，就是耶和华的受膏者。现在你看看王头旁的枪和水瓶在哪里。」" -- 1SA 26:16
def hears := "扫罗听出是大卫的声音，就说：「我儿大卫，这是你的声音吗？」大卫说：「主—我的王啊，是我的声音」；" -- 1SA 26:17
def protectedKing := "今日耶和华将王交在我手里，我却不肯伸手害耶和华的受膏者。耶和华必照各人的公义诚实报应他。" -- 1SA 26:23
def davidCalled := "大卫就知道耶和华坚立他作以色列王，又为自己的民以色列使他的国兴旺。" -- 2SA 5:12
def davidCurse := "大卫王到了巴户琳，见有一个人出来，是扫罗族基拉的儿子，名叫示每。他一面走一面咒骂，" -- 2SA 16:5
def davidLord := "洗鲁雅的儿子亚比筛说：「示每既咒骂耶和华的受膏者，不应当治死他吗？」" -- 2SA 19:21
def davidCrown := "以下是大卫末了的话。耶西的儿子大卫得居高位，是雅各　神所膏的，作以色列的美歌者，说：" -- 2SA 23:1
def davidSpirit := "耶和华的灵借着我说： 他的话在我口中。" -- 2SA 23:2
def cyrusRecord := "我—耶和华所膏的塞鲁士； 我搀扶他的右手， 使列国降伏在他面前。 我也要放松列王的腰带， 使城门在他面前敞开， 不得关闭。 我对他如此说：" -- ISA 45:1
def persian := "「波斯王塞鲁士如此说：『耶和华天上的　神已将天下万国赐给我，又嘱咐我在犹大的耶路撒冷为他建造殿宇。" -- EZR 1:2
def solomonOil := "祭司撒督就从帐幕中取了盛膏油的角来，用膏膏所罗门。人就吹角，众民都说：「愿所罗门王万岁！」" -- 1KI 1:39
def solomonSeat := "所罗门坐他父亲大卫的位，他的国甚是坚固。" -- 1KI 2:12
def choice := "耶和华赐我许多儿子，在我儿子中拣选所罗门坐耶和华的国位，治理以色列人。" -- 1CH 28:5
def rites := "他们奉耶和华的命再膏大卫的儿子所罗门作王，又膏撒督作祭司。" -- 1CH 29:22
def prayer := "耶和华　神啊，求你不要厌弃你的受膏者， 要记念向你仆人大卫所施的慈爱。」" -- 2CH 6:42
def isaiahChild := "因有一婴孩为我们而生； 有一子赐给我们。 政权必担在他的肩头上； 他名称为「奇妙策士、全能的　神、永在的父、和平的君」。" -- ISA 9:6
def isaiahSeat := "他的政权与平安必加增无穷。 他必在大卫的宝座上治理他的国， 以公平公义使国坚定稳固， 从今直到永远。 万军之耶和华的热心必成就这事。" -- ISA 9:7
def isaiahBranch := "从耶西的本必发一条； 从他根生的枝子必结果实。" -- ISA 11:1
def isaiahSpirit := "耶和华的灵必住在他身上， 就是使他有智慧和聪明的灵， 谋略和能力的灵， 知识和敬畏耶和华的灵。" -- ISA 11:2
def childName := "你要怀孕生子，可以给他起名叫耶稣。" -- LUK 1:31
def grant := "他要为大，称为至高者的儿子；主　神要把他祖大卫的位给他。" -- LUK 1:32
def king := "他要作雅各家的王，直到永远；他的国也没有穷尽。」" -- LUK 1:33
def baptized := "众百姓都受了洗，耶稣也受了洗。正祷告的时候，天就开了，" -- LUK 3:21
def voice := "圣灵降临在他身上，形状仿佛鸽子；又有声音从天上来，说：「你是我的爱子，我喜悦你。」" -- LUK 3:22

def saulGreek := ["τὸν","χριστὸν","κυρίου"]
def davidGreek := ["τὸν","χριστὸν","κυρίου"]
def cyrusGreek := ["τῷ","χριστῷ","μου","Κύρῳ"]
def lukeGreek := ["τὸν","Χριστὸν","Κυρίου"]
def lower : String → String
  | "Χριστὸν" => "χριστὸν"
  | "Κυρίου" => "κυρίου"
  | s => s

theorem forms : saulGreek = davidGreek ∧ lukeGreek ≠ saulGreek ∧
    lukeGreek.map lower = saulGreek ∧ cyrusGreek.map lower ≠ saulGreek := by decide

theorem saul :
    has saulOil "膏油倒在扫罗的头上" = true ∧ has saulSpirit "神的灵大大感动他" = true ∧
    has saulChosen "耶和华所拣选的人" = true ∧ has spearman "见扫罗睡在" = true ∧
    has spearman "枪在头旁" = true ∧ has saulLord "耶和华的受膏者" = true ∧
    has saulLord "王头旁的枪" = true ∧ has hears "扫罗听出是大卫的声音" = true ∧
    has protectedKing "不肯伸手害耶和华的受膏者" = true := by decide

theorem david :
    has davidOil "角里的膏油" = true ∧ has davidOil "耶和华的灵就大大感动大卫" = true ∧
    has davidCalled "耶和华坚立他作以色列王" = true ∧ has davidCurse "大卫王" = true ∧
    has davidCurse "名叫示每" = true ∧ has davidLord "示每既咒骂耶和华的受膏者" = true ∧
    has davidCrown "大卫得居高位" = true ∧ has davidCrown "神所膏的" = true ∧
    has davidSpirit "耶和华的灵借着我说" = true := by decide

theorem distinctUses :
    has cyrusRecord "耶和华所膏的塞鲁士" = true ∧ has persian "波斯王塞鲁士" = true ∧
    has persian "天下万国赐给我" = true ∧ has solomonOil "用膏膏所罗门" = true ∧
    has solomonSeat "所罗门坐他父亲大卫的位" = true ∧ has choice "拣选所罗门" = true ∧
    has rites "再膏大卫的儿子所罗门作王" = true ∧ has prayer "你的受膏者" = true ∧
    has prayer "所罗门" = false := by decide

theorem cautions : has eliabGuess "就心里说" = true ∧ has eliabGuess "受膏者" = true ∧
    has eliabNo "我不拣选他" = true ∧ has saulRefused "耶和华也厌弃你作以色列的王" = true ∧
    has saulLate "耶和华的灵离开扫罗" = true ∧ has protectedKing "耶和华的受膏者" = true := by decide

theorem candidate : has childName "给他起名叫耶稣" = true ∧ has grant "神要把他祖大卫的位给他" = true ∧
    has king "作雅各家的王直到永远" = true ∧ has baptized "耶稣也受了洗" = true ∧
    has voice "圣灵降临在他身上" = true ∧ has voice "你是我的爱子" = true ∧
    [childName,grant,king,baptized,voice].any direct = false := by decide

theorem contrast : has isaiahChild "有一婴孩" = true ∧ has isaiahSeat "大卫的宝座" = true ∧
    [isaiahChild,isaiahSeat].any (fun s => has s "灵") = false ∧
    has isaiahBranch "从耶西的本" = true ∧ has isaiahSpirit "耶和华的灵必住在他身上" = true := by decide

open Anointed

def certified : King → Sign → Bool
  | .cyrus, .grant => has persian "天下万国赐给我"
  | .saul, .grant => has saulChosen "耶和华所拣选的人"
  | .saul, .spirit => has saulSpirit "神的灵大大感动他"
  | .saul, .oil => has saulOil "膏油倒在扫罗的头上"
  | .david, .grant => has davidCalled "耶和华坚立他作以色列王"
  | .david, .spirit => has davidOil "耶和华的灵就大大感动大卫"
  | .david, .oil => has davidOil "角里的膏油"
  | .david, .throne => has davidCrown "大卫得居高位" && has davidCalled "作以色列王"
  | _,_ => false

theorem tags (k i) : certified k i = true ↔ evidence k i := by
  cases k <;> cases i <;> first
    | exact iff_of_true (by decide) (by simp [evidence])
    | exact iff_of_false (by decide) (by simp [evidence])

end Basis.RoyalText
