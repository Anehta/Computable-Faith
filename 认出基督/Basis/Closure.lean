import Basis.AllRows

/-! Positive consequences, mixed true/false questions, and the precise
minimum if we are allowed to assume only entire answers. -/
namespace Basis.Spectrum
open Variant Canon.Free
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000

def gain (s : Item → Prop) (i : Item) := s i ∨
  (i = .t05 ∧ s .t06 ∧ s .t13) ∨
  (i = .t09 ∧ s .t04 ∧ (s .t01 ∨ s .t08) ∧ (s .t05 ∨ s .t13))

theorem includeGiven (s : Item → Prop) (i) (h : s i) : gain s i := .inl h

theorem closed (s : Item → Prop) : compatible (gain s) := by
  constructor
  · intro h a
    exact .inr (.inl ⟨rfl,by simpa [gain] using h,by simpa [gain] using a⟩)
  · intro c f g
    refine .inr (.inr ⟨rfl,by simpa [gain] using c,by simpa [gain] using f,?_⟩)
    rcases g with (yes|⟨_,_,k⟩|⟨eq,_⟩)|a
    · exact .inl yes
    · exact .inr k
    · cases eq
    · exact .inr (by simpa [gain] using a)

def contains (s p : Item → Prop) := ∀ i, s i → p i

theorem least (s p : Item → Prop) (c : compatible p) (a : contains s p) :
    contains (gain s) p := by
  rintro i (si|⟨rfl,x,y⟩|⟨rfl,e,u,v⟩)
  · exact a i si
  · exact c.1 (a _ x) (a _ y)
  · exact c.2 (a _ e) (u.imp (a _) (a _)) (v.imp (a _) (a _))

theorem requirements (s : Item → Prop) (i) :
    (∀ a : Data, contains s a.goal → a.goal i) ↔ gain s i := by
  obtain ⟨a,e⟩ := (image _).mpr (closed s)
  constructor
  · intro h
    rw [← e]
    exact h _ (e.symm ▸ (show contains s (gain s) from includeGiven _))
  · exact fun y v k => least _ _ (necessary v) k i y

/-- Negative answers can be recorded too. -/
theorem possible (yes no : Item → Prop) :
    (∃ a : Data, contains yes a.goal ∧ ∀ i, no i → ¬a.goal i) ↔
      ∀ i, no i → ¬gain yes i := by
  constructor
  · rintro ⟨v,s,n⟩ i t h
    exact n i t ((requirements _ _).mpr h v s)
  · intro h
    obtain ⟨a,e⟩ := (image _).mpr (closed yes)
    refine ⟨a,?_⟩
    rw [e]
    exact ⟨includeGiven _,h⟩

theorem old_entails (i) :
    (∀ a : Data, contains (· ∈ old) a.goal → a.goal i) ↔ i ∈ old ∨ i = .t05 := by
  rw [requirements]
  cases i <;> unfold gain <;> decide

theorem sharp : ∃ a : Data, ∀ i, a.goal i ↔ i ∈ old ∨ i = .t05 := by
  obtain ⟨a,e⟩ := (image _).mpr (closed (· ∈ old))
  refine ⟨a,fun i => ?_⟩
  rw [e,← requirements,old_entails]

def single (i : Item) := ∀ a : Data, (∀ j, j ≠ i → a.goal j) → a.goal i

theorem only_two (i) : single i ↔ i = .t05 ∨ i = .t09 := by
  rw [show single i ↔ gain (· ≠ i) i from requirements _ _]
  cases i <;> unfold gain <;> decide

def core29 := items.filter (fun i => decide (i ≠ .t05 ∧ i ≠ .t09))
def enough (xs : List Item) := ∀ a : Data, contains (· ∈ xs) a.goal → a.Full

theorem mem29 (i) : i ∈ core29 ↔ i ≠ .t05 ∧ i ≠ .t09 := by
  simp [core29,inventory.2.2]

theorem full (xs) : enough xs ↔ core29 ⊆ xs := by
  constructor
  · intro h i m
    apply Classical.byContradiction
    intro no
    have yes : single i := fun a w => h a (fun j e => w j (fun eq => no (eq ▸ e))) i
    exact ((only_two i).mp yes).elim ((mem29 _).mp m).1 ((mem29 _).mp m).2
  · intro sub a h i
    apply (requirements (· ∈ core29) _).mpr _ a (fun _ u => h _ (sub u))
    cases i <;> unfold gain <;> simp [mem29]

theorem count29 :
    core29.length = 29 ∧ enough core29 ∧
      ∀ xs, enough xs → 29 ≤ xs.length ∧ (xs.length ≤ 29 → xs.Perm core29) := by
  refine ⟨rfl,(full _).mpr (fun _ m => m),?_⟩
  intro xs ok
  exact Canon.compare (inventory.1.filter _) ((full _).mp ok)

end Basis.Spectrum
