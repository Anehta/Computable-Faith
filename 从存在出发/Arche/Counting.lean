import Arche.Bare

/-! Finite counting used by the decision procedure for pure identity.
No cardinal arithmetic or axiom about the size of the world is assumed. -/
namespace Arche.Counting
universe u
variable {X : Type u}

def Room (X : Type u) (d : Nat) :=
  ∀ (n : Nat), n < d → ∀ f : Fin n → X, ∃ x, ∀ i, f i ≠ x

theorem shrink {a b : Nat} (r : Room X b) (h : a ≤ b) : Room X a :=
  fun n hn => r n (Nat.lt_of_lt_of_le hn h)

theorem holes (m : Nat) : Room (Fin m) m := by
  intro n
  induction n generalizing m with
  | zero =>
    intro h f
    exact ⟨⟨0,h⟩,fun i => Fin.elim0 i⟩
  | succ n ih =>
    cases m with
    | zero => intro h; omega
    | succ m =>
      intro h f
      obtain ⟨swap,b,st⟩ := Bare.exchange (f 0) 0
      let k : Fin m := ⟨0,by omega⟩
      let t : Fin n → Fin (m+1) := fun i => swap (f i.succ)
      let g : Fin n → Fin m := fun i => if e : t i = 0 then k else (t i).pred e
      obtain ⟨y,missing⟩ := ih m (by omega) g
      obtain ⟨x,hit⟩ := b.2 y.succ
      refine ⟨x,?_⟩
      rw [Fin.forall_fin_succ]
      constructor
      · intro e
        exact Fin.succ_ne_zero y (hit.symm.trans ((congrArg swap e).symm.trans st))
      · intro i e
        have ty : t i = y.succ := (congrArg swap e).trans hit
        have nz : t i ≠ 0 := ty.symm ▸ Fin.succ_ne_zero y
        apply missing i
        apply Fin.succ_inj.mp
        simp only [g,dif_neg nz,Fin.succ_pred,ty]

theorem shorten {n : Nat} (f : Fin (n+1) → X) (cover : Onto f)
    {i j : Fin (n+1)} (d : i ≠ j) (same : f i = f j) :
    ∃ g : Fin n → X, Onto g := by
  obtain ⟨s,b,a⟩ := Bare.exchange 0 i
  have alt (x : X) : ∃ k, k ≠ i ∧ f k = x := by
    obtain ⟨k,rfl⟩ := cover x
    by_cases e : k = i
    · subst k; exact ⟨j,Ne.symm d,same.symm⟩
    exact ⟨k,e,rfl⟩
  refine ⟨fun q => f (s q.succ), fun x => ?_⟩
  obtain ⟨k,ne,eq⟩ := alt x
  obtain ⟨l,hl⟩ := b.2 k
  have nz : l ≠ 0 := fun z => ne (hl.symm.trans ((congrArg s z).trans a))
  exact ⟨l.pred nz,by simp only [Fin.succ_pred,hl,eq]⟩

theorem finite {n : Nat} (f : Fin n → X) (cover : Onto f) :
    ∃ k, k ≤ n ∧ ∃ g : Fin k → X, Bij g := by
  induction n with
  | zero => exact ⟨0,Nat.le_refl _,f,fun {i} => Fin.elim0 i,cover⟩
  | succ n ih =>
    by_cases one : Inj f
    · exact ⟨_,Nat.le_refl _,f,one,cover⟩
    have dup : ∃ i j, i ≠ j ∧ f i = f j := by
      apply Classical.byContradiction
      intro no
      exact one fun {i j} eq => Classical.byContradiction fun d => no ⟨i,j,d,eq⟩
    obtain ⟨i,j,ne,eq⟩ := dup
    obtain ⟨g,hg⟩ := shorten f cover ne eq
    obtain ⟨k,le,u⟩ := ih g hg
    exact ⟨k,Nat.le_succ_of_le le,u⟩

/-- Either the domain supports d distinct names, or its exact size
is smaller than d. This disjunction also holds for infinite domains. -/
theorem dichotomy (X : Type u) (d : Nat) :
    Room X d ∨ ∃ k, k < d ∧ ∃ g : Fin k → X, Bij g := by
  by_cases full : Room X d
  · exact .inl full
  right
  apply Classical.byContradiction
  intro no
  apply full
  intro n hn f
  apply Classical.byContradiction
  intro none
  have onto : Onto f := fun x => Classical.byContradiction fun miss =>
    none ⟨x,fun i hi => miss ⟨i,hi⟩⟩
  obtain ⟨k,le,g,b⟩ := finite f onto
  exact no ⟨k,Nat.lt_of_le_of_lt le hn,g,b⟩

end Arche.Counting
