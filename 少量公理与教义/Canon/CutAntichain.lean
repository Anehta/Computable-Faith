import Canon.CutDecision

/-! A complete list of minimal losses. Every nonempty group here can be
the only missed group. When it is missed, restoring any one of its members
allows the full selection of the remaining available assumptions to work. -/
namespace Canon.Cuts
open Persons (Candidate Mark all85 pack)
open Sovereignty (Clause)
open Menu (Choice)
open Free (Item)

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

local instance : BEq Candidate := instBEqOfDecidableEq

def count (n : Nat) := (rows.filter (fun r => r.length == n)).length
theorem sizes : count 1 = 22 ∧ count 2 = 15 ∧ count 3 = 19 ∧ count 4 = 160 ∧
    ∀ r ∈ rows, r.Nodup ∧ 1 ≤ r.length ∧ r.length ≤ 4 := by decide

set_option maxHeartbeats 40000000 in
theorem incomparable :
    rows.Pairwise (fun r s => ¬ r ⊆ s ∧ ¬ s ⊆ r) := by decide

end Canon.Cuts
