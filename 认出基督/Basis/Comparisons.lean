import Basis.Triptych

/-! Held comparisons. None is a dependency of a finding about the three
tasks or a rule for historical truth. Anointing and the term "Christ"
are also distinguished during the local scan. -/
namespace Basis.Comparisons
open Letters

def kings := "又膏宁示的孙子耶户作以色列王，并膏亚伯·米何拉人沙法的儿子以利沙作先知接续你。" -- 1KI 19:16
def oil := "又把膏油倒在亚伦的头上膏他，使他成圣。" -- LEV 8:12
def david := "撒母耳就用角里的膏油，在他诸兄中膏了他。从这日起，耶和华的灵就大大感动大卫。撒母耳起身回拉玛去了。" -- 1SA 16:13
def isaiah := "主耶和华的灵在我身上； 因为耶和华用膏膏我， 叫我传好信息给谦卑的人， 差遣我医好伤心的人， 报告被掳的得释放， 被囚的出[监牢]；" -- ISA 61:1
def reading := "主的灵在我身上， 因为他用膏膏我， 叫我传福音给贫穷的人； 差遣我报告： 被掳的得释放， 瞎眼的得看见， 叫那受压制的得自由，" -- LUK 4:18
def today := "耶稣对他们说：「今天这经应验在你们耳中了。」" -- LUK 4:21
def name := "又有鬼从好些人身上出来，喊着说：「你是　神的儿子。」耶稣斥责他们，不许他们说话，因为他们知道他是基督。" -- LUK 4:41
def crowd := "众人说：「这是加利利拿撒勒的先知耶稣。」" -- MAT 21:11
def two := "耶稣说：「什么事呢？」他们说：「就是拿撒勒人耶稣的事。他是个先知，在　神和众百姓面前，说话行事都有大能。" -- LUK 24:19
def gloss := "他先找着自己的哥哥西门，对他说：「我们遇见弥赛亚了。」（弥赛亚翻出来就是基督。）" -- JHN 1:41
def gloss2 := "妇人说：「我知道弥赛亚（就是那称为基督的）要来；他来了，必将一切的事都告诉我们。」" -- JHN 4:25
def speech := "神怎样以圣灵和能力膏拿撒勒人耶稣，这都是你们知道的。他周流四方，行善事，医好凡被魔鬼压制的人，因为　神与他同在。" -- ACT 10:38
def member := "你们从主所受的[恩]膏常存在你们心里，并不用人教训你们，自有主的[恩]膏在凡事上教训你们。这[恩]膏是真的，不是假的；你们要按这[恩]膏的教训住在主里面。" -- 1JN 2:27
set_option maxHeartbeats 8000000
set_option maxRecDepth 20000

theorem backgrounds : has kings "作以色列王" ∧ has kings "以利沙作先知" ∧
    has oil "膏油倒在亚伦的头上膏他" ∧ has david "膏了他" ∧
    has isaiah "耶和华用膏膏我" ∧ has member "膏常存在你们心里" := by decide
theorem read_back : has reading "他用膏膏我" ∧ has today "今天这经应验" ∧
    has name "他是基督" ∧ has crowd "先知耶稣" ∧ has two "耶稣的事他是个先知" ∧
    has speech "以圣灵和能力膏拿撒勒人耶稣" ∧
    has gloss "弥赛亚翻出来就是基督" ∧ has gloss2 "弥赛亚就是那称为基督的" ∧
    has Clues.priestName "永远的大祭司" := by decide

end Basis.Comparisons
