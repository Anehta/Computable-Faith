import Logos.Testimony
import Logos.Mediator

/-!
Models of grace, fruit, forgiveness and accountability. They keep
the causal question separate from a correlation in a narrative.
Financial settlement is one analogy, not a definition of sin.
-/
namespace Logos.Grace

/-- In this one analogy, exact settlement allows payment by the obliged
person or by a freely contributing other. -/
def Settled (owed own given : Nat) := own + given = owed

theorem gift_size (owed own : Nat) (short : own ≤ owed) :
    ExactlyOne (fun given => Settled owed own given) := by
  refine ⟨owed-own, by unfold Settled; omega, ?_⟩
  intro x hx
  unfold Settled at hx
  omega

theorem costly_mercy (owed own given : Nat) (short : own < owed)
    (paid : Settled owed own given) : 0 < given ∧ ¬ Settled owed own 0 := by
  unfold Settled at *
  omega

/-- Remission is another institutional rule. It supplies a counterexample
to an unconditional necessity claim about one particular account of atonement. -/
def Released (owed own given : Nat) (waived : Bool) :=
  Settled owed own given ∨ waived = true

theorem alternative_release :
    Released 1 0 0 true ∧ ¬ Settled 1 0 0 := by
  unfold Released Settled
  decide

/-- Same observable data can have different causal explanations. -/
inductive Mechanism where | fruit | prerequisite deriving DecidableEq

structure Outcome where
  reconciled : Bool
  acts : Bool
  deriving DecidableEq

def evaluate (m : Mechanism) (gift faith : Bool) (intervention : Option Bool) : Outcome :=
  let response := gift && faith
  let work := intervention.getD response
  let received := match m with
    | .fruit => response
    | .prerequisite => response && work
  ⟨received,work⟩

theorem same_observations (gift faith : Bool) :
    evaluate .fruit gift faith none = evaluate .prerequisite gift faith none := by
  cases gift <;> cases faith <;> decide

theorem causal_difference :
    (evaluate .fruit true true (some false)).reconciled = true ∧
    (evaluate .prerequisite true true (some false)).reconciled = false := by decide

theorem observing_is_not_intervening :
    ¬ Information.Factors
      (fun m => fun g f => evaluate m g f none)
      (fun m => (evaluate m true true (some false)).reconciled) := by
  apply Information.no_decision_from_same_observation (x := .fruit) (y := .prerequisite)
  · exact funext (fun g => funext (same_observations g))
  · decide

theorem fruit_not_price (g f : Bool) :
    ((evaluate .fruit g f none).reconciled = true → (evaluate .fruit g f none).acts = true) ∧
    (∀ a b, (evaluate .fruit g f (some a)).reconciled =
      (evaluate .fruit g f (some b)).reconciled) ∧
    (evaluate .fruit false f (some true)).reconciled = false :=
  ⟨fun h => h, fun _ _ => rfl,rfl⟩

/-- No upper ceiling follows from a large numeral alone. Renewal is a
different assumption. It concerns eligibility for mercy, not trust. -/
structure Renewal (S Status : Type) where
  start : S
  nextRepentantCase : S → S
  standing : S → Status
  mercy : S → Prop
  first : mercy start
  reset : ∀ s, mercy s → standing (nextRepentantCase s) = standing start
  relevant : ∀ s t, standing s = standing t → (mercy s ↔ mercy t)

variable {S Status : Type} (m : Renewal S Status)

def stage : Nat → S
  | 0 => m.start
  | n+1 => m.nextRepentantCase (stage n)

theorem without_quota (n : Nat) : m.mercy (stage m n) := by
  induction n with
  | zero => exact m.first
  | succ n ih => exact (m.relevant _ _ (m.reset _ ih)).mpr m.first

theorem no_last_case (k : Nat) : ∃ n, k < n ∧ m.mercy (stage m n) :=
  ⟨k+1, Nat.lt_succ_self _, without_quota m _⟩

def patient : Renewal Nat Unit where
  start := 0
  nextRepentantCase := Nat.succ
  standing _ := ()
  mercy _ := True
  first := True.intro
  reset _ _ := rfl
  relevant _ _ _ := Iff.rfl

theorem mercy_does_not_erase_history (n : Nat) :
    patient.mercy (stage patient n) ∧ stage patient n = n := by
  refine ⟨without_quota _ _,?_⟩
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg Nat.succ ih

theorem forgive_with_boundary :
    ∃ trust : Nat → Prop, trust 0 ∧ patient.mercy (stage patient 1) ∧ ¬ trust 1 :=
  ⟨fun n => n = 0, rfl, True.intro,by decide⟩

theorem arbitrary_quota (k : Nat) :
    ∃ bounded unbounded : Nat → Prop, (∀ n, n ≤ k → bounded n ∧ unbounded n) ∧
      ¬ bounded (k+1) ∧ (∀ n, unbounded n) :=
  ⟨fun n => n ≤ k,fun _ => True,fun _ h => ⟨h,True.intro⟩,by omega,fun _ => True.intro⟩

/-- Visibility and intention: a visible act whose aim is not applause can
both point beyond the actor and avoid the prohibited motive. -/
structure Act where
  seen : Bool
  applauseIsAim : Bool
  honorsFather : Bool

def Light (a : Act) := a.seen = true ∧ a.honorsFather = true
def Sincere (a : Act) := a.applauseIsAim = false

theorem public_good_private_motive :
    ∃ a, Light a ∧ Sincere a :=
  ⟨⟨true,false,true⟩,⟨rfl,rfl⟩,rfl⟩

theorem outward_action_not_enough :
    ¬ Information.Factors (fun a : Act => (a.seen,a.honorsFather)) Sincere := by
  intro h
  have eq := Information.constant_on_fibers h
    (x := ⟨true,false,true⟩) (y := ⟨true,true,true⟩) rfl
  have absurd : true = false := Eq.mp eq rfl
  exact Bool.noConfusion absurd

/-- Truthful quotation does not make its inner proposition true. -/
inductive Speaker where | teacher | deceiver deriving DecidableEq

def Says (who : Speaker) (claim : Prop) := match who with
  | .teacher => claim
  | .deceiver => ¬ claim

theorem faithful_report_of_opposites :
    Says .teacher True ∧ Says .deceiver (¬ True) ∧ ¬ (True ∧ ¬ True) :=
  ⟨True.intro,fun h => h True.intro,fun h => h.2 h.1⟩

end Logos.Grace
