import Basis.Ends

/-! Realizations in the very same types as the independent name
field. Four choices: candidate, former holder, different future
holder, outsider. No assumption that the candidate is the only king. -/
namespace Basis.Appointment
open LastDay Named Seven Fusion
set_option maxHeartbeats 5400000
set_option maxRecDepth 6400

open Variant Diagram
noncomputable section
open Classical

variable (z : Fact → Prop) (q : Prop)

def dates : Days := ⟨decide (z .rise),decide (z .alive),decide (z .remains),
  decide (z .honor),decide (z .enter),decide (z .retain)⟩
def complete := ∀ i ∈ seven, z i

theorem calendar : complete z ↔ (dates z).complete ∧ z .david := by
  simp only [complete,seven,List.forall_mem_cons,List.forall_mem_nil,List.not_mem_nil,true_implies,false_implies,forall_const,and_true,
    dates,Days.complete,Days.initial,decide_eq_true_eq]
  exact ⟨fun ⟨u,b,d,h,i,k,v,_⟩ => ⟨⟨⟨u,h,i⟩,b,d,k⟩,v⟩,
    fun ⟨⟨⟨u,h,i⟩,b,d,k⟩,v⟩ => ⟨u,b,d,h,i,k,v,fun _ => trivial⟩⟩

abbrev X := Option Position
abbrev son : X := some J
abbrev past : X := some F
abbrev peer : X := some S
abbrev out : X := none
def last := if complete z ∨ q then son else peer
def other (t : Nat) : Option X := if t = 2 then some past else some (last z q)

abbrev scenario : World where
  b := {
    v := change (dates z) q
    R := Bool
    m := fun _ => true
    X := X
    person := some
    candidate := son
    other := fun _ => other z q
    authority := fun _ _ => False
    reply := fun _ => False }
  david := decide (z .david)
  song := false

abbrev rule := seat (scenario z q)

theorem split (t) :
    roll (scenario z q).b (scenario z q).david t =
      if z .david then (record (dates z) q t).map some else other z q t := by
  simp only [roll,scenario,change,decide_eq_true_eq]

theorem cutoff : alone (rule z q) (last z q) := by
  refine ⟨7,?_⟩
  intro t g y
  unfold rule seat
  rw [split]
  have n : t ≠ 2 := by omega
  have u : (if z .david then (record (dates z) q t).map some else other z q t) =
      some (last z q) := by
    by_cases k : z .david
    · rw [if_pos k,record,if_neg n,if_pos g,last,calendar]
      by_cases v : (dates z).complete ∨ q
      · rw [future,if_pos v, if_pos (v.imp_left (fun a => ⟨a,k⟩))]
        rfl
      · rw [future,if_neg v,if_neg (fun a => v (a.imp_left And.left))]
        rfl
    · rw [if_neg k,other,if_neg n]
  rw [u,Option.some.injEq,eq_comm]

theorem star : eligible (rule z q) (last z q) := (steady _ _ (cutoff z q)).1
theorem previous : ever (rule z q) past := by
  refine ⟨2,?_⟩
  unfold rule seat
  rw [split]
  split <;> rfl

theorem once : ¬again (rule z q) past := by
  intro h
  have e := (steady _ _ (cutoff z q)).2 past ⟨previous z q,h⟩
  unfold last at e
  split at e <;> simp [past,son,peer,F,S,J] at e

theorem outside : ¬ever (rule z q) out := by
  rintro ⟨t,g⟩
  unfold rule seat at g
  rw [split] at g
  split at g
  · cases e : record (dates z) q t <;> simp [e,out] at g
  · unfold other last at g
    split at g
    · simp [past,out] at g
    · split at g <;> simp [son,peer,out] at g

theorem otherDay : again (rule z q) out :=
  fun t h => (outside z q ⟨t,h⟩).elim

end
end Basis.Appointment
