import Basis.FiveMore
namespace Basis.JointWitness
open Canon.Free Previous
open CloseRead (check)
set_option maxHeartbeats 9200000
set_option maxRecDepth 7200

open Canon.Existence

theorem need (xs) (h : required xs) (k) : Sum.inr k ∈ xs := by
  apply Classical.byContradiction
  intro n
  let u := fun j : Bonus => j ≠ k
  have p : allowed u := fun m d => m (by unfold u;rw [←d]; decide)
  have g : extra (file u False) = u := exactFile u False p (fun a => a _ rfl)
  have a : aim (file u False) := by
    apply h _ (injective u False)
    intro i m
    cases i with
    | inl j => exact accepted j
    | inr j =>
      change extra (file u False) j
      rw [g]
      exact fun e => n (e ▸ m)
  have b : Simeon.goal (file u False) := (a.2.1 _).mpr rfl
  exact (Appointment.positive _ _).mp b

theorem exact (xs) : required xs ↔ order ⊆ xs := by
  constructor
  · intro h i m
    rcases List.mem_append.mp m with c|d
    · exact part _ h c
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp d
    exact need _ h j
  · exact fun g w _ a => high w (fun _ m => a _ (g m))

theorem all (xs) : enough xs ↔ order ⊆ xs :=
  ⟨fun h => (exact xs).mp (fun w _ => h w),fun g w h => high w (fun _ m => h _ (g m))⟩

theorem lower (xs) (h : required xs) :
    93 ≤ xs.length ∧ (xs.length ≤ 93 → xs.Perm order) := by
  rw [←size.1]
  exact Canon.compare size.2 ((exact xs).mp h)

theorem count :
    Canon.Enough (law entry) (actual aim) (includeA0 order) ∧
    (includeA0 order).length = 94 ∧
    ∀ xs, Canon.Enough (law entry) (actual aim) xs → 94 ≤ xs.length := by
  classical
  have p := minimum (show Canon.Enough entry aim order from high)
    (fun xs h => (lower xs (fun w _ => h w)).1)
  rwa [size.1] at p

theorem realized :
    ∃ w, distinct w ∧ (∀ i, entry w i) ∧ aim w ∧
      Simeon.goal w ∧ ¬(Appointment.world w.hearing).b.reply (reg w).a.first := by
  let u := fun _ : Bonus => True
  let w := file u True
  have m (i) : entry w i := by
    cases i with
    | inl j => exact accepted j
    | inr j =>
      change extra (file u True) j
      rw [exactFile _ _ (fun _ => trivial) (fun _ => trivial)]
      trivial
  have h := high w (fun i _ => m i)
  exact ⟨w,injective u True,m,h,(h.2.1 _).mpr rfl,fun g => g⟩

theorem number : 3 * (2 ^ 3) = 24 ∧ 2 * (3 * 2 ^ 3) - 1 = 47 :=
  ⟨rfl,rfl⟩

end Basis.JointWitness
