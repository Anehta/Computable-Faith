import Logos.Ground
import Logos.Freedom

/-!
Operational surrogates and their exact prices. Distinguishability is an
information property. It is not consciousness. Feasible power is indexed
by a common domain of outcomes, not by arbitrary contradictory formulae.
-/
namespace Logos.Attributes
open Origin Capacity Information

variable {E W Obs X : Type}

def AllQuestions (signal : W → Obs) :=
  ∀ fact : W → Prop, Factors signal fact

theorem all_answers_iff (signal : W → Obs) :
    AllQuestions signal ↔ ∀ x y, signal x = signal y → x = y := by
  constructor
  · intro h x y same
    have a : (x = x) = (y = x) :=
      constant_on_fibers (h (fun z => z = x)) same
    exact Eq.symm (Eq.mp a rfl)
  · intro inj fact
    apply (identifiable_iff signal fact False).mpr
    exact fun _ _ equal => congrArg fact (inj _ _ equal)

/-- Other observers jointly separate worlds. The root contains their
information only if observation explicitly factors through the root. -/
theorem all_answers_at_source (o : Order E) {r : E} (root : Root o r)
    (observe : E → W → Obs)
    (joint : ∀ x y, (∀ e, observe e x = observe e y) → x = y)
    (upstream : ∀ e f, o.before e f → Factors (observe e) (observe f)) :
    AllQuestions (observe r) := by
  apply (all_answers_iff _).mpr
  intro x y same
  exact joint x y (fun e => constant_on_fibers (upstream _ _ (root e)) same)

theorem root_not_automatically_informed :
    ∃ observe : Nat → Bool → Bool,
      (∀ x y, (∀ e, observe e x = observe e y) → x = y) ∧
      Root naturals 0 ∧ ¬ AllQuestions (observe 0) := by
  let o : Nat → Bool → Bool := fun n w => if n = 0 then false else w
  refine ⟨o, fun _ _ h => h 1, Nat.zero_le, ?_⟩
  intro h
  exact Bool.noConfusion ((all_answers_iff _).mp h false true rfl)

def AllAchievable (possible able : X → Prop) :=
  ∀ target, Feasible possible target → Feasible able target

theorem all_outcomes_iff (possible able : X → Prop) :
    AllAchievable possible able ↔ ∀ x, possible x → able x := all_goals _ _

theorem power_at_source (o : Order E) {r : E} (root : Root o r)
    (can : E → X → Prop) (possible : X → Prop)
    (witnessed : ∀ x, possible x → ∃ e, can e x)
    (upstream : ∀ e f, o.before e f → ∀ x, can f x → can e x) :
    AllAchievable possible (can r) := by
  apply (all_outcomes_iff _ _).mpr
  intro x hx
  obtain ⟨e,g⟩ := witnessed x hx
  exact upstream _ _ (root e) x g

theorem impossible_target (possible : X → Prop) (p : X → Prop) :
    ¬ Feasible possible (fun x => p x ∧ ¬ p x) := fun ⟨_,_,h,k⟩ => k h

theorem power_not_automatic :
    ∃ can : Nat → Bool → Prop, (∀ x, ∃ e, can e x) ∧
      Root naturals 0 ∧ ¬ AllAchievable (fun _ => True) (can 0) := by
  refine ⟨fun n _ => n = 1, fun _ => ⟨1,rfl⟩,Nat.zero_le,?_⟩
  intro power
  have bad : 0 = 1 := (all_outcomes_iff _ _).mp power false True.intro
  contradiction

/-- Even an unrestricted ability set and full state information leave
the will undetermined. The norm is fixed, not changed between models. -/
theorem knowledge_power_do_not_fix_choice :
    AllQuestions (id : Bool → Bool) ∧
    AllAchievable (fun _ : Bool => True) (fun _ => True) ∧
    ∃ (law : Bool → Prop) (first second : Bool → Bool),
      (∀ w, law (first w)) ∧ (∀ w, ¬ law (second w)) := by
  exact ⟨fun q => ⟨q,fun _ => rfl⟩, fun _ h => h,
    fun b => b = true, fun _ => true, fun _ => false, fun _ => rfl, fun _ => by change ¬ false = true; decide⟩

/-- Mandating every possible target at once is inconsistent even on a
two-outcome domain, despite each individual target being attainable. -/
theorem distributive_gap :
    (∀ goal : Bool → Prop, (∃ x, goal x) → ∃ action, goal (id action)) ∧
    ¬ (∃ action : Bool, ∀ goal : Bool → Prop, (∃ x, goal x) → goal (id action)) := by
  refine ⟨fun _ h => h, ?_⟩
  rintro ⟨a,h⟩
  have e : a = false := h (fun x => x = false) ⟨false,rfl⟩
  have f : a = true := h (fun x => x = true) ⟨true,rfl⟩
  exact Bool.noConfusion (e.symm.trans f)

end Logos.Attributes
