import Eidos.Cardinal

/-! What happens to the number three if we change what an answer can be? -/
namespace Eidos.Options
open Pairing
universe u
variable {X : Type u}
abbrev Relation (X : Type u) := X → X → X → Prop
def Fair (R : Relation X) :=
  (∀ x y z, R x y z ↔ R y x z) ∧
  ∀ (e : Iso X X) x y z, R x y z ↔ R (e.go x) (e.go y) (e.go z)
def Both (x y z : X) := z = x ∨ z = y

theorem inclusive : Fair (Both (X := X)) ∧ ∀ x y : X, ∃ z, Both x y z := by
  refine ⟨⟨fun _ _ _ => or_comm,?_⟩,fun x _ => ⟨x,.inl rfl⟩⟩
  intro e x y z
  exact or_congr ⟨congrArg _,fun h => e.injective h⟩ ⟨congrArg _,fun h => e.injective h⟩

theorem inputs {R : Relation X} (h : Fair R) (x y) : R x y x ↔ R x y y := by
  obtain ⟨e,a,b,_⟩ := Symmetry.swap x y
  have q := h.2 e x y x
  rw [a,b,h.1 y x] at q
  exact q

theorem outsiders {R : Relation X} (h : Fair R) {x y z t}
    (a : z ≠ x) (b : z ≠ y) (c : t ≠ x) (d : t ≠ y) : R x y z ↔ R x y t := by
  obtain ⟨e,r,_,keep⟩ := Symmetry.swap z t
  have q := h.2 e x y z
  rwa [keep x (Ne.symm a) (Ne.symm c),keep y (Ne.symm b) (Ne.symm d),r] at q

theorem four {R : Relation X} (h : Fair R) (x y) :
    (∀ z, ¬ R x y z) ∨ (∀ z, R x y z ↔ Both x y z) ∨
    (∀ z, R x y z ↔ ¬ Both x y z) ∨ (∀ z, R x y z) := by
  have inpair (z) (e : Both x y z) : R x y z ↔ R x y x := by
    rcases e with rfl|rfl
    · rfl
    · exact (inputs h _ _).symm
  have out (z) (e : ¬ Both x y z) : R x y z ↔ ∃ t, ¬ Both x y t ∧ R x y t := by
    constructor
    · exact fun r => ⟨z,e,r⟩
    · rintro ⟨t,d,s⟩
      exact (outsiders h (fun p => d (.inl p)) (fun p => d (.inr p))
        (fun p => e (.inl p)) (fun p => e (.inr p))).mp s
  by_cases a : R x y x
  · by_cases b : ∃ t, ¬ Both x y t ∧ R x y t
    · refine .inr (.inr (.inr (fun z => ?_)))
      by_cases r : Both x y z
      · exact (inpair z r).mpr a
      · exact (out z r).mpr b
    · exact .inr (.inl (fun z => ⟨fun s => Classical.byContradiction fun r => b ⟨z,r,s⟩,
        fun r => (inpair z r).mpr a⟩))
  · by_cases b : ∃ t, ¬ Both x y t ∧ R x y t
    · exact .inr (.inr (.inl (fun z => ⟨fun s r => a ((inpair z r).mp s),
        fun r => (out z r).mpr b⟩)))
    · exact .inl (fun z s => b ⟨z,fun r => a ((inpair z r).mp s),s⟩)

theorem single {R : Relation X} (h : Fair R) (unique : ∀ x y, One (R x y)) :
    ∃ b : Op X, Law b ∧ ∀ x y z, R x y z ↔ z = b x y := by
  let b := fun x y => Classical.choose (unique x y)
  have r (x y) : R x y (b x y) := (Classical.choose_spec (unique x y)).1
  have u (x y z) (p : R x y z) : z = b x y := (Classical.choose_spec (unique x y)).2 _ p
  exact ⟨b,⟨fun x y => u _ _ _ ((h.1 _ _ _).mp (r x y)),
    fun e x y => (u _ _ _ ((h.2 e _ _ _).mp (r x y))).symm⟩,
      fun x y z => ⟨u x y z,fun eq => eq.symm ▸ r x y⟩⟩

theorem no_input_only {b : Op X} (h : Law b) (m : Many X) :
    ¬ ∀ x y, Both x y (b x y) := by
  obtain ⟨x,y,d⟩ := m
  exact fun both => (both x y).elim (neither h d).1 (neither h d).2

theorem no_enlarging {b : Op X} (h : Law b) (m : Many X) :
    ¬ ∃ c : Op (Option X), Law c := by
  obtain ⟨x,y,d⟩ := m
  rintro ⟨c,g⟩
  have r := neither h d
  have t := trio g (show some x ≠ some y from fun a => d (Option.some.inj a))
  have e : none = c (some x) (some y) := by simpa using t.2.2.2 none
  have a := t.2.2.2 (some (b x y))
  rw [← e] at a
  simp [r.1,r.2] at a

end Eidos.Options
