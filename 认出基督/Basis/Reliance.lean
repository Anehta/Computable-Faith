import Basis.Blockers

namespace Basis.Paired
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

def remove (xs lost : List Mark) := xs.filter fun i => i ∉ lost
def after (xs : List Mark) (n : Nat) :=
  ∀ lost, List.length lost ≤ n → guarantees (remove xs lost)
noncomputable section
open Classical
def active (xs : List Mark) := kinds.filter fun c => decide (assembled xs c)
def cuts (xs : List Mark) := (active xs).map gate

variable (xs : List Mark)
theorem tagged (k) : k ∈ active xs ↔ assembled xs k := by
  simp [active,allCases]

theorem loses : ¬guarantees (remove xs (cuts xs)) := by
  intro h
  obtain ⟨k,r,m,a⟩ := (three _).mp h
  have u : k ∈ active xs := (tagged _ _).mpr ⟨_,m,fun _ p => (List.mem_filter.mp (a p)).1⟩
  have t := (List.mem_filter.mp (a (property k r m).2.2.1)).2
  exact (of_decide_eq_true t) (List.mem_map.mpr ⟨k,u,rfl⟩)

theorem stops (lost) (h : ¬guarantees (remove xs lost)) :
    active xs ⊆ lost.map kind := by
  intro k m
  obtain ⟨r,p,a⟩ := (tagged xs k).mp m
  apply Classical.byContradiction
  intro n
  apply h
  refine (three _).mpr ⟨_,_,p,?_⟩
  intro i b
  exact List.mem_filter.mpr ⟨a b,decide_eq_true (fun g =>
    n (List.mem_map.mpr ⟨i,g,(property _ _ p).2.2.2 _ b⟩))⟩

theorem resistance (n) : after xs n ↔ n < (active xs).length := by
  constructor
  · intro h
    apply Nat.lt_of_not_le
    intro bound
    exact loses xs (h _ (by simpa [cuts] using bound))
  intro g lost m
  apply Classical.byContradiction
  intro f
  have ok : (active xs).Nodup :=
    List.Nodup.sublist (List.filter_sublist _) (by decide : kinds.Nodup)
  have a := (Canon.compare ok (stops xs _ f)).1
  rw [List.length_map] at a
  omega

theorem threeFail : ¬after xs 3 := by
  intro h
  exact Nat.not_lt_of_ge (List.length_filter_le _ kinds) ((resistance _ _).mp h)

theorem status (n) :
    after xs n ↔
      n < (if assembled xs .birth then 1 else 0) +
        (if assembled xs .reply then 1 else 0) + (if assembled xs .role then 1 else 0) := by
  rw [resistance]
  unfold active kinds
  by_cases b : assembled xs .birth <;> by_cases r : assembled xs .reply <;>
    by_cases m : assembled xs .role <;> simp [b,r,m]
end

end Basis.Paired
