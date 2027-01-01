import Logos.Structure

/-!
The unpointed world, the position of an observer, and the dynamics that an
observer runs have different types. Isomorphic machines need not be one token.
-/
namespace Logos.Subject

universe u v
variable {X : Type u} {V : Type v}

structure Machine (M Input Act : Type) where
  step : M → Input → Act → M

def Trace {M I A : Type} (m : Machine M I A) (s : M) : List (I × A) → M
  | [] => s
  | (i, a) :: xs => Trace m (m.step s i a) xs

theorem same_dynamics {M N I A : Type} (m : Machine M I A) (n : Machine N I A)
    (f : M → N) (preserve : ∀ s i a, f (m.step s i a) = n.step (f s) i a)
    (s : M) (xs : List (I × A)) : f (Trace m s xs) = Trace n (f s) xs := by
  induction xs generalizing s with
  | nil => rfl
  | cons ia xs ih => simp only [Trace, ih, preserve]

structure Pointed (X : Type u) where
  here : X

def view (p : Pointed X) := p.here

theorem equivalent_copies_distinct :
    ∃ a b : Pointed Bool, view a ≠ view b ∧
      ∀ (s : Bool) (xs : List (Bool × Bool)),
      Trace ⟨fun d i k => Bool.xor d (Bool.xor i k)⟩ s xs =
        Trace ⟨fun d k i => Bool.xor d (Bool.xor i k)⟩ s xs := by
  refine ⟨⟨false⟩, ⟨true⟩, by decide, fun s xs => ?_⟩
  apply same_dynamics _ _ id
  intros d i k
  cases i <;> cases k <;> rfl

theorem no_unpointed_choice (σ : X → X) (moves : ∀ x, σ x ≠ x) :
    ¬ ∃ chosen, σ chosen = chosen := by
  rintro ⟨x, h⟩
  exact moves x h

theorem no_natural_selector :
    ¬ ∃ choose : Unit → Bool, ∀ w, choose w = !(choose w) := by
  rintro ⟨c, h⟩
  exact no_unpointed_choice Bool.not (by intro b; cases b <;> decide) ⟨c (), (h ()).symm⟩

theorem split_not_identity {p a b : X} (ne : a ≠ b) : ¬ (p = a ∧ p = b) :=
  fun h => ne (h.1.symm.trans h.2)

def Involutive (σ : X → X) := ∀ x, σ (σ x) = x

theorem cancel {σ : X → X} (inv : Involutive σ) {x y : X} (h : σ x = σ y) : x = y :=
  (inv x).symm.trans ((congrArg σ h).trans (inv y))

def Preserves (L : X → X → V) (σ : X → X) :=
  ∀ x y, L (σ x) (σ y) = L x y

def Anonymous (L : X → X → V) := ∀ σ, Involutive σ → Preserves L σ

theorem branch_equality {L : X → X → V} {σ : X → X} {p a b : X}
    (inv : Preserves L σ) (fix : σ p = p) (swap : σ a = b) :
    L p a = L p b := by
  have h := inv p a
  rw [fix, swap] at h
  exact h.symm

theorem fixed_observer_not_its_neighbor {σ : X → X} (inv : Involutive σ)
    {p a : X} (fix : σ p = p) (diff : a ≠ p) : σ a ≠ p :=
  fun e => diff (cancel inv (e.trans fix.symm))

section Pairs
variable [DecidableEq X]

def swap (a b x : X) := if x = a then b else if x = b then a else x

theorem swap_left (a b : X) : swap a b a = b := by simp [swap]

theorem swap_right (a b : X) : swap a b b = a := by
  by_cases e : b = a
  · simp [e, swap]
  · simp [e, swap]

theorem swap_fixes {a b x : X} (e : x ≠ a) (f : x ≠ b) :
    swap a b x = x := by simp [swap, e, f]

theorem swap_twice (a b : X) : Involutive (swap a b) := by
  intro x
  by_cases e : x = a
  · rw [e, swap_left, swap_right]
  by_cases f : x = b
  · rw [f, swap_right, swap_left]
  rw [swap_fixes e f, swap_fixes e f]

def twoLevels (own other : V) (i j : X) := if i = j then own else other

theorem levels_anonymous (own other : V) : Anonymous (twoLevels (X := X) own other) := by
  intro σ h i j
  have e : σ i = σ j ↔ i = j := ⟨cancel h, congrArg σ⟩
  simp only [twoLevels, e]

/-- Exact two-orbit classification on any inhabited set with a distinct pair. -/
theorem classification (L : X → X → V) {p q : X} (pq : p ≠ q) :
    Anonymous L ↔ L = twoLevels (L p p) (L p q) := by
  constructor
  · intro h
    funext x y
    have move := h (swap x p) (swap_twice _ _) x y
    rw [swap_left] at move
    by_cases xy : x = y
    · subst y
      rw [swap_left] at move
      simpa [twoLevels] using move.symm
    · have diff : p ≠ swap x p y := fun hy =>
        xy (cancel (swap_twice x p) ((swap_left x p).trans hy))
      have second := h (swap (swap x p y) q) (swap_twice _ _) p (swap x p y)
      rw [swap_fixes diff pq, swap_left] at second
      simp only [twoLevels, if_neg xy]
      exact move.symm.trans second.symm
  · intro e
    rw [e]
    exact levels_anonymous _ _

theorem selfish_is_anonymous :
    ∃ L : Bool → Bool → Nat, Anonymous L ∧ ∀ i, L i i = 1 ∧ L i (!i) = 0 := by
  refine ⟨twoLevels 1 0, levels_anonymous _ _, ?_⟩
  intro i
  cases i <;> decide

/-- One identification of two distinct tokens destroys the diagonal exception
if the same pairwise score is required to survive that identification. -/
theorem single_identification {L : X → X → V} (sym : Anonymous L)
    {a b : X} (diff : a ≠ b) (f : X → X) (merge : f a = f b)
    (stable : Preserves L f) : ∀ i j, L i j = L i i := by
  have eq : L a a = L a b := by rw [← stable a a, ← stable a b, merge]
  have e := (classification L diff).mp sym
  intro i j
  calc
    L i j = twoLevels (L a a) (L a b) i j := congrFun (congrFun e i) j
    _ = twoLevels (L a a) (L a b) i i := by simp [twoLevels, eq]
    _ = L i i := (congrFun (congrFun e i) i).symm

end Pairs

/-- Equality before and self-preference after branching can coexist. -/
inductive Node where | parent | left | right deriving DecidableEq

def exchange : Node → Node
  | .parent => .parent
  | .left => .right
  | .right => .left

def allot (i j : Node) : Nat :=
  if i = .parent then (if j = .parent then 0 else 1)
  else if i = j then 2 else 0

theorem fork_example : Preserves allot exchange ∧
    allot .parent .left = allot .parent .right ∧
    allot .parent .left + allot .parent .right = 2 ∧
    allot .left .left ≠ allot .left .right := by
  refine ⟨?_, by decide, by decide, by decide⟩
  intro x y
  cases x <;> cases y <;> decide

end Logos.Subject
