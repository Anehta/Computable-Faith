import Arche.Chain

/-!
A yes/no response to a set of active channels. No distinguished channel,
finiteness, order, or permutation symmetry is assumed. Interchange means
that applying the very same rule twice to a square table of tests does
not depend on which dimension is processed first.
-/
namespace Arche.Selection
open Chain
universe u
abbrev Rule (I : Type u) := Group I → Prop
variable {I : Type u}

def Mono (F : Rule I) := ∀ p q, Sub p q → F p → F q
def Dual (F : Rule I) := ∀ p, F (fun i => ¬p i) ↔ ¬F p
def Across (F : Rule I) (M : I → I → Prop) :=
  F (fun i => F (M i)) ↔ F (fun j => F (fun i => M i j))
def Interchange (F : Rule I) := ∀ M, Across F M
def Carries (F : Rule I) (i : I) := ∀ p, F p ↔ p i
def Point (a : I) : Rule I := fun p => p a
def Only (i : I) : Group I := fun j => j = i

structure Laws (F : Rule I) : Prop where
  mono : Mono F
  dual : Dual F
  exchange : Interchange F

variable {F : Rule I}

theorem endpoints (mono : Mono F) (dual : Dual F) : ¬F EmptyG ∧ F FullG := by
  have n : ¬F EmptyG := fun h => (dual _).mp
    (mono _ _ (fun _ e => False.elim e) h) h
  exact ⟨n,mono _ _ (fun _ _ => trivial) ((dual _).mpr n)⟩

theorem exclusive (mono : Mono F) (dual : Dual F) {A B : Group I}
    (disjoint : ∀ i, A i → ¬ B i) (yes : F A) : ¬ F B :=
  (dual B).mp (mono _ _ disjoint yes)

theorem no_split (h : Laws F) {A B : Group I}
    (a : ¬F A) (b : ¬F B) : ¬F (fun i => A i ∨ B i) := by
  intro forces
  let M : I → I → Prop := fun i j => (A i ∧ ¬A j) ∨ (¬A i ∧ B i ∧ ¬B j)
  have rows : F (fun i => F (M i)) := by
    refine h.mono _ _ ?_ forces
    intro i hi
    by_cases ia : A i
    · exact h.mono _ _ (fun _ nj => Or.inl ⟨ia,nj⟩) ((h.dual A).mpr a)
    · have ib : B i := hi.resolve_left ia
      exact h.mono _ _ (fun _ nj => Or.inr ⟨ia,ib,nj⟩) ((h.dual B).mpr b)
  have cols := (h.exchange M).mp rows
  refine exclusive h.mono h.dual ?_ forces cols
  rintro j (aj|bj) col
  · apply b
    refine h.mono _ _ ?_ col
    rintro i (⟨_,n⟩|⟨_,bi,_⟩)
    · exact False.elim (n aj)
    · exact bi
  · apply a
    refine h.mono _ _ ?_ col
    rintro i (⟨ai,_⟩|⟨_,_,n⟩)
    · exact ai
    · exact False.elim (n bj)

/-- A chain of unsuccessful groups cannot have a successful union.
If it did, the strict order of entry into the chain would produce a
table with successful rows and unsuccessful columns on the same group. -/
theorem chain_limit (h : Laws F) (G : Group I → Prop)
    (linear : Linear G) (none : ∀ p, G p → ¬F p) : ¬ F (Union G) := by
  intro wins
  let M : I → I → Prop := fun i j => ∃ p, G p ∧ p i ∧ ¬p j
  have rows : F (fun i => F (M i)) := by
    refine h.mono _ _ ?_ wins
    rintro i ⟨p,g,pi⟩
    exact h.mono _ _ (fun _ n => ⟨p,g,pi,n⟩) ((h.dual p).mpr (none p g))
  have cols := (h.exchange M).mp rows
  refine exclusive h.mono h.dual ?_ wins cols
  rintro j ⟨p,g,pj⟩ col
  apply none p g
  refine h.mono _ _ ?_ col
  rintro i ⟨q,k,qi,nq⟩
  rcases linear p q g k with pq|qp
  · exact False.elim (nq (pq j pj))
  · exact qp i qi

theorem single (h : Laws F) : ∃ i, F (Only i) := by
  apply Classical.byContradiction
  intro no
  have losing : ¬ F FullG := Chain.induction (fun p => ¬F p)
    (endpoints h.mono h.dual).1
    (fun _ x n => no_split h n (show ¬ F (Only x) from fun win => no ⟨x,win⟩))
    (chain_limit h)
  exact losing (endpoints h.mono h.dual).2

theorem individual {i : I} (m : Mono F) (d : Dual F) (win : F (Only i)) :
    Carries F i := by
  intro p
  constructor
  · intro yes
    apply Classical.byContradiction
    intro no
    exact exclusive m d (fun _ eq => (show _ = i from eq).symm ▸ no) win yes
  · intro yes
    exact m _ _ (fun j (eq : j = i) => eq.symm ▸ yes) win

theorem identity {i j : I} (a : Carries F i) (b : Carries F j) : i = j :=
  (a (Only j)).mp ((b _).mpr rfl)

theorem exactly_one (h : Laws F) : Unique (Carries F) := by
  obtain ⟨i,yes⟩ := single h
  have c := individual h.mono h.dual yes
  exact ⟨i,c,fun j cj => identity cj c⟩

theorem point_laws (i : I) : Laws (Point i) :=
  ⟨fun _ _ le => le i,fun _ => Iff.rfl,fun _ => Iff.rfl⟩

theorem as_point {i : I} (h : Carries F i) : F = Point i :=
  funext fun p => propext (h p)

/-- Strength audit. The three principles together characterize a point.
They must not be presented as evidence that a physical system satisfies them. -/
theorem characterization (F : Rule I) : Laws F ↔ Unique (Carries F) := by
  refine ⟨exactly_one,?_⟩
  rintro ⟨i,c,_⟩
  rw [as_point c]
  exact point_laws i

/-- Full symmetry and interchange conflict on genuinely distinct indices. -/
def Anonymous (F : Rule I) :=
  ∀ σ : I → I, Bij σ → ∀ p, F p ↔ F (fun x => p (σ x))

theorem no_anonymous (h : Laws F) (sym : Anonymous F) (x y : I) : x = y := by
  obtain ⟨i,c,_⟩ := exactly_one h
  have eq (j : I) : j = i := by
    obtain ⟨f,b,atI⟩ := Bare.exchange i j
    have fij : f i = i := (c (fun z => Only i (f z))).mp ((sym f b (Only i)).mp ((c _).mpr rfl))
    exact atI.symm.trans fij
  exact (eq x).trans (eq y).symm

end Arche.Selection
