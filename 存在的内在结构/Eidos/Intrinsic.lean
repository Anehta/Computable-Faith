import Eidos.Recover
import Eidos.Symmetry

/-! Object predicates are allowed to use the full table. We separately
require that a change in the printing of the table not affect the rule. -/
namespace Eidos.Intrinsic
open Change Recover Symmetry
universe u
variable {X : Type u}

def ByTable (P : Endo X → Endo X → Prop) :=
  ∀ F : Iso (Endo X) (Endo X), Preserves F →
    ∀ c d, P c d ↔ P (F.go c) (F.go d)

theorem table_bound {P : Endo X → Endo X → Prop} (h : ByTable P) :
    Kind (fun x y => P (reset x) (reset y)) := by
  apply (classification _).mp
  intro e x y
  have t (a : X) : (liftIso e).go (reset a) = reset (e.go a) := rfl
  simpa only [t] using h (liftIso e) (lifting e).1 (reset x) (reset y)

def Commutes (f : Endo X) := ∀ (e : Iso X X) x, f (e.go x) = e.go (f x)
def Exchanges (f : Endo X) := ∀ x y, f x = y ↔ x ≠ y

theorem choices (f : Endo X) : Commutes f ↔ f = id ∨ Exchanges f := by
  constructor
  · intro c
    have n : Neutral (fun x y => f x = y) := by
      intro e x y
      change f x = y ↔ f (e.go x) = e.go y
      rw [c]
      exact ⟨congrArg _,fun h => e.injective h⟩
    by_cases hx : ∀ x, f x = x
    · exact Or.inl (funext hx)
    · obtain ⟨x,hx⟩ := Classical.not_forall.mp hx
      right
      intro a b
      constructor
      · intro r e
        exact hx ((equal_cases n a x).mp (r.trans e.symm))
      · intro d
        exact (distinct_cases n (Ne.symm hx) d).mp rfl
  · rintro (rfl|c) e x
    · rfl
    · exact (c _ _).mpr fun eq => (c _ _).mp rfl (e.injective eq)

theorem two_only {f : Endo X} (h : Exchanges f) (x : X) :
    x ≠ f x ∧ ∀ z, z = x ∨ z = f x := by
  refine ⟨(h x _).mp rfl,fun z => ?_⟩
  by_cases d : x = z
  · exact Or.inl d.symm
  · exact Or.inr ((h _ _).mpr d).symm

theorem flip_example : Commutes Bool.not ∧ ¬ Central Bool.not := by
  constructor
  · apply (choices _).mpr
    right
    intro x y
    cases x <;> cases y <;> decide
  · intro h
    have z := congrFun ((center _).mp h) false
    contradiction

end Eidos.Intrinsic
