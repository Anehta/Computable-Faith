import Basis.Full31
namespace Basis.JointWitness.All31
open Canon.Free
set_option maxHeartbeats 9200000
set_option maxRecDepth 7400

open Canon.Existence

def entry (w : Simeon.HearingRecord) : Fee → Prop
  | .inl k => Plain.use (reg w) k
  | .inr k => extra w k

def order : List Fee := Plain.plan.map Sum.inl ++ more.map Sum.inr
def aim (w : Simeon.HearingRecord) := (reg w).a.Full ∧ Simeon.result w
def enough (xs) := Canon.Enough entry aim xs

theorem size : order.length = 112 ∧ order.Nodup := by
  refine ⟨rfl,?_⟩
  unfold order List.Nodup
  rw [List.pairwise_append]
  refine ⟨?_,by decide,?_⟩
  · apply List.pairwise_map.mpr
    simpa [List.Nodup] using Plain.once
  · intro i a j b
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp b
    simp

theorem high : enough order := by
  intro w g
  have f : (reg w).a.Full :=
    Plain.optimum.1 _ (fun i m => g (.inl i) (by simp [order,m]))
  refine ⟨f,(force w (fun i _ => f i) ?_).2⟩
  intro j
  exact g (.inr j) (by cases j <;> simp [order,more])

def required (xs : List Fee) :=
  ∀ w, distinct w → (∀ i ∈ xs, entry w i) → aim w

theorem part (xs) (h : required xs) : Plain.plan.map Sum.inl ⊆ xs := by
  have old : Plain.enough (xs.filterMap oldKey) := by
    intro v s
    obtain ⟨u,lifted,keeps,back⟩ := obtainLate v
    obtain ⟨w,e,d,k⟩ := occupant u lifted
    apply back
    rw [←e]
    apply (h w d _).1
    intro i m
    cases i with
    | inl j =>
      change Plain.use (reg w) j
      rw [e]
      exact keeps _ (s j (List.mem_filterMap.mpr ⟨_,m,rfl⟩))
    | inr j => exact k j
  intro i m
  obtain ⟨j,n,rfl⟩ := List.mem_map.mp m
  obtain ⟨x,p,g⟩ := List.mem_filterMap.mp ((Plain.exact _).mp old n)
  cases x with
  | inl a =>
    obtain rfl := Option.some.inj g
    exact p
  | inr => contradiction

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
    112 ≤ xs.length ∧ (xs.length ≤ 112 → xs.Perm order) := by
  rw [←size.1]
  exact Canon.compare size.2 ((exact xs).mp h)

theorem count :
    Canon.Enough (law entry) (actual aim) (includeA0 order) ∧
    (includeA0 order).length = 113 ∧
    ∀ xs, Canon.Enough (law entry) (actual aim) xs → 113 ≤ xs.length := by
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

end Basis.JointWitness.All31
