import Basis.Signals

/-! What if the full signal is not taken up at once? Having every
individual observation and being able to use every finite collection
need not mean having the infinite record as one belief. -/
namespace Basis.Sight.Finite
set_option maxHeartbeats 4700000
set_option maxRecDepth 6400
variable {X I Y : Type} (obs : I → X → Y) (x : X) (p : X → Prop)

def matched (xs : List I) (y : X) := ∀ i ∈ xs, obs i y = obs i x
def accepts (b : Book X) := ∀ i, b (fun y => obs i y = obs i x)
def consistent (b : Book X) := ∀ s : List (X → Prop), (∀ a ∈ s, b a) → ∃ y, ∀ a ∈ s, a y
def refutes := ∃ xs : List I, ∀ y, matched obs x xs y → ¬p y
def survives := ∀ xs : List I, ∃ y, matched obs x xs y ∧ p y
def minimal : Book X := fun q => q = p ∨ ∃ i, q = (fun y => obs i y = obs i x)

theorem witnesses : consistent (minimal obs x p) ↔ survives obs x p := by
  constructor
  · intro h xs
    let val := fun i y => obs i y = obs i x
    obtain ⟨y,a⟩ := h (p :: xs.map val) (by
      intro q m
      rcases List.mem_cons.mp m with rfl|e
      · exact .inl rfl
      obtain ⟨i,_,rfl⟩ := List.mem_map.mp e
      exact .inr ⟨_,rfl⟩)
    exact ⟨y,fun i m => a _ (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨i,m,rfl⟩)),a p (.head _)⟩
  intro h qs b
  suffices ∃ xs, ∀ y, matched obs x xs y → p y → ∀ q ∈ qs, q y by
    obtain ⟨xs,e⟩ := this
    obtain ⟨y,s,w⟩ := h xs
    exact ⟨y,e y s w⟩
  induction qs with
  | nil => exact ⟨[],by simp⟩
  | cons q qs ih =>
    obtain ⟨ys,a⟩ := ih fun i m => b i (List.mem_cons_of_mem _ m)
    rcases b q (.head _) with e | ⟨j,e⟩
    · refine ⟨ys,?_⟩
      intro y m s r g
      rcases List.mem_cons.mp g with rfl|z
      · exact e.symm ▸ s
      exact a y m s r z
    refine ⟨j :: ys,?_⟩
    intro y m s r g
    rcases List.mem_cons.mp g with rfl|z
    · rw [e]; exact m j (.head _)
    exact a y (fun i t => m i (List.mem_cons_of_mem _ t)) s r z

def sound := ∀ b, accepts obs x b → consistent b → b p → p x

theorem dual : refutes obs x p ↔ ¬survives obs x p := by
  constructor
  · rintro ⟨xs,e⟩ h
    obtain ⟨y,m,a⟩ := h xs
    exact e y m a
  intro n
  apply Classical.byContradiction
  intro d
  apply n
  intro xs
  apply Classical.byContradiction
  exact fun no => d ⟨xs,fun y m e => no ⟨y,m,e⟩⟩

theorem criterion : sound obs x p ↔ p x ∨ refutes obs x p := by
  rw [dual]
  constructor
  · intro h
    by_cases a : p x
    · exact .inl a
    exact .inr (fun t => a (h _ (fun i => .inr ⟨i,rfl⟩) ((witnesses _ _ _).mpr t) (.inl rfl)))
  rintro (a | a) b g c h
  · exact a
  apply False.elim
  apply a
  apply (witnesses _ _ _).mp
  intro qs u
  apply c
  intro q m
  rcases u _ m with rfl|⟨i,rfl⟩
  · exact h
  exact g i

def oneAtATime (i x : Nat) := x = i + 1
def positive (x : Nat) := x ≠ 0

theorem readable :
    separates (fun x i => oneAtATime i x) := by
  apply (separatesExactly _).mpr
  intro x y e
  cases x with
  | zero =>
    cases y with
    | zero => rfl
    | succ k =>
      have n : 0 = k+1 := (Iff.of_eq (congrFun e k)).mpr rfl
      omega
  | succ k =>
    exact ((Iff.of_eq (congrFun e k)).mp (show k+1 = k+1 from rfl)).symm

theorem openEnd : survives oneAtATime 0 positive := by
  intro xs
  have bound : ∃ m, ∀ i ∈ xs, i < m := by
    induction xs with
    | nil => exact ⟨0,by simp⟩
    | cons j s ih =>
      obtain ⟨m,g⟩ := ih
      refine ⟨m+j+1,?_⟩
      intro i h
      rcases List.mem_cons.mp h with rfl|r
      · omega
      have := g _ r
      omega
  obtain ⟨m,h⟩ := bound
  refine ⟨m+1,?_,Nat.succ_ne_zero m⟩
  intro i d
  apply propext
  have := h _ d
  unfold oneAtATime
  omega

theorem difference : safeAt (fun x i => oneAtATime i x) positive 0 ∧
    ¬sound oneAtATime 0 positive := by
  refine ⟨(allQuestions _).mpr readable _ _,?_⟩
  intro h
  rcases (criterion _ _ _).mp h with e|e
  · exact e rfl
  exact (dual _ _ _).mp e openEnd

end Basis.Sight.Finite
