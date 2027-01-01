import Basis.Variations

/-! A rule has a finite collection of parents. The extra "borrow" rule
also needs the very answer under investigation. We allow branching, loops
of any length, mixtures of clean and borrowed reasons, and alternative
proofs. A reason may have no parents, which explicitly costs a root. -/
namespace Basis.Support
open Thrones

inductive Input where
  | role (i : Link)
  | date (j : Duration.Item)
  deriving Repr, DecidableEq

def atIssue (q : Study) : Input → Prop
  | .role i => read q.m i
  | .date j => Duration.ask (date q) j

theorem valid (q : Study) (h : ∀ k, atIssue q k) : answer q :=
  finish _ ⟨fun i _ => h (.role i),fun j _ => h (.date j)⟩

noncomputable section
open Classical

variable (s : Input → Prop)
def bit (i : Link) := if s (.role i) then 0 else 1
def code : Label → Nat
  | .anointed => 0
  | .zion => bit s .king
  | .scepter => bit s .king + bit s .office
  | .invited => bit s .king + bit s .office + bit s .speaker
  | .exalted => bit s .king + bit s .office + bit s .speaker + bit s .seat

theorem paid (i : Link) : bit s i = 0 ↔ s (.role i) := by
  unfold bit
  split <;> simp_all

theorem edge (j : Link) : read (code s) j ↔ s (.role j) := by
  rw [← paid s j]
  cases j <;> simp only [Thrones.read,code] <;> omega

theorem joins : code s .anointed = code s .exalted ↔ ∀ i, s (.role i) := by
  constructor
  · intro h i
    rw [← paid s i]
    simp only [code] at h
    cases i <;> omega
  · intro h
    exact names _ (fun i _ => (edge s i).mpr (h i))

abbrev flags (i : Duration.Item) := s (.date i)

abbrev study : Study where
  R := Nat
  m := code s
  X := Variations.X
  x := Variations.x
  died := (Variations.caseOf (flags s)).died
  raised := 3
  ascends := (Variations.caseOf (flags s)).ascends
  honored := (Variations.caseOf (flags s)).honored
  alive := (Variations.caseOf (flags s)).alive
  roll r := if r = code s .exalted then (Variations.caseOf (flags s)).seat
    else fun _ => none

theorem calendar : date (study s) = Variations.caseOf (flags s) := by
  simp only [date,study,↓reduceIte]

theorem pattern (i : Input) : atIssue (study s) i ↔ s i := by
  cases i with
  | role j => exact edge s j
  | date j => simp only [atIssue,calendar,Variations.pattern,flags]

theorem response : answer (study s) ↔ ∀ i, s i := by
  constructor
  · intro h
    have e : code s .anointed = code s .exalted := by
      obtain ⟨n,k⟩ := h.1
      have this := k _ (Nat.le_refl n)
      apply Classical.byContradiction
      intro no
      simp [study,no] at this
    intro i
    cases i with
    | role j => exact (joins s).mp e j
    | date j =>
      have ok : Warrant.tenure (date (study s)).seat (date (study s)).x := by
        have g := h.1
        change Warrant.tenure ((study s).roll (code s .anointed)) _ at g
        rw [e] at g
        exact g
      rw [calendar] at ok
      exact (Variations.late _).mp ok j
  · exact fun f => valid _ (fun k => (pattern s _).mpr (f k))

end

structure Network where
  rule : List Input → Input → Prop
  borrow : List Input → Input → Prop

/-- A finite tree all of whose leaves are independent inputs. -/
inductive Founded (g : Network) : Input → Prop
  | step (k : Input) (premises : List Input) (ok : g.rule premises k)
      (parents : ∀ i ∈ premises, Founded g i) : Founded g k

def honored (g : Network) (q : Study) :=
  ∀ p k, (g.rule p k ∨ (g.borrow p k ∧ answer q)) →
    (∀ i ∈ p, atIssue q i) → atIssue q k

theorem useTree (g : Network) (q : Study) (ok : honored g q)
    (i : Input) (tree : Founded g i) : atIssue q i := by
  induction tree with
  | step k p r _ ih => exact ok p k (.inl r) ih

/-- Necessity is not an informal drawing of an acyclic graph. A missing
grounded input yields a countermodel of all asserted inferences. -/
theorem exact (g : Network) :
    (∀ q, honored g q → answer q) ↔ ∀ i, Founded g i := by
  constructor
  · intro h i
    apply Classical.byContradiction
    intro no
    have validModel : honored g (study (Founded g)) := by
      intro p k r parents
      apply (pattern _ k).mpr
      rcases r with rule|loan
      · exact .step k p rule (fun j m => (pattern _ j).mp (parents j m))
      · exact (no ((response _).mp loan.2 i)).elim
    exact no ((response _).mp (h _ validModel) i)
  · exact fun h q a => valid _ (fun i => useTree g q a i (h i))

def trust (roots : Input → Prop) : Network where
  rule p i := p = [] ∧ roots i
  borrow _ _ := True

theorem independent (roots : Input → Prop) :
    (∀ q, honored (trust roots) q → answer q) ↔ ∀ i, roots i := by
  rw [exact]
  constructor
  · intro h i
    cases h i with
    | step _ _ r _ => exact r.2
  · exact fun h k => .step k [] ⟨rfl,h k⟩ (by simp)

theorem dependence (k : Input) :
    ¬(∀ q, honored (trust (· ≠ k)) q → answer q) :=
  fun g => (independent _).mp g k rfl

end Basis.Support
