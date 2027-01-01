import Logos.Origin
import Logos.Subject

/-!
The original question: when can equal concern for a person tomorrow extend
to persons elsewhere? A reachability criterion, and a model where it fails.
-/
namespace Logos.Continuity

universe u v
variable {X : Type u} {V : Type v}

/-- An allowed identification need not be invertible. We take the
undirected closure only when equal status is propagated in BOTH directions. -/
def Related (r : X → X → Prop) (x y : X) := r x y ∨ r y x
def Component (r : X → X → Prop) := Walk (Related r)
def Preserved (r : X → X → Prop) (f : X → V) := ∀ i j, r i j → f i = f j

variable {r : X → X → Prop} {x y : X}

theorem through_chain (f : X → V) (stable : Preserved r f) (path : Component r x y) :
    f x = f y := by
  apply Walk.transport (P := fun j => f x = f j) path rfl
  intro i j eq edge
  rcases edge with e|e
  · exact eq.trans (stable i j e)
  · exact eq.trans (stable j i e).symm

theorem membership_preserved (r : X → X → Prop) (x : X) :
    Preserved r (fun y => Component r x y) := by
  intro i j e
  exact propext ⟨fun p => Walk.step p (Or.inl e), fun p => Walk.step p (Or.inr e)⟩

/-- Converse via the indicator of x's own component. No metric, probability,
numerical valuation or bound on the number of agents is needed. -/
theorem criterion (r : X → X → Prop) (x y : X) :
    (∀ f : X → Prop, Preserved r f → (f x ↔ f y)) ↔ Component r x y := by
  constructor
  · intro h
    exact (h _ (membership_preserved r x)).mp Walk.stay
  · intro path f h
    rw [through_chain f h path]

/-- In a directed order with common past, statuses which are actually
preserved across all such dependencies cannot distinguish any two events. -/
theorem from_common_past (o : Origin.Order X) (shared : Origin.Common o)
    (f : X → V) (h : Preserved o.before f) (i j : X) : f i = f j := by
  obtain ⟨p, a, b⟩ := shared i j
  exact (h _ _ a).symm.trans (h _ _ b)

def Event (I : Type u) := Nat × I
def Tomorrow {I : Type u} (x y : Event I) := y.1 = x.1+1 ∧ y.2 = x.2

/-- Time can run indefinitely along two perfectly symmetric tracks while
a status depending on lineage remains invariant. -/
theorem time_not_space (i : Bool) :
    Preserved (Tomorrow (I := Bool)) (fun x => x.2 = i) ∧
    ¬ Component (Tomorrow (I := Bool)) (0,i) (0,!i) := by
  have k : Preserved (Tomorrow (I := Bool)) (fun x => x.2 = i) := by
    intro a b e
    exact congrArg (fun z => z = i) e.2.symm
  refine ⟨k,fun p => ?_⟩
  have contra : (!i) = i := ((criterion _ _ _).mpr p _ k).mp rfl
  cases i <;> contradiction

variable {I : Type u}

/-- A fixed observer evaluates a property of the beneficiary. Preservation
over time and along an independently specified horizontal relation may be
tested separately. -/
theorem across_space_and_time (f : Event I → V) (g : I → I → Prop)
    (time : Preserved Tomorrow f)
    (bridge : ∀ i j, g i j → ∃ t, f (t,i) = f (t,j))
    {i j : I} (path : Component g i j) (m n : Nat) :
    f (m,i) = f (n,j) := by
  have constant (a : I) (k : Nat) : f (0,a) = f (k,a) := by
    induction k with
    | zero => rfl
    | succ k ih => exact ih.trans (time (k,a) (k+1,a) ⟨rfl,rfl⟩)
  have stable : Preserved g (fun z => f (0,z)) := by
    intro a b p
    obtain ⟨t,h⟩ := bridge a b p
    exact (constant a t).trans (h.trans (constant b t).symm)
  exact (constant i m).symm.trans ((through_chain _ stable path).trans (constant j n))

/-- Common ancestry gives siblings equal standing for a parent, but does
not force children to inherit the parent's ranking. -/
theorem common_parent_gap :
    (∃ L : Subject.Node → Subject.Node → Nat,
      Subject.Preserves L Subject.exchange ∧ L .parent .left = L .parent .right ∧
      L .left .left ≠ L .left .right) :=
  ⟨Subject.allot, Subject.fork_example.1, Subject.fork_example.2.1, Subject.fork_example.2.2.2⟩

/-- A recipient-neutral projection is a real modelling choice. Collapsing
each person to a record works precisely if the relevant feature descends. -/
theorem representation {Y : Type} (forget : X → Y) (care : X → Nat) :
    Information.Factors forget care ↔
      ∀ i j, forget i = forget j → care i = care j :=
  Information.identifiable_iff _ _ 0

end Logos.Continuity
