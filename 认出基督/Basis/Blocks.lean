import Basis.Narrative

/-!
A different hypothesis. Compatible uses of a word are closed under
independent substitution of *whole* groups of attributes. This permits
both positive and negative relevance. No upward closure, no rule that
intersections must be licensed. The price is testable on unseen mixtures.
-/
namespace Basis.Blocks
open Criteria

variable {F G : Type} (group : F → G)
abbrev Sense (F : Type) := Profile F → Prop

def copy (g : G) (x p : Profile F) := ∀ i, group i = g → (x i ↔ p i)
def between (p q x : Profile F) :=
  ∀ g, copy group g x p ∨ copy group g x q
def closed (w : Sense F) := ∀ p q x, w p → w q → between group p q x → w x
def forces (p q x : Profile F) := ∀ w, w p → w q → closed group w → w x

theorem refl (g) (p : Profile F) : copy group g p p := fun _ _ => Iff.rfl

theorem trans {g} {x y z : Profile F} (a : copy group g x y) (b : copy group g y z) :
    copy group g x z := fun _ m => (a _ m).trans (b _ m)

theorem ends (p q : Profile F) : between group p q p ∧ between group p q q :=
  ⟨fun _ => .inl (refl _ _ _),fun _ => .inr (refl _ _ _)⟩

theorem hull (p q : Profile F) : closed group (between group p q) := by
  intro a b c u v m g
  rcases m g with h|h
  · exact (u g).imp (trans _ h) (trans _ h)
  · exact (v g).imp (trans _ h) (trans _ h)

theorem exact (p q x : Profile F) : forces group p q x ↔ between group p q x :=
  ⟨fun all => all _ (ends _ _ _).1 (ends _ _ _).2 (hull _ _ _),
    fun h _ a b m => m _ _ _ a b h⟩

def crossed (p q x : Profile F) :=
  ∃ i j, group i = group j ∧ ¬(x i ↔ p i) ∧ ¬(x j ↔ q j)

theorem cut (p q x : Profile F) : forces group p q x ↔ ¬crossed group p q x := by
  rw [exact]
  constructor
  · rintro b ⟨i,j,e,n,m⟩
    exact (b (group j)).elim (fun t => n (t i e)) (fun t => m (t j rfl))
  · intro no g
    by_cases c : copy group g x p
    · exact .inl c
    right
    intro j m
    apply Classical.byContradiction
    intro bad
    exact c (fun i t => Classical.byContradiction
      (fun y => no ⟨i,j,t.trans m.symm,y,bad⟩))

theorem finer {H : Type} (fine : F → H)
    (ok : ∀ i j, fine i = fine j → group i = group j) {p q x : Profile F}
    (h : forces group p q x) : forces fine p q x := by
  rw [cut] at h ⊢
  rintro ⟨i,j,e,a,b⟩
  exact h ⟨i,j,ok _ _ e,a,b⟩

theorem agrees (p q x : Profile F) (h : between group p q x) {i} (u : p i) (v : q i) : x i :=
  (h (group i)).elim (fun g => (g _ rfl).mpr u) (fun g => (g _ rfl).mpr v)

theorem each (p q x : Profile F) :
    forces id p q x ↔ (below (meet p q) x ∧ below x (fun i => p i ∨ q i)) := by
  rw [exact]
  constructor
  · intro h
    exact ⟨fun _ m => agrees _ _ _ _ h m.1 m.2,fun i m =>
      (h i).imp (fun g => (g i rfl).mp m) (fun g => (g i rfl).mp m)⟩
  · rintro ⟨lo,hi⟩ i
    by_cases y : x i
    · rcases hi i y with z|z
      · left
        rintro _ rfl
        exact ⟨fun _ => z,fun _ => y⟩
      · right
        rintro _ rfl
        exact ⟨fun _ => z,fun _ => y⟩
    · by_cases d : p i
      · right
        rintro _ rfl
        exact ⟨fun k => (y k).elim,fun k => lo _ ⟨d,k⟩⟩
      · left
        rintro _ rfl
        exact ⟨fun k => (y k).elim,fun k => (d k).elim⟩

/-- With the second source and the rule fixed, when is accepting the
first source equivalent to accepting the proposed third use? -/
theorem exchange {p q x : Profile F} (h : forces group p q x) :
    (∀ w, w q → closed group w → (w p ↔ w x)) ↔ between group x q p := by
  rw [← exact]
  exact ⟨fun a w b c d => (a w c d).mpr b,
    fun a w b c => ⟨fun u => h w u b c,fun u => a w u b c⟩⟩

end Basis.Blocks
