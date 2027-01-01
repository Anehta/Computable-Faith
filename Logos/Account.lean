import Logos.Clean
import Logos.Fidelity
import Logos.Consequence
import Logos.Foreknowledge

/-!
Join the repaired text theory, generative algebra, source model, mission,
a separately constrained transmission network, and the two-stage decision.
All theological, informational and normative bridges remain hypotheses.
In particular no premise here says that the historical witnesses form
the two disjoint abstract paths of the example.
-/
namespace Logos.Account
open Logic Joint Witness Support Synthesis Discipleship Finite Veil Fidelity

universe u v
variable {S : Type u} {R : Type v}

def Historical (r : Record S R) (x : Meaning) :=
  Accepts Repair.test allLaws x ∧ Fits r (Risen x)

theorem reliability_price (r : Record S R) :
    ((∃ x, Historical r x) ∧ ∀ x, Historical r x → Risen x) ↔ Confirms r := by
  have rule : ∀ x, Historical r x ↔ Consequence.WithReports withheld r x :=
    fun x => and_congr_left (fun _ => Contexts.test_iff x)
  simp only [rule]
  exact Consequence.alternative _

theorem identical_background :
    ∃ x y, Accepts Repair.test allLaws x ∧ Accepts Repair.test allLaws y ∧ Evidence x ∧
      Evidence y ∧ Risen x ∧ ¬ Risen y ∧ ∀ i, i ≠ 0 → x i = y i := by
  simp only [Contexts.test_iff]
  exact Event.all_other_atoms

variable {E P W N I H : Type}
variable (b : Expression.Basis E P W) (c : Derivation.Calling (Expression.source b) N)
variable {x : Meaning} (history : History (Derivation.mission c) x)

def Result (r : Roster I) (d : Nat) (step : I → I → Prop)
    (p : I → Nat) (later : I → I → Nat) :=
  One (Derivation.being (Expression.source b)) ∧
  Relational (Derivation.being (Expression.source b)) ∧
  OneMediator (Derivation.mission c) ∧ Incarnate (Derivation.mission c) ∧
  Paschal history ∧ Acknowledged x ∧ ¬ localMeaning bM08 x 2 ∧
  total r.nodes p = r.nodes.length * d ∧ (∀ j, p j = d) ∧
  ∀ i j, Required (Start (Acknowledged x) i) step j ∧ later i j = d

/-- The prior plan maximizes the individual's own prospective payoffs
under all concave evaluations. After disclosure, each holder maximizes
what they keep, subject to a protected minimum for each beneficiary reached
by the commitment. Without the latter bridge equal allocation can fail. -/
theorem integrated {source : Record S R} (reports : Historical source x)
    (limit : ¬ Explains source source.says)
    (receive : Received x) {r : Roster I} {d : Nat} (pos : 0 < d)
    {channel : H → I → Nat} (seen : Covered channel)
    {p : I → Nat} (early : Stands r channel (r.nodes.length * d) p)
    {step : I → I → Prop} (paths : ∀ i j, Walk step i j)
    {later : I → I → Nat} (after : ∀ i, Best r p i (protects (Acknowledged x) step i) (later i)) :
    Result b c history r d step p later := by
  obtain ⟨one,three,_⟩ := Expression.from_generator b
  obtain ⟨med,both⟩ := mediator_and_incarnation (Derivation.mission c)
  have admissible := (Contexts.test_iff _).mp reports.1
  have event := (event_iff history).mpr (forces reports.2 limit)
  have same := ((signal seen pos).mp early).2
  have each (i j) : protects (Acknowledged x) step i j :=
    (reach_of_command _ _ admissible receive step i j).mpr (paths i j)
  have totalled : total r.nodes p = r.nodes.length * d := by
    rw [show p = fun _ => d from funext same,total_const]
  refine ⟨one,three,med,both,event,recognized _ _ admissible receive,
    only_reciprocity_fails _ _ admissible,totalled,same,?_⟩
  intro i j
  have fixed : later i = p := (stands_iff (after i)).mpr (fun a _ _ => each i a)
  exact ⟨each i j,by rw [fixed,same]⟩

def path (_ _ : Bool) := True

theorem example_run :
    Result Expression.exampleBasis Realization.call (Realization.historyOf (mask affirm))
      pair 1 path (fun _ => 1) (fun _ _ => 1) := by
  have evidence : Historical distinct (mask affirm) := by
    refine ⟨all_accepted _,?_⟩
    rw [propext (iff_true_intro same_witnesses.2.2.1)]
    exact distinct_case.1.1
  have cover : Covered (fun _ : Unit => fun _ : Bool => 1) := fun _ => ⟨(),Nat.zero_lt_succ 0⟩
  have early : Stands pair (fun _ : Unit => fun _ => 1) (pair.nodes.length * 1)
      (fun _ => 1) := (signal cover (by decide)).mpr ⟨fun _ _ _ => rfl,fun _ => rfl⟩
  have paths (i j) : Walk path i j := .step .stay trivial
  apply integrated _ _ _ evidence ((exact_price _).mp distinct_case.1).2
    Realization.activated (by decide) cover early paths
  intro i
  apply (best_original _ _ _ _).mpr
  exact fun j _ _ => (reach_of_command _ _ joint_model Realization.activated path i j).mpr (paths i j)

end Logos.Account
