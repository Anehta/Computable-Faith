import Recover144
/-! The lower bound allows replacement by any old candidate, and
even lists with repetitions. A0 is kept as the separate first entry. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

attribute [local instance] memToken memTicket memOpt

open Floor
namespace Minimum
open Scope (k f b)

theorem sizeSplit (xs : List Token) :
    (prev xs).length + (xs.filterMap projectNew).length = xs.length := by
  unfold prev
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x <;> simp [projectOld,projectNew] <;> omega

theorem newPart {xs} (h : Canon.Enough pay counted xs) :
    22 ≤ (xs.filterMap projectNew).length := by
  apply (Canon.compare (show additions.Nodup from sizes.2.1)
    (show additions ⊆ xs.filterMap projectNew from ?_)).1
  intro i _
  exact List.mem_filterMap.mpr ⟨add i,Trials.mandatory h i,rfl⟩

theorem oldPart {xs} (h : smaller xs) : (Scope.menu true).length ≤ xs.length := by
  apply Nat.le_of_not_lt
  intro lt
  have g := (Canon.compare (Scope.sizes true).2.1
    (Scope.allNeeded (recover (upgrade h)))).2 (by
      rw [List.length_map,List.length_cons]; exact lt)
  rw [List.map_cons] at g
  rcases Floor.order h with r|r
  · have a : k .arrive ∈ (f .past :: xs.map Scope.normalized) :=
      List.mem_cons_of_mem _ (List.mem_map.mpr ⟨k .arrive,r,rfl⟩)
    exact (by decide : k .arrive ∉ Scope.menu true) (g.mem_iff.mp a)
  · have t := g.nodup_iff.mpr (Scope.sizes true).2.1
    exact (List.nodup_cons.mp t).1 (List.mem_map.mpr ⟨f .past,r,rfl⟩)

theorem bound (xs) (h : Canon.Enough pay counted xs) : fixed.length ≤ xs.length := by
  have l : 121 ≤ (prev xs).length := oldPart (floorOld h)
  have n := newPart h
  have total := sizeSplit xs
  change 143 ≤ xs.length
  omega

theorem minimum49 : sufficient counted ledger ∧ ledger.length = 144 ∧
    ∀ xs, sufficient counted xs → 144 ≤ xs.length :=
  ⟨sufficient144.2,rfl,(minimum ((normal _ _ _).mp sufficient144.2) bound).2.2⟩

theorem minimumFull : sufficient full ledger ∧ ledger.length = 144 ∧
    ∀ xs, sufficient full xs → 144 ≤ xs.length := by
  refine ⟨sufficient144.1,rfl,?_⟩
  intro xs h
  apply minimum49.2.2 xs
  intro w t
  obtain ⟨z,a⟩ := h w t
  exact ⟨z,project a⟩

theorem shrink {X : Type} (xs : List X) (h : ¬xs.Nodup) :
    ∃ ys : List X, xs ⊆ ys ∧ ys.length < xs.length := by
  induction xs with
  | nil => exact (h (by simp)).elim
  | cons x xs ih =>
    by_cases g : x ∈ xs
    · exact ⟨xs,List.cons_subset.mpr ⟨g,fun _ m => m⟩,Nat.lt_succ_self _⟩
    obtain ⟨ys,u,l⟩ := ih (fun e => h (List.nodup_cons.mpr ⟨g,e⟩))
    exact ⟨x::ys,List.cons_subset.mpr ⟨List.mem_cons_self _ _,fun _ t =>
      List.mem_cons_of_mem _ (u t)⟩,Nat.succ_lt_succ l⟩

theorem noRepetition {xs : List (Option Token)}
    (h : sufficient counted xs) (d : xs.length = 144) : xs.Nodup := by
  apply Classical.byContradiction
  intro n
  obtain ⟨ys,t,l⟩ := shrink xs n
  have yes : sufficient counted ys :=
    fun w a => h w (fun _ m => a _ (t m))
  have g := minimum49.2.2 _ yes
  omega

local instance : BEq (Option Token) := instBEqOfDecidableEq
local instance : LawfulBEq (Option Token) where
  eq_of_beq := of_decide_eq_true
  rfl := decide_eq_true rfl

theorem nodup : ledger.Nodup := noRepetition minimum49.1 rfl

theorem essential (i) (m : i ∈ ledger) : ¬sufficient counted (ledger.erase i) := by
  intro h
  have n := minimum49.2.2 _ h
  rw [List.length_erase_of_mem m,minimum49.2.1] at n
  exact (by decide : ¬144 ≤ 144-1) n

theorem cut (i) (m : i ∈ ledger) :
    ∃ w, (∀ j ∈ ledger, j ≠ i → law pay w j) ∧ ¬actual counted w ∧ ¬law pay w i := by
  classical
  have h := essential i m
  unfold sufficient Canon.Enough at h
  have t : ∃ w, (∀ j ∈ ledger.erase i, law pay w j) ∧ ¬actual counted w := by
    apply Classical.byContradiction
    intro f
    apply h
    exact fun w a => Classical.byContradiction (fun p => f ⟨w,a,p⟩)
  obtain ⟨w,a,d⟩ := t
  have u (j) (z : j ∈ ledger) (x : j ≠ i) :=
    a _ ((List.Nodup.mem_erase_iff nodup).mpr ⟨x,z⟩)
  refine ⟨w,u,d,?_⟩
  intro p
  apply d
  apply sufficient144.2 w
  intro j e
  by_cases y : j = i
  · exact y.symm ▸ p
  exact u _ e y

theorem jointly : ∃ w : Frame Model, (∀ i, law pay w i) ∧ actual full w ∧
    actual counted w ∧ actual wholeLife w := by
  obtain ⟨m,a⟩ := Trials.allFit
  have g := high m (fun j _ => a j)
  refine ⟨point m,?_,⟨⟨()⟩,g⟩,⟨⟨()⟩,project g⟩,⟨⟨()⟩,oneWitness (project g)⟩⟩
  rintro (_|i)
  · exact ⟨()⟩
  exact fun _ => a i

end Minimum
end Basis.Inventory.Edition
