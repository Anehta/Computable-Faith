import Basis.AtDate

namespace Basis.Pointed
open Letters
def first := "提阿非罗啊，我已经作了前书，论到耶稣开头一切所行所教训的，" -- ACT 1:1
def instruction := "直到他借着圣灵吩咐所拣选的使徒，以后被接上升的日子为止。" -- ACT 1:2
def told := "但圣灵降临在你们身上，你们就必得着能力，并要在耶路撒冷、犹太全地，和撒马利亚，直到地极，作我的见证。」" -- ACT 1:8
def eyes := "当他往上去，他们定睛望天的时候，忽然有两个人身穿白衣，站在旁边，说：" -- ACT 1:10
def brought := "耶稣领他们到伯大尼的对面，就举手给他们祝福。" -- LUK 24:50
def blessed := "正祝福的时候，他就离开他们，被带到天上去了。" -- LUK 24:51

def record := [first,instruction,Clues.living,told,Clues.up,eyes,
  Clues.departure,Clues.altar,Clues.throne,brought,blessed,Clues.seated]

def explicitName (s : String) := has s "被接升天的耶稣"
def ascension := has first "论到耶稣" ∧ has instruction "被接上升" ∧
  has Clues.living "活活地显给使徒看" ∧ has told "作我的见证" ∧
  has Clues.up "他就被取上升" ∧ has eyes "两个人身穿白衣" ∧ explicitName Clues.departure

def reading := has Clues.altar "这耶稣" ∧ has Clues.throne "被神的右手高举" ∧
  has brought "耶稣领他们" ∧ has blessed "被带到天上去了" ∧
  has Clues.seated "耶稣" ∧ has Clues.seated "坐在神宝座的右边"

set_option maxRecDepth 15000
set_option maxHeartbeats 6800000

theorem checked : ascension ∧ reading ∧ record.any direct = false ∧
    record.filter explicitName = [Clues.departure] := by
  unfold ascension reading
  decide

/-- A textual occurrence does not specify a real event in the free model.
In particular the direct title in the following verse (Acts 2:36) is held out. -/
def sentence : Prop := explicitName Clues.departure
def reliance (v : Setting) : Prop := sentence → Nine.up v

theorem charge (v : Setting) : reliance v ↔ Nine.up v :=
  ⟨fun accept => accept checked.1.2.2.2.2.2.2,fun h _ => h⟩

theorem open_history :
    sentence ∧ (∃ v, Nine.up v) ∧ (∃ v, ¬Nine.up v) :=
  ⟨checked.1.2.2.2.2.2.2,⟨Variant.good,rfl,rfl⟩,⟨Focus.unlifted,fun h => h⟩⟩

theorem direct_cost (xs : List Key) :
    (∀ v, reliance v → Short.allows v xs → Nine.result v) ↔ Nine.life ⊆ xs := by
  simp only [charge]
  exact Nine.direct _

end Basis.Pointed
