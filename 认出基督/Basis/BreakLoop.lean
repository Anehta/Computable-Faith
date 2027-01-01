import Basis.Engine

/-!
Delete a proposed answer completely. Derive all the remaining evidence
without using it. Only now is a final step to that answer licensed.
-/
namespace Basis.Evidence

variable (g : Network) (target : Fact)

inductive Before : Fact → Prop
  | step (c : Clause) (eligible : c ∈ laws ∨ g c)
      (outside : c.2 ≠ target) (noUse : target ∉ c.1)
      (parents : ∀ i ∈ c.1, Before i) : Before c.2

theorem sound_before (i) (h : Before g target i) : Derives g i ∧ i ≠ target := by
  induction h with
  | step c ok n _ _ ih => exact ⟨.step c ok (fun _ m => (ih _ m).1),n⟩

def finalStep (c : Clause) :=
  (c ∈ laws ∨ g c) ∧ c.2 = target ∧ target ∉ c.1 ∧ ∀ i ∈ c.1, Before g target i

theorem unassisted :
    (∀ t, admits g t → meaning t target) ↔ ∃ c, finalStep g target c := by
  rw [exact]
  constructor
  · intro d
    apply Classical.byContradiction
    intro no
    have before (i) (h : Derives g i) : Before g target i := by
      induction h with
      | step c ok _ ih =>
        have m : target ∉ c.1 := fun u => (sound_before _ _ _ (ih _ u)).2 rfl
        exact .step c ok (fun e => no ⟨_,ok,e,m,ih⟩) m ih
    exact (sound_before _ _ _ (before _ d)).2 rfl
  · rintro ⟨c,a,e,_,b⟩
    exact e ▸ Derives.step c a (fun i m => (sound_before _ _ _ (b i m)).1)

theorem price_of_word :
    (∀ t, admits g t → meaning t .bare) ↔
    ∃ c, g c ∧ c.2 = .bare ∧ Fact.bare ∉ c.1 ∧ ∀ i ∈ c.1, Before g .bare i := by
  rw [unassisted]
  constructor
  · rintro ⟨c,h|h,e,q,r⟩
    · have n : ∀ j ∈ laws, j.2 ≠ Fact.bare := by decide
      exact (n _ h e).elim
    · exact ⟨c,h,e,q,r⟩
  · rintro ⟨c,a,b,d,e⟩
    exact ⟨c,.inr a,b,d,e⟩

/-- An explicit structural cut. Head and body may share many names
across clauses. No seed enters this set and every entrance is blocked by an earlier gap. -/
def blocked (closed : Fact → Prop) :=
  ∀ c : Clause, (c ∈ laws ∨ g c) → closed c.2 → ∃ i ∈ c.1, closed i

theorem cut : (∃ t, admits g t ∧ ¬meaning t target) ↔
    ∃ closed, closed target ∧ blocked g closed := by
  constructor
  · rintro ⟨t,h,m⟩
    refine ⟨fun i => ¬meaning t i,m,?_⟩
    intro c e n
    apply Classical.byContradiction
    intro no
    have q := e.elim (checked t c) (h c)
    exact n (q (fun i z => Classical.byContradiction (fun u => no ⟨i,z,u⟩)))
  · rintro ⟨closed,m,h⟩
    have r (i) (a : Derives g i) : ¬closed i := by
      induction a with
      | step c ok _ ih =>
        intro t
        obtain ⟨item,j,p⟩ := h c ok t
        exact ih _ j p
    obtain ⟨t,a,e⟩ := standard g
    exact ⟨t,a,fun u => r _ ((e _).mp u) m⟩

/-- Exactly the set left unproved by the finite procedure is the
largest such cut. Each rule concluding a missing fact has at least one
missing predecessor. -/
theorem report (rs : Run.Table) :
    let rest := fun i => i ∉ Run.output rs
    blocked (Run.rulesOf rs) rest ∧ ∀ c, blocked (Run.rulesOf rs) c → ∀ i, c i → rest i := by
  refine ⟨?_,?_⟩
  · intro c h n
    apply Classical.byContradiction
    intro no
    exact n (Run.complete _ _ (.step c h (fun j a => Run.sound _ _
      (Classical.byContradiction (fun bad => no ⟨j,a,bad⟩)))))
  · intro c h i b u
    obtain ⟨t,a,e⟩ := (cut _ _).mpr ⟨c,b,h⟩
    exact e ((Run.exact _ _).mpr u t a)

end Basis.Evidence
