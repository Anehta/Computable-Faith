import Basis.RestoreDay
namespace Basis.Hope.Examples
open Canon.Free Logos Basis.Screen Variant History
set_option maxRecDepth 9500
set_option maxHeartbeats 14000000

/- Keep the old heading "coming" at position 9. First vary where the
encounter happens, whether it happens and its actual date independently.
The test days are arbitrary indices, not calendar predictions. -/
variable (land meet : Prop) (day : Nat)
abbrev edit : Setting := {good with a := {good.a with
  perishes := fun i t => i = i1 ∧ t < 9
  appears := fun p t => p = J ∧ t = day ∧ land ∧ meet}}

theorem preserved : kept (edit land meet day) := by
  let f := fun p t => p = J ∧ t = day ∧ land ∧ meet
  intro k m g
  have h := sameBase f k m g
  by_cases d : k = .meet
  · subst k
    intro q a
    apply (show Source.four (altered f) from h) q
    cases a with
    | actual t => exact @Source.Test.actual (altered f).a t
    | positive _ t => exact .positive _ t
    | discerns x y => exact @Source.Test.discerns (altered f).a x y
    | offers x y => exact @Source.Test.offers (altered f).a x y
  by_cases n : k = .noDeath
  · subst k
    intro i t r l p death
    exact h i t r l p ⟨death.1,Nat.lt_trans death.2 (by decide : 9 < 10)⟩
  cases k <;> rename_i p <;> cases p <;> first | exact h | contradiction

theorem background (i) (g : i ≠ .t19) : (edit land meet day).a.goal i := by
  have h := others (fun p t => p = J ∧ t = day ∧ land ∧ meet) i g
  by_cases u : i = .t31
  · subst i
    refine ⟨h.1,?_,h.2.2⟩
    intro j m t d
    have k := h.2.1 j m t d
    exact ⟨k.1,k.2.1,k.2.2.1,fun a => k.2.2.2 ⟨a.1,Nat.lt_trans a.2 (by decide : 9 < 10)⟩⟩
  cases i <;> first | exact h | contradiction

abbrev sceneAt : Reading Nat Position Agent where
  today := 8
  plan e i := e = 0 ∧ i = i0
  earnest e i := e = 0 ∧ i = i0
  settled e i t := e = 0 ∧ i = i0 ∧ t = 9
  land i t := i = i0 ∧ 9 ≤ t ∧ land
  personal p i t := p = J ∧ i = i0 ∧ t = day ∧ meet

abbrev story : World := applyTo (edit land meet day).a (sceneAt land meet day)

theorem pledged {i} (h : (edit land meet day).a.goalRaise J i) :
    (sceneAt land meet day).plan 0 i := ⟨rfl,h.2.1⟩

theorem laws (late : 9 ≤ day) (r : Step) (a : r = .home → land)
    (b : r = .meeting → meet) : (story land meet day).rule r := by
  cases r with
  | oneSon => rfl
  | oneSpirit => rfl
  | entrusted => exact ⟨i0,rfl,rfl,rfl⟩
  | mediator => exact (Audit.ordinary .t14).1
  | will => exact fun _ g => ⟨rfl,g⟩
  | gift => exact fun _ g => ⟨rfl,g.2⟩
  | faithful => exact fun _ _ h _ => ⟨9,h.1,h.2,rfl⟩
  | death =>
    intro e i d h t mt m
    obtain ⟨_,_,rfl⟩ := h
    obtain ⟨_,_,v⟩ := m
    exact Nat.not_lt_of_ge mt v
  | life => exact fun _ _ _ h _ _ => .inl h.2.1
  | home =>
    intro e i d h t mt
    obtain ⟨_,v,rfl⟩ := h
    exact ⟨v,mt,a rfl⟩
  | meeting =>
    intro p i d m h
    have z := Option.some.inj ((Audit.ordinary .t14).2.1 _ m)
    obtain ⟨_,v,rfl⟩ := h
    exact ⟨day,late,z,v,rfl,b rfl⟩
  | pending => exact ⟨i1,rfl,(by decide : 8 < 9)⟩

theorem transparent : observed (edit land meet day).a (sceneAt land meet day) := by
  rintro p d ⟨i,h,f⟩
  exact ⟨f.1,f.2.2.1,h.2.2,f.2.2.2⟩

theorem full (late : 9 ≤ day) : missing (edit True True day).a (sceneAt True True day) :=
  ⟨fun _ h => pledged _ _ _ h,fun r _ => laws _ _ _ late r (fun _ => trivial) (fun _ => trivial)⟩

theorem calendar9 : calendar (edit land meet 9).a (sceneAt land meet 9) := by
  intro d t
  obtain ⟨_,_,m,_⟩ := t.1
  exact m.2.2.1.symm

end Basis.Hope.Examples
