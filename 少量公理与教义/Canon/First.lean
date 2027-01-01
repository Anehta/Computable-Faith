import Canon.Origins

namespace Canon.Source

/-- Once a first witness is available, even the global NoSelf condition
is redundant for this particular result. It can be dropped as well. -/
theorem stripped (d : Domain) (real : A0 d) (first : First d)
    (pair : Pairs d) (mono : AtMost d) : Result d := by
  have free (x) (u : AllWorks d x) : ¬ d.made x := by
    intro made
    obtain ⟨y,h,f⟩ := first ⟨x,made⟩
    exact f x (u y h) made
  obtain ⟨r,u⟩ := from_pairs d real first pair mono
  have rFree := free r u
  exact ⟨r,fun x => ⟨fun h => mono x r h rFree,fun e => e.symm ▸ rFree⟩,
    fun x => ⟨fun h => mono x r (free x h) rFree,fun e => e.symm ▸ u⟩⟩

def weak (d : Domain) : Term → Prop
  | .ends => First d
  | other => law d other

theorem at_most (d : Domain) (i : Term) (h : law d i) : weak d i := by
  cases i <;> first | exact h | exact first_work d h

theorem least_weak (xs : List Term) : Enough weak Result xs ↔ four ⊆ xs := by
  constructor
  · intro ok
    exact (least xs).mp (fun d h => ok d (fun i hi => at_most d i (h i hi)))
  · intro inc d h
    exact stripped d (h .exists0 (inc (by decide))) (h .ends (inc (by decide)))
      (h .pair (inc (by decide))) (h .unique (inc (by decide)))

/-- Even with no self-creation, the first-work condition can suffice
in a domain with an infinite chain among *other* objects. -/
def long : Domain := ⟨Nat,(0 < ·),fun x y => x = 0 ∨ (2 ≤ y ∧ y < x)⟩

theorem genuinely_weaker : A0 long ∧ First long ∧ Pairs long ∧ AtMost long ∧
    NoSelf long ∧ ¬ Finishes long := by
  have yes (n : Nat) : long.via (0:Nat) n := Or.inl rfl
  refine ⟨⟨(0:Nat)⟩,?_,fun _ _ _ _ => ⟨(0:Nat),yes _,yes _⟩,?_,?_,?_⟩
  · intro _
    refine ⟨(1:Nat),Nat.zero_lt_succ _,?_⟩
    intro z via made
    change Nat at z
    change z = 0 ∨ (2 ≤ 1 ∧ 1 < z) at via
    change 0 < z at made
    omega
  · intro x y a b
    change Nat at x y
    change ¬ 0 < x at a
    change ¬ 0 < y at b
    change (x : Nat) = y
    omega
  · intro x m e
    change Nat at x
    change 0 < x at m
    change x = 0 ∨ (2 ≤ x ∧ x < x) at e
    omega
  · intro wf
    have impossible (n : Nat) : 2 ≤ n → False := by
      apply WellFounded.induction (C:=fun z : Nat => 2 ≤ z → False) wf n
      intro k ih lo
      change Nat at k
      exact ih (k+1) ⟨show 0 < k by omega,Or.inr ⟨lo,Nat.lt_succ_self _⟩⟩ (by omega)
    exact impossible 2 (Nat.le_refl _)

/-- A source for each object separately is too weak if 'via' only
means an immediate relation. Every positive integer has a predecessor. -/
def chain : Domain := ⟨Nat,(0 < ·),fun x y => x+1 = y⟩

theorem separately : A0 chain ∧ Finishes chain ∧ AtMost chain ∧
    (∀ x, chain.made x → ∃ y, chain.via y x) ∧ ¬ Result chain := by
  refine ⟨⟨(0:Nat)⟩,?_,?_,?_,?_⟩
  · have sub : Subrelation (Prior chain) (fun x y : Nat => x < y) := by
      intro x y h
      change Nat at x y
      have hh : x+1 = y := h.2
      omega
    exact Subrelation.wf sub Nat.lt_wfRel.wf
  · intro x y a b
    change Nat at x y
    change ¬ 0 < x at a
    change ¬ 0 < y at b
    change (x:Nat) = y
    omega
  · intro x a
    change Nat at x
    change 0 < x at a
    exact ⟨x-1,show x-1+1 = x by omega⟩
  · intro h
    obtain ⟨x,a,b⟩ := (back _ h).2.1 (1:Nat) (2:Nat) (Nat.zero_lt_succ _) (Nat.zero_lt_succ _)
    exact (by decide : (1:Nat) ≠ 2) (a.symm.trans b)

end Canon.Source
