import Basis.Sharp83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant
open Inverse (exampleGoals)
noncomputable section
open Classical

/- One simultaneous model for all patterns on the eight lost old
conditions.  The outside sender may be distinct both from the local
teacher and from the person going out to the initial population. -/
variable (s : Key → Prop)

abbrev edge (x y : Agent) := (x = i2 ∧ y = i0) ∨
  (x = i0 ∧ y = i1) ∨ (x = i0 ∧ y = i2 ∧ s .earlier)

abbrev sample : Setting := {good with a := {good.a with
  present := fun t x => x = J ∨ t = false ∨ s .presence
  sends := edge s
  apostolic := fun x => x = i2 ∨ s .apostle
  membersSent := fun x _ => x = i1 ∨ s .firstField
  human := fun x => x = some J ∨ (x = none ∧ s .license) ∨
    (x = some F ∧ ¬s .embodied)
  included := fun i => i = i1 ∨ s .covered
  heals := fun p _ => p = J
  coming := if s .arrive then 9 else 1
  appears := fun p _ => p = J
  throne := fun t => if t = 1 ∧ ¬s .jurisdiction then some F else some J } }

theorem through : network (sample s) := by
  rintro (_|(_|_))
  · exact .stay
  · exact .step .stay ⟨.inl (.inr (.inl ⟨rfl,rfl⟩)),
      fun _ => ⟨.inr (.inl ⟨rfl,rfl⟩),(by decide : i0 ≠ i2)⟩⟩
  · exact .step .stay ⟨.inr (.inl ⟨rfl,rfl⟩),fun n => (n rfl).elim⟩

theorem holds : fragment (sample s) := by
  intro i _
  have h := exampleGoals i
  cases i <;> try exact h
  case t06 =>
    exact ⟨fun _ => .inl rfl,⟨false,⟨rfl,rfl⟩,.inr (.inl rfl),.inl rfl,
      rfl,rfl,rfl⟩,h.2.2⟩
  case t14 => exact ⟨h.1,h.2.1,.inl rfl,h.2.2.2⟩
  case t16 => exact ⟨J,rfl,rfl,⟨rfl,rfl⟩,rfl,rfl,⟨i1,rfl⟩,fun _ _ => rfl⟩
  case t19 =>
    refine ⟨h.1,h.2.1,?_,rfl⟩
    change (if (6 : Nat) = 1 ∧ ¬s .jurisdiction then some F else some J) = some J
    exact if_neg (fun n => absurd n.1 (by decide))
  case t21 =>
    intro t l
    change 6 ≤ t at l
    exact if_neg (fun n => absurd n.1 (by omega : t ≠ 1))
  case t28 =>
    constructor
    · intro u m
      have p : Walk (edge s) i2 i0 := .step .stay (.inl ⟨rfl,rfl⟩)
      refine ⟨m,i2,.inl rfl,?_⟩
      change u ≠ i2 at m
      rcases u with _|(_|_)
      · exact p
      · exact .step p (.inr (.inl ⟨rfl,rfl⟩))
      · exact (m rfl).elim
    · exact fun _ => ⟨i1,(by decide : i1 ≠ i2),.inl rfl,rfl⟩
  case t31 =>
    refine ⟨?_,h.2⟩
    change (if s .arrive then 9 else 1) ≤ 10
    split <;> decide

theorem reached : Transport.mission (sample s) := by
  rintro (_|_)
  · exact .stay
  exact .step .stay ⟨⟨rfl,rfl⟩,fun _ => ⟨i1,(by decide : i1 ≠ i2),.inl rfl⟩⟩

theorem stays : accept (sample s) menu := by
  refine (balance _).mpr ⟨holds s,?_⟩
  intro i m
  rw [items] at m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact complete .bare
  · exact through s
  · exact complete .embodied
  · exact complete .sonAlone
  · exact complete .later
  · exact ⟨i1,.inl rfl⟩
  · exact complete .report
  · exact complete .permanent
  · exact complete .everyone
  · exact complete .chainText
  · exact reached s
  · exact complete .received

end
end Basis.Rooted
