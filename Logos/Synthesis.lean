import Logos.Attributes
import Logos.Christology
import Logos.GoldenRule
import Logos.Continuity
import Logos.Sharing
import Logos.Grace
import Logos.Integration
import Logos.Tensor

/-!
A single typed interpretation joining dependence, world-indexed existence,
persons, nature, mediation and a narrated event. The structures store the
extra assumptions explicitly. Actual numerical witness models are in Model.
-/
namespace Logos.Synthesis
open Communion Origin Christology Joint

variable {E P W N : Type}

/-- E classifies bearers of existence, P the personal distinctions in the
divine life. A person is not identified by equality in E. -/
structure Being (E P W : Type) where
  order : Order E
  positive : Modal.Positives E
  package : Modal.Package positive
  link : ∀ x, positive (fun z => order.before z x)
  real : W → E → Prop
  here : W
  domain : ∀ x, real here x
  reason : Ground.Reason order real here
  essence : P → E
  shares : ∀ p, Modal.Perfect positive (essence p)
  love : P → P → Prop
  communion : Shared love (fun _ => True)
  role : P → Profile
  distinct : Separates role

def One (u : Being E P W) :=
  ExactlyOne (fun e => Root u.order e ∧ Ground.Necessary u.real e ∧
    Modal.Perfect u.positive e ∧ ∀ p, u.essence p = e)

def Relational (u : Being E P W) :=
  Three P ∧ (∀ k, ExactlyOne (fun p => u.role p = k)) ∧ OpenLove u.love

theorem one_and_three (u : Being E P W) : One u ∧ Relational u := by
  obtain ⟨e,h,unique⟩ := Ground.common_bearer u.package u.link u.domain u.reason
  obtain ⟨three,profiles⟩ := from_relations u.communion u.role u.distinct
  have all : ∀ p, u.essence p = e := by
    intro p
    have perf := u.shares p
    have root := (Modal.root_bridge u.package u.order).mp u.link _ perf
    have ind : Ground.Independent u.order (u.essence p) :=
      fun _ step => no_earlier u.order root step
    exact unique _ ⟨perf,root,Ground.necessary_if_independent u.reason (u.domain _) ind⟩
  exact ⟨⟨e,⟨h.2.1,h.2.2,h.1,all⟩,fun _ t => unique _ ⟨t.2.2.1,t.1,t.2.1⟩⟩,
    three, profiles, full_from_sharing u.communion u.role u.distinct⟩

/-- The other direction of the identification bridge is strong: this
package already forces a common past and a finite past cone. -/
theorem induced_ground_conditions (u : Being E P W) :
    Common u.order ∧ FinitePast u.order := by
  obtain ⟨e,he,_⟩ := (one_and_three u).1
  exact (exact_price u.order).mp ⟨e,he.1,fun z hz => u.order.anti (hz e) (he.1 z)⟩

/-- Option P includes an ordinary candidate (none) in addition to the
personal distinctions (some p). It is a class representative, not a census
of all human beings. -/
structure Mission (u : Being E P W) (N : Type) where
  life : Incarnation P N
  names : ∀ p, life.son p ↔ u.role p = .begotten
  pool : Finite.Roster (Option P)
  repair : Mediator.Theory (Option P)
  divineOnly : ∀ x, repair.divine x → ∃ p, x = some p
  humanAmongDivine : ∀ p, repair.human (some p) → life.son p
  downward : ∀ p m n, m ≤ n → Mediator.Repairs repair p n → Mediator.Repairs repair p m
  offered : ∀ n, ∃ p, Mediator.Repairs repair p n

variable {u : Being E P W}

def OneMediator (m : Mission u N) :=
  Mediator.Universal m.repair (some m.life.jesus) ∧
    ExactlyOne (Mediator.Universal m.repair)

def Incarnate (m : Mission u N) :=
  m.life.word = m.life.jesus ∧ u.role m.life.jesus = .begotten ∧
  m.life.divine ≠ m.life.human ∧
  ∀ t, m.life.conception ≤ t →
    (∀ n, m.life.bears m.life.jesus n t ↔ n = m.life.divine ∨ n = m.life.human) ∧
    ExactlyOne (fun p => m.life.son p ∧ m.life.bears p m.life.divine t ∧
      m.life.bears p m.life.human t)

theorem mediator_and_incarnation (m : Mission u N) : OneMediator m ∧ Incarnate m := by
  constructor
  · apply Mediator.identify m.repair m.pool _ m.downward m.offered
    intro x human divine
    obtain ⟨p,rfl⟩ := m.divineOnly x divine
    have title := m.humanAmongDivine p human
    exact congrArg some (unique_reference m.life.oneSon title m.life.jesusIsSon)
  · exact ⟨same_person m.life,(m.names _).mp m.life.jesusIsSon,not_confused m.life,
      fun t le => ⟨(two_natures m.life t le).2,undivided_subject m.life t le⟩⟩

/-- Before a truth condition on the reports is added, an interpretation can
contain real death, an empty tomb report and testimony without fixing rising. -/
structure History (m : Mission u N) (v : Logic.Meaning) where
  lives : P → N → Nat → Prop
  death : Nat
  morning : Nat
  first : m.life.conception ≤ death
  thirdDay : morning = death + 2
  mortal : ¬ lives m.life.jesus m.life.human death
  eternal : ∀ t, lives m.life.word m.life.divine t
  interpretation : Risen v ↔ lives m.life.jesus m.life.human morning
  enduring : lives m.life.jesus m.life.human morning →
    ∀ t, morning ≤ t → lives m.life.jesus m.life.human t

variable {m : Mission u N} {v : Logic.Meaning}

def event (h : History m v) (r : Risen v) : Passion m.life where
  lives := h.lives
  death := h.death
  rising := h.morning
  bornFirst := h.first
  later := by rw [h.thirdDay]; omega
  trulyDead := h.mortal
  immortal := h.eternal
  raised := h.interpretation.mp r
  final := h.enduring (h.interpretation.mp r)

def Paschal (h : History m v) :=
  (h.lives m.life.jesus m.life.divine h.death ∧
   ¬ h.lives m.life.jesus m.life.human h.death) ∧
  h.death < h.morning ∧ ∀ t, h.morning ≤ t →
    m.life.bears m.life.jesus m.life.human t ∧ h.lives m.life.jesus m.life.human t

theorem event_iff (h : History m v) : Paschal h ↔ Risen v := by
  constructor
  · intro pass
    exact h.interpretation.mpr (pass.2.2 _ (Nat.le_refl _)).2
  · intro r
    let pas := event h r
    have respects := two_respects pas
    refine ⟨⟨respects.1, h.mortal⟩,pas.later,fun t le => ?_⟩
    have after : m.life.conception ≤ t :=
      Nat.le_trans h.first (Nat.le_trans (Nat.le_of_lt pas.later) le)
    exact ⟨m.life.persists t after m.life.assumed,pas.final _ le⟩

/-- The connected theorem. The last conjunct is the only one using the
gate on the historical evidence. The fields of Being and Mission remain
explicit assumptions, even when the kernel reports no custom axioms. -/
theorem confession (h : History m v) (s : Switches) (records : Compatible s v)
    (bridge : enabledSome s) :
    One u ∧ Relational u ∧ OneMediator m ∧ Incarnate m ∧ Paschal h := by
  obtain ⟨one,three⟩ := one_and_three u
  obtain ⟨med,word⟩ := mediator_and_incarnation m
  exact ⟨one,three,med,word,(event_iff h).mpr (four_routes records bridge)⟩

end Logos.Synthesis
