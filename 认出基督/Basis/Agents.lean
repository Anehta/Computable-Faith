import Std

/-!
How much is lost by grouping every alternative mediator into one symbol?
Candidates can be an arbitrary type. Here the level n is a natural number
and serves only as an ordered test. No quantitative measure of sin is used.
-/
namespace Basis.Agents

variable {X : Type} (can : X → Nat → Prop)

def adequate (x : X) := ∀ n, can x n
def downward := ∀ x n m, n ≤ m → can x m → can x n
def enough := ∀ n, ∃ x, can x n
def bound (x : X) := ∃ n, ¬can x n
def apart (j : X) := ∃ n, ∀ x, x ≠ j → ¬can x n

theorem unbounded (j : X) (h : downward can) :
    adequate can j ↔ ∀ n, ∃ m, n ≤ m ∧ can j m :=
  ⟨fun a n => ⟨n,Nat.le_refl _,a n⟩,fun g n => by
    obtain ⟨m,le,k⟩ := g n
    exact h _ _ _ le k⟩

theorem aggregate (j : X) (s : enough can) (d : downward can) (b : apart can j) :
    adequate can j ∧ ∀ x, adequate can x → x = j := by
  obtain ⟨m,out⟩ := b
  have identify (x) (ok : can x m) : x = j :=
    Classical.byContradiction fun ne => out x ne ok
  refine ⟨?_,fun x h => identify x (h m)⟩
  intro n
  obtain ⟨x,q⟩ := s (n+m)
  have eq := identify _ (d x _ _ (by omega) q)
  exact eq ▸ d x n _ (by omega) q

theorem finite_bound (d : downward can) (xs : List X)
    (h : ∀ x ∈ xs, bound can x) : ∃ n, ∀ x ∈ xs, ¬can x n := by
  induction xs with
  | nil => exact ⟨0,by simp⟩
  | cons a l ih =>
    obtain ⟨i,k⟩ := h a (by simp)
    obtain ⟨m,out⟩ := ih fun x b => h x (List.mem_cons_of_mem _ b)
    refine ⟨i+m,?_⟩
    intro x mem able
    rcases List.mem_cons.mp mem with eq|tail
    · subst x
      exact k (d _ _ _ (by omega) able)
    · exact out x tail (d _ _ _ (by omega) able)

theorem finite (j : X) (xs : List X) (roster : ∀ x, x ∈ xs ↔ x ≠ j)
    (d : downward can) :
    apart can j ↔ ∀ x, x ≠ j → bound can x := by
  constructor
  · rintro ⟨n,h⟩ x ne
    exact ⟨n,h x ne⟩
  · intro h
    obtain ⟨m,k⟩ := finite_bound can d xs (fun x l => h x ((roster x).mp l))
    exact ⟨m,fun x ne => k x ((roster x).mpr ne)⟩

/-- Finite classes of disagreement suffice even if there are infinitely
many people. A representative need only dominate, not equal, the others. -/
def cover (j : X) (xs : List X) :=
  ∀ x, x ≠ j → ∃ y ∈ xs, ∀ n, can x n → can y n

theorem categories (j : X) (xs : List X) (d : downward can)
    (heads : ∀ y ∈ xs, bound can y) (grouping : cover can j xs) : apart can j := by
  obtain ⟨m,out⟩ := finite_bound can d xs heads
  refine ⟨m,fun x ne p => ?_⟩
  obtain ⟨y,mem,b⟩ := grouping x ne
  exact out y mem (b m p)

/-- A specified person has no capacity, while candidate n handles
exactly levels zero to n. There is always someone else. -/
def staircase : Option Nat → Nat → Prop
  | none, _ => False
  | some m, n => n ≤ m

theorem everyone_finite :
    enough staircase ∧ downward staircase ∧ (∀ x, bound staircase x) ∧
    (¬∃ x, adequate staircase x) ∧ ¬apart staircase none := by
  have s : enough staircase := fun n => ⟨some n,Nat.le_refl _⟩
  have d : downward staircase := by
    rintro (_|x) i j le h
    · exact h
    · exact Nat.le_trans le h
  have b : ∀ x, bound staircase x := by
    rintro (_|x)
    · exact ⟨0,id⟩
    · exact ⟨x+1,Nat.not_succ_le_self _⟩
  have no : ¬∃ x, adequate staircase x := by
    rintro ⟨x,a⟩
    obtain ⟨n,k⟩ := b x
    exact k (a n)
  exact ⟨s,d,b,no,fun z => no ⟨_,(aggregate _ _ s d z).1⟩⟩

/-- Even uniqueness does not restore the common cutoff. -/
def withOne : Option Nat → Nat → Prop
  | none, _ => True
  | some m, n => n ≤ m

theorem stricter :
    adequate withOne none ∧ (∀ x, adequate withOne x → x = none) ∧
    ¬apart withOne none := by
  refine ⟨fun _ => trivial,?_,?_⟩
  · rintro (_|n) h
    · rfl
    · exact (Nat.not_succ_le_self _ (h (n+1))).elim
  · rintro ⟨n,h⟩
    exact h (some n) (by simp) (Nat.le_refl _)

theorem finiteRoster (s : enough can) (d : downward can) (xs : List X)
    (all : ∀ x, x ∈ xs) : ∃ x, adequate can x := by
  apply Classical.byContradiction
  intro bad
  have every (x) (_ : x ∈ xs) : bound can x := by
    apply Classical.byContradiction
    intro no
    exact bad ⟨x,fun n => Classical.byContradiction (fun q => no ⟨n,q⟩)⟩
  obtain ⟨m,nobody⟩ := finite_bound can d xs every
  obtain ⟨y,qualified⟩ := s m
  exact nobody y (all y) qualified

end Basis.Agents
