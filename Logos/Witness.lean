import Logos.Finite

/-!
A reliability model for reports. A report follows a chain of human or
material stages. A discrepancy at its end calls for at least one error on
that chain. Reliability of a particular named witness is never assumed.
Permitted patterns of error are substantive external assumptions.
-/
namespace Logos.Witness

universe u v
variable {S : Type u} {R : Type v}

structure Record (S : Type u) (R : Type v) where
  path : R → S → Prop
  says : R → Prop
  allowed : (S → Prop) → Prop

def Hit (r : Record S R) (bad : S → Prop) (i : R) :=
  ∃ s, r.path i s ∧ bad s

def Fits (r : Record S R) (event : Prop) :=
  ∃ bad, r.allowed bad ∧ ∀ i, ¬ (r.says i ↔ event) → Hit r bad i

def Explains (r : Record S R) (group : R → Prop) :=
  ∃ bad, r.allowed bad ∧ ∀ i, group i → Hit r bad i

def Confirms (r : Record S R) := Fits r True ∧ ¬ Fits r False
def Refutes (r : Record S R) := Fits r False ∧ ¬ Fits r True
def Undecided (r : Record S R) := Fits r True ∧ Fits r False
def Conflict (r : Record S R) := ¬ Fits r True ∧ ¬ Fits r False

variable (r : Record S R)

theorem when_true : Fits r True ↔ Explains r (fun i => ¬ r.says i) := by
  unfold Fits Explains; simp

theorem when_false : Fits r False ↔ Explains r r.says := by
  classical
  unfold Fits Explains; simp

theorem exact_price :
    Confirms r ↔ Explains r (fun i => ¬ r.says i) ∧ ¬ Explains r r.says := by
  rw [Confirms,when_true,when_false]

theorem exhaustive : Confirms r ∨ Refutes r ∨ Undecided r ∨ Conflict r := by
  by_cases t : Fits r True <;> by_cases f : Fits r False <;>
    simp [Confirms,Refutes,Undecided,Conflict,t,f]

variable {r}

theorem forces {P : Prop} (ok : Fits r P) (no : ¬ Explains r r.says) : P := by
  apply Classical.byContradiction
  intro opposite
  rw [propext (iff_false_intro opposite)] at ok
  exact no ((when_false r).mp ok)

/-- If every report has the same upstream stage, and an error there
is admissible, repetitions alone never force either answer. -/
theorem common_origin {s : S} (shared : ∀ i, r.path i s)
    (allowed : r.allowed (fun z => z = s)) : Undecided r := by
  have possible (q : Prop) : Fits r q :=
    ⟨_,allowed,fun i _ => ⟨s,shared i,rfl⟩⟩
  exact ⟨possible _,possible _⟩

/-- This concerns causal overlap, not stochastic independence. -/
def Disjoint (r : Record S R) (xs : List R) :=
  xs.Pairwise (fun a b => ∀ s, r.path a s → r.path b s → False)

def Budget (r : Record S R) (k : Nat) :=
  ∀ bad, r.allowed bad → ∃ xs : List S, xs.length ≤ k ∧ ∀ s, bad s → s ∈ xs

/-- Each disjoint route that must be explained consumes a different
entry of the finite error budget, even if that list has duplicates. -/
theorem length_bound (xs : List R) (separate : Disjoint r xs) (ys : List S)
    (all : ∀ i ∈ xs, ∃ s ∈ ys, r.path i s) : xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨b,inY,path⟩ := all x (List.Mem.head _)
    obtain ⟨l,t,e⟩ := List.append_of_mem inY
    subst ys
    obtain ⟨far,rest⟩ := List.pairwise_cons.mp separate
    have covered : ∀ i ∈ xs, ∃ s ∈ l++t, r.path i s := by
      intro i hi
      obtain ⟨s,ins,h⟩ := all i (.tail _ hi)
      refine ⟨s,?_,h⟩
      rcases List.mem_append.mp ins with a|a
      · exact List.mem_append_left _ a
      · rcases List.mem_cons.mp a with rfl|tail
        · exact False.elim (far _ hi _ path h)
        · exact List.mem_append_right _ tail
    have bound := ih rest _ covered
    simp only [List.length_append,List.length_cons] at bound ⊢
    omega

