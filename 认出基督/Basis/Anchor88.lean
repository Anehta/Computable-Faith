import Basis.JointWitness

/-! A fixed, completely answered 88-record. A former king is on the
register for one earlier day. The times here are just indices. No historical person is assigned to any counterexample. -/
namespace Basis.JointWitness
open Canon.Free Previous
open CloseRead (check)
set_option maxHeartbeats 9200000
set_option maxRecDepth 7200

open Variant
open Appointment (Fact X son past out peer)
open LastDay Seven
noncomputable section
open Classical

abbrev base : Setting := {good with a := {good.a with
  throne := fun t => if t = 2 then some F else good.a.throne t}}

theorem accepted (j : Key) : check base j := by
  have h : check good j := Joined88.haveAll (.assumption j)
  by_cases a : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases k : j = .succession
  · subst j
    intro p t m s l
    change 6 ≤ t at m
    have x : good.a.throne t = some p :=
      (if_neg (by omega : t ≠ 2)).symm.trans s
    exact (if_neg (by omega : t+1 ≠ 2)).trans (h _ _ m x l)
  cases j <;> rename_i b <;> cases b <;> first | exact h | contradiction

variable (u : Bonus → Prop) (q : Prop)
def baseInput : Fact → Prop
  | .david => u .david
  | .king => u .king
  | .later => u .later
  | .promise => u .assurance
  | .trueToWord => u .death
  | _ => True

theorem today : Appointment.complete (baseInput u) ↔ u .david :=
  ⟨fun h => h .david (by decide),fun d i m => by
    cases i <;> first | exact d | trivial | exact absurd m (by decide)⟩

abbrev scenario : World where
  b := {
    v := base
    R := Bool
    m := fun _ => true
    X := X
    person := some
    candidate := son
    other := fun _ => Appointment.other (baseInput u) q
    authority := fun _ _ => False
    reply := fun _ => False }
  david := decide (u .david)
  song := false

abbrev seat := Appointment.seat (scenario u q)
abbrev winner := Appointment.last (baseInput u) q

theorem forward (t) (x) :
    seat u q x t ↔ (if u .david then (base.a.throne t).map some else
      Appointment.other (baseInput u) q t) = some x := by
  simp only [seat,Appointment.seat,Fusion.roll,scenario,decide_eq_true_eq]

theorem cutoff : alone (seat u q) (winner u q) := by
  refine ⟨6,fun t g y => ?_⟩
  rw [forward]
  have n : t ≠ 2 := by omega
  by_cases d : u .david
  · have e : winner u q = son := if_pos (.inl ((today u).mpr d))
    rw [if_pos d,e]
    have z : base.a.throne t = some J := by simp [base,good,model,scene,bright,n,g]
    rw [z]
    change some son = some y ↔ y = son
    rw [Option.some.injEq,eq_comm]
  · rw [if_neg d,Appointment.other,if_neg n,Option.some.injEq,eq_comm]

theorem prior : ever (seat u q) past := by
  refine ⟨2,?_⟩
  rw [forward]
  split <;> rfl

theorem temporary : ¬again (seat u q) past := by
  intro h
  have e := (steady _ _ (cutoff _ _)).2 past ⟨prior u q,h⟩
  unfold winner Appointment.last at e
  split at e <;> simp [past,son,peer,J,F,S] at e

theorem excluded : ¬ever (seat u q) out := by
  rintro ⟨t,g⟩
  rw [forward] at g
  split at g
  · cases e : base.a.throne t <;> simp [e,out] at g
  · unfold Appointment.other Appointment.last at g
    split at g
    · simp [past,out] at g
    · split at g <;> simp [son,peer,out] at g

end
end Basis.JointWitness
