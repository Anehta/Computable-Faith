import Logos.Response

/-!
The 31 conclusions and the choice problem share the structure, history
and valuation. The passage from acknowledgement to an enforceable pledge
is a modelling assumption in Fidelity.protects, not a rule of logic.
In particular taking the 31 conclusions to be true does not force a human
agent to receive, acknowledge or honour an injunction.
-/
namespace Logos.Union
open Articles Creed Requirements Joint Finite Fidelity Veil Discipleship

variable {I H : Type} {m : Interpretation} {r : Roster I} {d : Nat}
variable {channel : H → I → Nat} {step : I → I → Prop} {p : I → Nat}

def JointPlan (m : Interpretation) (r : Roster I) (channel : H → I → Nat)
    (d : Nat) (step : I → I → Prop) (p : I → Nat) :=
  Target m ∧ Durable r channel (r.nodes.length * d) (Acknowledged m.q.v) step p

theorem exact_test {a z : I} (two : a ≠ z) (seen : Covered channel) (pos : 0 < d) :
    JointPlan m r channel d step p ↔
    Checks m ∧ Uninformative channel ∧ (∀ i, p i = d) ∧ Acknowledged m.q.v ∧
      (∀ i j, Walk step i j) := by
  rw [JointPlan,criterion,survival seen pos two]

theorem after_receiving {a z : I} (two : a ≠ z) (seen : Covered channel)
    (pos : 0 < d) (receive : Received m.q.v) :
    JointPlan m r channel d step p ↔
    Checks m ∧ Uninformative channel ∧ (∀ i, p i = d) ∧ (∀ i j, Walk step i j) := by
  rw [exact_test two seen pos]
  refine ⟨fun ⟨h,u,x,_,paths⟩ => ⟨h,u,x,paths⟩,?_⟩
  rintro ⟨h,u,x,paths⟩
  exact ⟨h,u,x,recognized _ _ ((Contexts.test_iff _).mp h.observed.1) receive,paths⟩

/-- Neither the rising date nor a separate History is supplied as input.
The history used in Account.Result is constructed from the weaker Story. -/
theorem integrated (tests : Checks m) (receive : Received m.q.v) (pos : 0 < d)
    (seen : Covered channel) (early : Stands r channel (r.nodes.length * d) p)
    (paths : ∀ i j, Walk step i j) {later : I → I → Nat}
    (after : ∀ i, Best r p i (protects (Acknowledged m.q.v) step i) (later i)) :
    Target m ∧ JointPlan m r channel d step p ∧
    Account.Result m.q.b m.q.c (asHistory m.days tests.rest tests.deadline) r d step p later := by
  have t := sufficient _ tests
  have overall := Account.integrated m.q.b m.q.c
    (asHistory m.days tests.rest tests.deadline) tests.observed tests.credible receive
    pos seen early paths after
  refine ⟨t,⟨t,early,?_⟩,overall⟩
  intro i
  apply (best_original _ _ _ _).mpr
  intro j _ _
  exact (reach_of_command _ _ ((Contexts.test_iff _).mp t.1.1) receive step i j).mpr (paths i j)

/-- One cup in two portions, two possible holders, no signal favouring either. -/
def share (_ : Bool) := 1
def veil (_ : Unit) (_ : Bool) := 1
def Together (m : Interpretation) :=
  JointPlan m pair veil 1 Account.path share

theorem seen : Covered veil := fun _ => ⟨(),Nat.zero_lt_succ 0⟩
theorem early : Stands pair veil (pair.nodes.length * 1) share :=
  (signal seen (by decide : 0 < 1)).mpr ⟨fun _ _ _ => rfl,fun _ => rfl⟩
theorem paths (i j : Bool) : Walk Account.path i j := .step .stay trivial

theorem cup (m : Interpretation) :
    Together m ↔ Target m ∧ Acknowledged m.q.v := by
  rw [Together,exact_test Bool.false_ne_true seen (by decide),← criterion]
  exact ⟨fun h => ⟨h.1,h.2.2.2.1⟩,fun ⟨h,a⟩ => ⟨h,fun _ _ _ => rfl,fun _ => rfl,a,paths⟩⟩

theorem run (h : Target m) (receive : Received m.q.v) :
    Together m ∧ ∃ story : Synthesis.History m.q.work m.q.v,
      story.lives = m.q.h.lives ∧ story.death = m.q.died ∧ story.morning = m.days.visit ∧
      Account.Result m.q.b m.q.c story pair 1 Account.path share (fun _ => share) := by
  have t := necessary _ h
  have same : Together m := (cup _).mpr
    ⟨h,recognized _ _ ((Contexts.test_iff _).mp h.1.1) receive⟩
  have x := integrated t receive (by decide : 0 < 1) seen early paths
    (later := fun _ => share) same.2.2
  exact ⟨x.2.1,asHistory m.days t.rest t.deadline,rfl,rfl,rfl,x.2.2⟩

def Later (m : Interpretation) (i : Bool) :=
  Best pair share i (protects (Acknowledged m.q.v) Account.path i)

theorem distribution (m : Interpretation) (i : Bool) {x : Bool → Nat} (best : Later m i x) :
    (Acknowledged m.q.v → x i = 1 ∧ x (!i) = 1) ∧
    (¬ Acknowledged m.q.v → x i = 2 ∧ x (!i) = 0) := by
  constructor
  · intro ack
    have fixed : x = share := (stands_iff best).mpr fun j _ _ =>
      (from_one _ _ _ _).mpr ⟨ack,paths i j⟩
    rw [fixed]
    exact ⟨rfl,rfl⟩
  · intro no
    have diff : (!i) ≠ i := by cases i <;> decide
    have unprotected : ¬ protects (Acknowledged m.q.v) Account.path i (!i) :=
      fun g => no ((from_one _ _ _ _).mp g).1
    have lost : x (!i) = 0 := by
      rw [unique best,others _ _ _ diff,if_neg unprotected]
    have sum := best.1.1
    refine ⟨?_,lost⟩
    cases i <;> simp [pair,total,share] at sum lost <;> omega

theorem models {w : Survey.Answers} (ok : Survey.Constraints enabled w) (a b c : Prop) :
    (∃ m, Target m ∧ Conforms m ∧ Survey.Named w m.q.v ∧ Response.Row m.q.v a b c ∧
      (Together m ↔ c)) ↔ (a → b) ∧ (b → c) := by
  constructor
  · rintro ⟨m,_,f,nm,h,_⟩
    exact (Response.rows ok a b c).mp ⟨_,f.2.1,nm,h⟩
  · intro allow
    obtain ⟨v,main,nm,h⟩ := (Response.rows ok a b c).mpr allow
    obtain ⟨m,rfl,t,f⟩ := Extension.lifted main
    exact ⟨m,t,f,nm,h,(cup m).trans ((and_iff_right t).trans h.2.2)⟩

end Logos.Union
