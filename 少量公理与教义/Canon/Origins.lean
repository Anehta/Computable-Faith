import Canon.Source

namespace Canon.Source

inductive Term where
  | exists0 | ends | pair | unique
  deriving DecidableEq, Repr

def law (d : Domain) : Term → Prop
  | .exists0 => A0 d
  | .ends => Finishes d
  | .pair => Pairs d
  | .unique => AtMost d

def four : List Term := [.exists0,.ends,.pair,.unique]

def empty : Domain := ⟨Empty,fun _ => False,fun _ _ => False⟩
def infinite : Domain := ⟨Nat,fun _ => True,fun x y => y < x⟩
def separate : Domain := ⟨Bool,fun a => a = true,fun _ _ => False⟩
def many : Domain := ⟨Bool,fun _ => False,fun _ _ => False⟩

theorem empty_case : ¬ Result empty ∧ ∀ i, i ≠ .exists0 → law empty i := by
  refine ⟨fun h => (back _ h).1.elim (fun x : Empty => nomatch x),?_⟩
  intro i ne
  cases i with
  | exists0 => contradiction
  | ends => exact WellFounded.intro (fun x : Empty => nomatch x)
  | pair => exact fun x : Empty => nomatch x
  | unique => exact fun x : Empty => nomatch x

/-- Every pair has a common mediator. Every candidate still misses itself. -/
theorem infinite_case : ¬ Result infinite ∧ ∀ i, i ≠ .ends → law infinite i := by
  constructor
  · rintro ⟨r,f,_⟩
    exact (f r).mpr rfl trivial
  · intro i ne
    cases i with
    | exists0 => exact ⟨(0 : Nat)⟩
    | ends => contradiction
    | pair =>
      intro x y _ _
      change Nat at x y
      exact ⟨x+y+1,show x < x+y+1 by omega,show y < x+y+1 by omega⟩
    | unique => exact fun _ _ h => False.elim (h trivial)

theorem separate_case : ¬ Result separate ∧ ∀ i, i ≠ .pair → law separate i := by
  constructor
  · intro h
    obtain ⟨_,b,_⟩ := (back _ h).2.1 true true rfl rfl
    exact b
  · intro i ne
    cases i with
    | exists0 => exact ⟨false⟩
    | ends => exact WellFounded.intro fun x => Acc.intro x fun _ h => False.elim h.2
    | pair => contradiction
    | unique =>
      intro x y h k
      change x ≠ true at h
      change y ≠ true at k
      change Bool at x y
      cases x <;> cases y <;> first | rfl | contradiction

theorem many_case : ¬ Result many ∧ ∀ i, i ≠ .unique → law many i := by
  refine ⟨fun h => Bool.false_ne_true ((back _ h).2.2 false true id id),?_⟩
  intro i ne
  cases i with
  | exists0 => exact ⟨false⟩
  | ends => exact WellFounded.intro fun x => Acc.intro x fun _ h => False.elim h.1
  | pair => exact fun _ _ h => False.elim h
  | unique => contradiction

theorem enough : Enough law Result four := by
  intro d h
  exact unique d (h .exists0 (by decide)) (h .ends (by decide))
    (h .pair (by decide)) (h .unique (by decide))

theorem least (xs : List Term) : Enough law Result xs ↔ four ⊆ xs := by
  apply forced_list _ _ _ enough
  intro i _
  cases i with
  | exists0 => exact ⟨_,empty_case⟩
  | ends => exact ⟨_,infinite_case⟩
  | pair => exact ⟨_,separate_case⟩
  | unique => exact ⟨_,many_case⟩

theorem minimum (xs : List Term) (h : Enough law Result xs) :
    4 ≤ xs.length ∧ (xs.length = 4 → xs.Perm four) := by
  obtain ⟨a,b⟩ := Canon.compare (by decide : four.Nodup) ((least _).mp h)
  exact ⟨a,fun x => b (Nat.le_of_eq x)⟩

end Canon.Source
