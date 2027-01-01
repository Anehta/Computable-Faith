import Basis.Protocol

/-!
Test for a disguised equivalence, stronger than separate omission checks.
Any predicate at all of the observed answers has the same value in two
records with exactly the same observed answers. Even after fixing a
background, a single allowed incomplete row prevents any such predicate
from being equivalent to the judgment on all records in that background.
-/
namespace Basis.NoAlias
open Threefold Seven Diagram

universe u v
variable {W : Type u} {V : Type v}
def exactRows (seen : W → V → Prop) (yes : W → Prop) :=
  ∀ (x : V → Prop) (q : Prop),
    (∃ w, seen w = x ∧ (yes w ↔ q)) ↔ ((∀ i, x i) → q)

section
variable {seen : W → V → Prop} {yes : W → Prop} (h : exactRows seen yes)
include h

theorem informative (check : (V → Prop) → Prop) :
    (∀ w, check (seen w) → yes w) ↔ (∀ x, check x → ∀ i, x i) := by
  constructor
  · intro j x k
    obtain ⟨w,e,u⟩ := (h x (∀ i, x i)).mpr id
    exact u.mp (j w (e.symm ▸ k))
  · intro a w j
    exact (h (seen w) (yes w)).mp ⟨w,rfl,Iff.rfl⟩ (a _ j)

theorem backward (check : (V → Prop) → Prop) :
    (∀ w, yes w → check (seen w)) ↔ (∀ x, check x) := by
  constructor
  · intro j x
    obtain ⟨w,e,a⟩ := (h x True).mpr (fun _ => trivial)
    exact e ▸ j w (a.mpr trivial)
  · exact fun j w _ => j _

theorem two (x : V → Prop) (missing : ¬∀ i, x i) :
    ∃ w v, seen w = x ∧ seen v = x ∧ yes w ∧ ¬yes v := by
  obtain ⟨w,e,a⟩ := (h x True).mpr (fun _ => trivial)
  obtain ⟨v,g,b⟩ := (h x False).mpr missing
  exact ⟨w,v,e,g,a.mpr trivial,b.mp⟩

theorem disguise (background : (V → Prop) → Prop) :
    (∃ k : (V → Prop) → Prop, ∀ w, background (seen w) → (k (seen w) ↔ yes w)) ↔
    (∀ x, background x → ∀ i, x i) := by
  constructor
  · rintro ⟨k,j⟩ x a
    apply Classical.byContradiction
    intro no
    obtain ⟨w,v,e,g,p,n⟩ := two h _ no
    have f := j w (e.symm ▸ a)
    have l := j v (g.symm ▸ a)
    rw [e] at f
    rw [g] at l
    exact n (l.mp (f.mpr p))
  · exact fun j => ⟨fun _ => True,fun w e =>
      ⟨fun _ => (informative h _).mpr j w e,fun _ => trivial⟩⟩

theorem proper (given : V → Prop) (gap : ∃ i, ¬given i)
    (test : (V → Prop) → Prop) :
    ¬∀ w, (∀ i, given i → seen w i) → (test (seen w) ↔ yes w) := by
  intro a
  obtain ⟨i,n⟩ := gap
  exact n ((disguise h (fun r => ∀ j, given j → r j)).mp
    ⟨test,a⟩ given (fun _ j => j) i)

end

theorem combined : exactRows test found := by
  classical
  intro x q
  have e (w : Record) :
      (∀ i, test w i ↔ x i) ↔ test w = x := by
    exact ⟨fun h => funext (fun i => propext (h i)),fun h i => by rw [h]⟩
  simpa only [e,decide_eq_true_eq] using all_rows (fun i => decide (x i)) q

inductive Key where
  | up | lives | lasts | honored | enters | remains | song | oath
  deriving DecidableEq,Repr

def record (w : World) : Key → Prop
  | .up => Nine.up w.b.v
  | .lives => awake w.b.v
  | .lasts => Short.undying w.b.v
  | .honored => asks w.b.v .honor
  | .enters => asks w.b.v .installation
  | .remains => asks w.b.v .succession
  | .song => link w .song
  | .oath => link w .oath

theorem royal : exactRows record (fun w => Casebook.title w .eighteen) := by
  classical
  intro x q
  let d : Days := ⟨decide (x .up),decide (x .lives),decide (x .lasts),decide (x .honored),
    decide (x .enters),decide (x .remains)⟩
  have layout (w) : profile d (decide (x .song)) (decide (x .oath)) w ↔ record w = x := by
    simp only [profile,dated,d,decide_eq_true_eq]
    constructor
    · rintro ⟨⟨u,l,t,h,i,k⟩,s,o⟩
      funext j
      apply propext
      cases j <;> assumption
    · rintro rfl
      exact ⟨⟨Iff.rfl,Iff.rfl,Iff.rfl,Iff.rfl,Iff.rfl,Iff.rfl⟩,Iff.rfl,Iff.rfl⟩
  have req : (d.complete → decide (x .song) = true → decide (x .oath) = true → q) ↔
      ((∀ i, x i) → q) := by
    simp only [Days.complete,Days.initial,d,decide_eq_true_eq]
    constructor
    · exact fun k h => k ⟨⟨h _,h _,h _⟩,h _,h _,h _⟩ (h _) (h _)
    · rintro p ⟨⟨u,h,i⟩,l,t,k⟩ s o
      apply p
      intro j
      cases j <;> assumption
  simpa only [layout,req] using independent d q (decide (x .song)) (decide (x .oath))

end Basis.NoAlias
