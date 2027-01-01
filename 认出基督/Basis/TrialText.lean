import Basis.Letters

namespace Basis.Court.Text
open Letters
set_option maxHeartbeats 13200000
set_option maxRecDepth 12500

/- Direct collation only. Different scenes are not extra votes. -/
def oath := "耶稣却不言语。大祭司对他说：「我指着永生　神叫你起誓告诉我们，你是　神的儿子基督不是？」" -- MAT 26:63
def intention := "祭司长和全公会寻找见证控告耶稣，要治死他，却寻不着。" -- MRK 14:55
def clash := "因为有好些人作假见证告他，只是他们的见证各不相合。" -- MRK 14:56
def inconsistent := "他们就是这么作见证，也是各不相合。" -- MRK 14:59
def question := "大祭司起来站在中间，问耶稣说：「你什么都不回答吗？这些人作见证告你的是什么呢？」" -- MRK 14:60
def quiet := "耶稣却不言语，一句也不回答。大祭司又问他说：「你是那当称颂者的儿子基督不是？」" -- MRK 14:61
def reply := "耶稣说：「我是。你们必看见人子坐在那权能者的右边，驾着天上的云降临。」" -- MRK 14:62
def torn := "大祭司就撕开衣服，说：「我们何必再用见证人呢？" -- MRK 14:63
def verdict := "你们已经听见他这僭妄的话了。你们的意见如何？」他们都定他该死的罪。" -- MRK 14:64
def again := "耶稣仍不回答，以致彼拉多觉得希奇。" -- MRK 15:5
def unbelief := "说：「你若是基督，就告诉我们。」耶稣说：「我若告诉你们，你们也不信；" -- LUK 22:67
def exchange := "我若问你们，你们也不回答。" -- LUK 22:68
def words := "他们都说：「这样，你是　神的儿子吗？」耶稣说：「你们所说的是。」" -- LUK 22:70

theorem risk :
    has intention "要治死他" ∧ has clash "假见证" ∧ has inconsistent "各不相合" ∧
    has question "这些人作见证告你" ∧ has quiet "一句也不回答" ∧
    has quiet "大祭司又问他说" ∧ has quiet "基督不是" ∧ has reply "我是" ∧
    has reply "人子坐在那权能者的右边" ∧ has torn "何必再用见证人" ∧
    has verdict "定他该死的罪" := by decide

theorem asymmetry :
    has oath "起誓" ∧ has quiet "起誓" = false ∧
    has unbelief "我若告诉你们你们也不信" ∧ has exchange "你们也不回答" ∧
    has words "你们所说的是" ∧ has again "仍不回答" := by decide

end Basis.Court.Text
