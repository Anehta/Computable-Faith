import Basis.HearingTest
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400


variable {G : Type} (a : Links) (tag : Item → G)
def remaining (g : G) := ∃ i v, a i v ∧ tag (.inl i) ≠ g ∧ tag (.inr v) ≠ g
def two := ∃ i j, i ≠ j ∧ a i .well ∧ a j .court

theorem zero : resists a tag 0 ↔ ∃ i j, a i j := by
  constructor
  · intro h
    exact Classical.byContradiction (fun n => h [] (Nat.le_refl 0)
      (fun x y g => (n ⟨_,_,g⟩).elim))
  rintro ⟨i,j,u⟩ b g v
  cases b with
  | nil => exact (v _ _ u).elim (by simp) (by simp)
  | cons => simp at g

theorem one : resists a tag 1 ↔ ∀ g, remaining a tag g := by
  constructor
  · intro h g
    apply Classical.byContradiction
    intro n
    apply h [g] (Nat.le_refl 1)
    intro i j m
    by_cases p : tag (.inl i) = g
    · exact .inl (by simp [p])
    right
    have r : tag (.inr j) = g := Classical.byContradiction (fun e => n ⟨i,j,m,p,e⟩)
    simp [r]
  intro u b g v
  match b with
  | [] =>
    obtain ⟨i,j,m,_⟩ := u (tag (.inr .well))
    exact (v _ _ m).elim (by simp) (by simp)
  | [k] =>
    obtain ⟨i,j,m,p,q⟩ := u k
    simpa [p,q] using v _ _ m
  | _::_::_ => simp at g

theorem budgetTwo (n) (l : 2 ≤ n) : ¬resists a tag n := by
  intro h
  apply h [tag (.inr .well),tag (.inr .court)] l
  intro _ v _
  right
  cases v <;> simp

theorem sameSource (m : tag (.inr .well) = tag (.inr .court)) :
    ¬resists a tag 1 := by
  intro h
  obtain ⟨_,v,_,_,d⟩ := (one a tag).mp h (tag (.inr .court))
  cases v with
  | well => exact d m
  | court => exact d rfl

theorem distinct : resists a id 1 ↔ two a := by
  rw [one]
  constructor
  · intro r
    obtain ⟨i,v,p,_,c⟩ := r (.inr .court)
    obtain ⟨j,u,t,_,w⟩ := r (.inr .well)
    cases v <;> cases u <;> try exact (w rfl).elim
    · by_cases n : i = j
      · subst j
        obtain ⟨z,y,b,k,_⟩ := r (.inl i)
        have e : z ≠ i := fun f => k (congrArg Sum.inl f)
        cases y with
        | well => exact ⟨z,i,e,b,t⟩
        | court => exact ⟨i,z,Ne.symm e,p,b⟩
      exact ⟨i,j,n,p,t⟩
    · exact (c rfl).elim
  rintro ⟨i,j,d,m,n⟩ g
  cases g with
  | inl k =>
    by_cases h : i = k
    · subst k; exact ⟨j,_,n,fun e => d (Sum.inl.inj e).symm,nofun⟩
    exact ⟨i,_,m,fun e => h (Sum.inl.inj e),nofun⟩
  | inr v =>
    cases v with
    | well => exact ⟨j,_,n,nofun,nofun⟩
    | court => exact ⟨i,_,m,nofun,nofun⟩

theorem classification (k) :
    resists a id k ↔ (k = 0 ∧ ∃ i j, a i j) ∨ (k = 1 ∧ two a) := by
  match k with
  | 0 => simp [zero]
  | 1 => simp [distinct]
  | m+2 => simp [budgetTwo a id (m+2) (by omega)]

end Basis.Outcomes
