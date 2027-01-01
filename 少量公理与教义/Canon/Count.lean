import Canon.Independence
import Canon.Table

namespace Canon.Free.Count
open Logos Bits Combinations
open Canon.Table (code prescribe_all)

def keys : List Item := [
  .t02,.t03,.t07,.t10,.t11,.t12,.t14,.t15,.t16,.t17,.t18,.t19,.t20,.t21,.t22,.t23,.t24,.t25,.t26,.t27,.t28,.t29,.t30,.t31,
  .t01,.t04,.t05,.t06,.t08,.t09,.t13]

def pass : Word → Bool
  | [a,b,c,d,e,f,g] => (!d || !g || c) && (!b || !(a || e) || !(c || g) || f)
  | _ => false

def ends := (fill [[]] 7).filter pass

/-- Symbolic list. Only the endpoints of size 7 are reduced by the kernel. -/
def rows := fill ends 24

theorem suffix (a b c d e f g : Bool) :
    [a,b,c,d,e,f,g] ∈ ends ↔
    (d = true → g = true → c = true) ∧
    (b = true → (a = true ∨ e = true) → (c = true ∨ g = true) → f = true) := by
  rw [ends,List.mem_filter,arbitrary,and_iff_right (by rfl)]
  revert a b c d e f g
  decide

theorem spec (p : Sheet) : code keys p ∈ rows ↔ Coherent p := by
  rw [rows,cut]
  change (24 ≤ 31 ∧ [bit (p .t01),bit (p .t04),bit (p .t05),bit (p .t06),
    bit (p .t08),bit (p .t09),bit (p .t13)] ∈ ends) ↔ _
  rw [and_iff_right (by decide : 24 ≤ 31),suffix]
  simp only [yes]
  exact Iff.rfl

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2400000 in
theorem len : ends.length = 97 := by decide

theorem totals : rows.Nodup ∧ rows.length = 1627389952 := by
  constructor
  · apply no_repeat
    exact List.Pairwise.filter pass (no_repeat (by decide : ([[]] : List Word).Nodup) 7)
  · rw [rows,size,len]

theorem range (w : Word) : w ∈ rows ↔ ∃ a : Data, code keys a.goal = w := by
  constructor
  · intro h
    obtain ⟨lo,tail⟩ := (cut w 24 ends).mp h
    have short := (arbitrary _ _).mp (List.mem_filter.mp tail).1
    rw [List.length_drop] at short
    have n : keys.length = w.length := by change 31 = _; omega
    obtain ⟨s,e⟩ := prescribe_all (by decide : keys.Nodup) n
    obtain ⟨a,rfl⟩ := (exact_range s).mpr ((spec s).mp (e.symm ▸ h))
    exact ⟨a,e⟩
  · rintro ⟨a,rfl⟩
    exact (spec _).mpr (required a)

theorem faithful {s t : Sheet} : code keys s = code keys t ↔ s = t := by
  refine ⟨fun eq => ?_,fun h => congrArg _ h⟩
  funext i
  apply propext
  have b := List.map_inj_left.mp eq i (by cases i <;> decide)
  exact (yes (p:=s i)).symm.trans (by rw [b,yes])

end Canon.Free.Count
