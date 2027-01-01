import Basis.MoreFloor
namespace Basis.CompleteWork
open JointWitness
open Simeon (HearingRecord)
open Canon.Free Threefold
open Seven (World)
set_option maxHeartbeats 8000000
set_option maxRecDepth 9800

open Canon.Existence

theorem needed (b xs) (h : solves b xs) (k) : Sum.inr k ∈ xs := by
  apply Classical.byContradiction
  intro miss
  apply fails b k
  apply h _ (noMerging _)
  intro i m
  cases i with
  | inl j => exact CompleteWork.accepted (some k) b j
  | inr j => exact new (some k) j (fun e => miss ((Option.some.inj e).symm ▸ m))

theorem exact (b xs) : solves b xs ↔ bill b ⊆ xs := by
  constructor
  · intro h i m
    rcases List.mem_append.mp m with g|g
    · exact project b xs h g
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp g
    exact needed b xs h j
  · exact fun g w _ a => CompleteWork.high b w (fun _ m => a _ (g m))

theorem all (b xs) : Canon.Enough (pay b) (goal b) xs ↔ bill b ⊆ xs :=
  ⟨fun h => (exact b xs).mp (fun w _ => h w),
   fun g w h => CompleteWork.high b w (fun _ m => h _ (g m))⟩

theorem lower (b xs) (h : solves b xs) :
    (bill b).length ≤ xs.length ∧ (xs.length ≤ (bill b).length → xs.Perm (bill b)) :=
  Canon.compare (once b) ((exact b xs).mp h)

theorem count (b) :
    Canon.Enough (law (pay b)) (actual (goal b)) (includeA0 (bill b)) ∧
    (includeA0 (bill b)).length = (if b then 120 else 102) ∧
    ∀ xs, Canon.Enough (law (pay b)) (actual (goal b)) xs →
      (if b then 120 else 102) ≤ xs.length := by
  classical
  have p := minimum (CompleteWork.high b)
    (fun xs h => (lower b xs (fun w _ => h w)).1)
  cases b
  · rw [size.1] at p
    exact p
  · rw [size.2] at p
    exact p

theorem realized (b) :
    ∃ w, distinct w ∧ (∀ i, pay b w i) ∧ goal b w ∧ Simeon.goal w ∧
      ¬ (Appointment.world w.hearing).b.reply (reg w).a.first := by
  have a (i) : pay b (CompleteWork.file none) i := by
    cases i with
    | inl j => exact CompleteWork.accepted none b j
    | inr k => exact new none k (by simp)
  exact ⟨_,noMerging _,a,CompleteWork.high b _ (fun i _ => a i),rfl,fun g => g⟩

end Basis.CompleteWork
