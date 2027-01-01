import Basis.Reading

/-! These passages are *known* during the project, but excluded from the
upstream argument. This is a comparison after masking, not a blind test.
A label in a comparison verse is never an input to Reading.in_acts. -/
namespace Basis.Check
open Letters

def prayer := "世上的君王一齐起来， 臣宰也聚集， 要敌挡主， 并主的受膏者。" -- ACT 4:26
def servant := "希律和本丢·彼拉多，外邦人和以色列民，果然在这城里聚集，要攻打你所膏的圣仆耶稣，" -- ACT 4:27
def priest := "如此，基督也不是自取荣耀作大祭司，乃是在乎向他说「你是我的儿子，我今日生你」的那一位；" -- HEB 5:5
def p45 := "神啊，你的宝座是永永远远的； 你的国权是正直的。" -- PSA 45:6
def oil := "你喜爱公义，恨恶罪恶； 所以　神—就是你的　神—用喜乐油膏你， 胜过膏你的同伴。" -- PSA 45:7
def sonSeat := "论到子却说： 　神啊，你的宝座是永永远远的； 你的国权是正直的。" -- HEB 1:8
def sonOil := "你喜爱公义，恨恶罪恶； 所以　神，就是你的　神，用喜乐油膏你， 胜过膏你的同伴；" -- HEB 1:9

set_option maxRecDepth 8192
set_option maxHeartbeats 3500000

theorem comparisonActs :
    has a2 "要敌挡" = true ∧ has prayer "要敌挡" = true ∧
    has prayer "主的受膏者" = true ∧ has servant "所膏的圣仆耶稣" = true := by
  decide

theorem comparisonHebrews :
    has priest fragment = true ∧ has priest "基督" = true ∧
    has priest "大祭司" = true := by decide

theorem another_royal_passage :
    has p45 thrones = true ∧ has sonSeat thrones = true ∧
    has sonSeat "论到子" = true ∧ has oil anointed = true ∧
    has sonOil anointed = true := by decide

theorem scope :
    direct prayer = true ∧ direct servant = true ∧ direct priest = true ∧
    [speech,opening,named].any direct = false := by
  exact ⟨by decide,by decide,by decide,no_title_in_application.1⟩

end Basis.Check