theorem protection {k : Nat} (bound : Budget r k) (xs : List R)
    (disjoint : Disjoint r xs) (say : ∀ i ∈ xs, r.says i) (many : k < xs.length) :
    ¬ Explains r r.says := by
  rintro ⟨bad,ok,hit⟩
  obtain ⟨ys,size,cover⟩ := bound bad ok
  apply Nat.not_le_of_lt many
  refine Nat.le_trans (length_bound xs disjoint ys ?_) size
  intro i hi
  obtain ⟨s,p,b⟩ := hit _ (say i hi)
  exact ⟨s,cover _ b,p⟩

theorem many_reports {P : Prop} {k : Nat} (ok : Fits r P) (bound : Budget r k)
    (xs : List R) (disjoint : Disjoint r xs) (say : ∀ i ∈ xs, r.says i)
    (many : k < xs.length) : P :=
  forces ok (protection bound xs disjoint say many)

theorem unanimous {k : Nat} (possible : ∃ bad, r.allowed bad) (bound : Budget r k)
    (xs : List R) (disjoint : Disjoint r xs) (say : ∀ i, r.says i)
    (many : k < xs.length) : Confirms r := by
  obtain ⟨bad,h⟩ := possible
  exact (exact_price r).mpr
    ⟨⟨bad,h,fun i n => False.elim (n (say i))⟩,protection bound xs disjoint (fun i _ => say i) many⟩

/-- Two positive reports. Which report is in error is not known. -/
def atMostOne (bad : Bool → Prop) := ∀ i j, bad i → bad j → i = j
def distinct : Record Bool Bool := ⟨Eq,fun _ => True,atMostOne⟩
def copied : Record Bool Bool := ⟨fun _ s => s = false,fun _ => True,atMostOne⟩

theorem distinct_case : Confirms distinct ∧
    (∀ i, ∃ bad, distinct.allowed bad ∧ Hit distinct bad i) := by
  constructor
  · refine unanimous (k := 1) ⟨fun _ => False,fun _ _ h => h.elim⟩ ?_
      [false,true] ?_ (fun _ => True.intro) (by decide)
    · intro bad ok
      by_cases h : ∃ i, bad i
      · obtain ⟨i,b⟩ := h
        exact ⟨[i],Nat.le_refl _,fun j bj => List.mem_singleton.mpr (ok j i bj b)⟩
      · exact ⟨[],by decide,fun i b => False.elim (h ⟨i,b⟩)⟩
    · simp [Disjoint,distinct]
  · intro i
    exact ⟨fun z => z=i,fun _ _ x y => x.trans y.symm,i,rfl,rfl⟩

theorem same_words : distinct.says = copied.says ∧ distinct.allowed = copied.allowed ∧
    Confirms distinct ∧ Undecided copied :=
  ⟨rfl,rfl,distinct_case.1, common_origin (s := false) (fun _ => rfl)
    (fun _ _ x y => x.trans y.symm)⟩

def clash : Record Unit Bool :=
  ⟨fun _ _ => True,fun i => i = true,fun bad => ∀ i, ¬ bad i⟩

theorem both_blocked : Conflict clash := by
  constructor
  · rw [when_true]
    rintro ⟨bad,h,b⟩
    obtain ⟨s,_,ok⟩ := b false Bool.false_ne_true
    exact h s ok
  · rw [when_false]
    rintro ⟨bad,h,b⟩
    obtain ⟨s,_,ok⟩ := b true rfl
    exact h s ok

/-- Three routes use the three two-element subsets of a three-element set.
With one possible error this suffices even though every two routes meet. -/
def triangle : Record (Fin 3) (Fin 3) :=
  ⟨(· ≠ ·),fun _ => True,fun bad => ∀ i j, bad i → bad j → i = j⟩

theorem overlapping_routes :
    Confirms triangle ∧ (∀ i j, ∃ s, triangle.path i s ∧ triangle.path j s) := by
  constructor
  · apply (exact_price _).mpr
    refine ⟨⟨fun _ => False,fun _ _ h => h.elim,fun _ h => (h True.intro).elim⟩,?_⟩
    rintro ⟨bad,unique,h⟩
    obtain ⟨s,_,e⟩ := h 0 True.intro
    obtain ⟨t,ne,f⟩ := h s True.intro
    exact ne (unique _ _ e f)
  · change ∀ i j : Fin 3, ∃ s : Fin 3, i ≠ s ∧ j ≠ s
    intro i j
    by_cases a : i ≠ 0 ∧ j ≠ 0
    · exact ⟨0,a⟩
    by_cases b : i ≠ 1 ∧ j ≠ 1
    · exact ⟨1,b⟩
    exact ⟨2,by omega⟩

end Logos.Witness
