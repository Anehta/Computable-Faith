import Eidos.Again

/-! Sharp compatibility result. We never equate a person with the complete state. -/
namespace Eidos.Restoration
open Step Trace Again
universe u
variable {X : Type u} {f : X → X} {x : X} {k : Nat} {L : X → Prop}
def Template (k t : Nat) := t = 0 ∨ k < t
def Pattern (k : Nat) (a : Log) := ∀ t, a t ↔ Template k t
def Allows (f : X → X) (x : X) (k : Nat) := ∃ L, Pattern k (read f x L)
def exceptGap (f : X → X) (x : X) (k : Nat) (z : X) :=
  ∀ i, 0 < i → i ≤ k → it f x i ≠ z

theorem unpack {a : Log} (h : Pattern k a) : Gap a k ∧ Lasting a := by
  refine ⟨⟨(h _).mpr (.inl rfl),?_⟩,⟨k+1,fun t b => (h _).mpr (.inr (by omega))⟩⟩
  intro i l b hi
  have t := (h _).mp hi
  unfold Template at t
  omega

theorem forbid (pos : 0 < k) (g : Gap (read f x L) k)
    (a : Lasting (read f x L)) : Fresh f x k := by
  intro r
  obtain ⟨b,h⟩ := a
  obtain ⟨n,lt,p⟩ := far r b
  rw [← add] at p
  have y := h (k+n) (by omega)
  unfold Trace.read at y
  rw [p] at y
  exact g.2 k pos (Nat.le_refl _) y

theorem optimistic (h : Fresh f x k) :
    Pattern k (read f x (exceptGap f x k)) := by
  intro t
  constructor
  · intro v
    by_cases e : t = 0
    · exact .inl e
    · exact .inr (Nat.lt_of_not_ge fun b => v t (by omega) b rfl)
  · rintro (rfl|gt) i pos b
    · exact Ne.symm (no_early_repeat h (Nat.zero_le k) pos)
    · exact no_early_repeat h b (by omega)

theorem pessimistic (h : Fresh f x k) :
    ∀ t, read f x (start x) t ↔ t = 0 := by
  intro t
  constructor
  · intro v
    by_cases e : t = 0
    · exact e
    · exact False.elim (no_early_repeat h (Nat.zero_le k) (show 0 < t by omega) (Eq.symm v))
  · rintro rfl; rfl

theorem criterion (pos : 0 < k) : Allows f x k ↔ Fresh f x k := by
  constructor
  · rintro ⟨_,r⟩
    exact forbid pos (unpack r).1 (unpack r).2
  · exact fun h => ⟨_,optimistic h⟩

theorem eventual (pos : 0 < k) :
    (∃ L, Gap (read f x L) k ∧ Lasting (read f x L)) ↔ Allows f x k := by
  rw [criterion pos]
  constructor
  · rintro ⟨_,g,a⟩; exact forbid pos g a
  · exact fun h => ⟨_,unpack (optimistic h)⟩

theorem alternatives (pos : 0 < k) (h : Allows f x k) :
    ∃ P Q, Pattern k (read f x P) ∧ (∀ t, read f x Q t ↔ t = 0) ∧
      (∀ t, t ≤ k → (read f x P t ↔ read f x Q t)) := by
  have fr := (criterion pos).mp h
  refine ⟨_,_,optimistic fr,pessimistic fr,fun t b => ?_⟩
  rw [optimistic fr,pessimistic fr]
  unfold Template
  omega

theorem never_compelled (pos : 0 < k) (possible : PossibleGap f x k) :
    ¬ Forces f x k (Pattern k) := by
  intro h
  exact no_law pos (admissible.mp possible) fun _ g => (unpack (h _ g)).2

theorem all_lengths (i : Inj f) (pos : 0 < k) :
    Allows f x k ↔ ∀ a, Fits f x a := by
  rw [criterion pos,rare i,unrestricted]

theorem shorter {j : Nat} (pos : 0 < k) (le : j ≤ k)
    (h : Allows f x k) : Allows f x j :=
  ⟨_,optimistic (fun r => (criterion pos).mp h (forward r le))⟩

theorem boundary : Allows (id : Unit → Unit) () 0 ∧ ¬ Fresh id () 0 :=
  ⟨⟨fun _ => True,fun t => ⟨fun _ => by unfold Template; omega,fun _ => trivial⟩⟩,
    fun h => h ⟨1,by decide,rfl⟩⟩

end Eidos.Restoration
