import Eidos.Answer

/-! A coding barrier, and what it does and does not say about self-reference. -/
namespace Eidos.Inside
universe u v
variable {X : Type u} {B : Type v}

def Represents (table : X → X → B) (q : X → B) :=
  ∃ z, ∀ x, table z x = q x
def Diag (table : X → X → B) (k : B → B) := fun z => k (table z z)
def Total (table : X → X → B) := ∀ q, Represents table q

theorem fixed {table : X → X → B} {k : B → B}
    (h : Represents table (Diag table k)) : ∃ b, k b = b := by
  obtain ⟨z,e⟩ := h
  exact ⟨table z z,(e z).symm⟩

theorem smaller (table : X → X → B) {k : B → B} (h : ∀ b, k b ≠ b) :
    ¬ Represents table (Diag table k) := by
  intro a
  obtain ⟨b,p⟩ := fixed a
  exact h _ p

theorem two_answers {b c : B} (d : b ≠ c) (table : X → X → B) :
    ¬ Total table := by
  classical
  let k (a : B) := if a = b then c else b
  intro all
  apply smaller table (k := k) _ (all _)
  intro a
  by_cases e : a = b
  · subst a; simpa [k] using Ne.symm d
  · simpa [k,e] using Ne.symm e

theorem capacity (nx : Nonempty X) (t : X → X → B) :
    Total t ↔ ∀ a b : B, a = b := by
  obtain ⟨x⟩ := nx
  constructor
  · exact fun h a b => Classical.byContradiction fun d => two_answers d t h
  · exact fun h _ => ⟨x,fun y => h _ _⟩

def Family (X : Type u) := (X → Prop) → Prop

theorem cannot_close (D : Family X) (t : X → X → Prop)
    (inside : ∀ q, D q → ∃ z, ∀ x, t z x ↔ q x)
    (neg : ∀ q, D q → D (fun z => ¬ q z)) : ¬ D (fun z => t z z) := by
  intro h
  obtain ⟨a,r⟩ := inside _ (neg _ h)
  exact iff_not_self (r a)

def Own (x y : X) := y = x

theorem self_allowed (x : X) : Own x x ∧ ∀ y, Own x y → y = x :=
  ⟨rfl,fun _ e => e⟩

theorem outside (X : Type u) : ∃ t : (X → Prop) → X → Prop, ∀ q, ∃ z, t z = q :=
  ⟨id,fun q => ⟨q,rfl⟩⟩

end Eidos.Inside
