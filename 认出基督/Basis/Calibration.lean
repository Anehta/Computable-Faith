import Basis.OffTopic

/-! Three challenge cases. The third is a constructed transmission
error. This is a logical stress test, not an assertion that such an
event is recorded in Luke. "Office" is used as a false test claim,
not as an assertion about a named historical office. -/
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

namespace Calibration

inductive Probe where
  | birth | pretence | alteration
  deriving DecidableEq

def account : Report Unit where
  Speech := Probe
  first := .birth
  repeated := .birth
  term _ := "通报"
  about _ := ()
  found := ()
  eighth := ()
  meaning s _ := if s = .birth then .birth else .office
  heard s := (if s = .birth then .birth else .office,())
  entrusted _ := (.birth,())
  occurs _ := True
  commissioned s := s ≠ .pretence
  rejects c := c.1 ≠ .birth
  office _ := False
  born _ := True

def noLabel : Unit → Prop := fun _ => False

theorem fair : sincere account ∧ clear noLabel account := by
  refine ⟨fun _ _ _ z => z rfl,?_⟩
  rintro ⟨a,b⟩ n d
  change a = .birth at d
  subst a
  exact n trivial

theorem check :
    actual noLabel account (account.heard Probe.birth) ∧
    ¬actual noLabel account (account.heard Probe.pretence) ∧
    ¬actual noLabel account (account.heard Probe.alteration) ∧
    account.commissioned Probe.alteration ∧
    ¬account.commissioned Probe.pretence ∧
    actual noLabel account (account.entrusted Probe.alteration) :=
  ⟨trivial,id,id,(by decide : Probe.alteration ≠ Probe.pretence),fun n => n rfl,trivial⟩

theorem tooBroad :
    ¬(∀ s, account.occurs s → actual noLabel account (account.heard s)) ∧
    ¬(∀ s, account.occurs s → account.commissioned s →
      actual noLabel account (account.heard s)) ∧
    ¬(∀ s, account.occurs s → account.heard s = account.entrusted s) :=
  ⟨fun h => h Probe.pretence trivial,
    fun h => h Probe.alteration trivial check.2.2.2.1,
    fun h => Kind.noConfusion (congrArg Prod.fst (h Probe.alteration trivial))⟩

def safe (s : Probe) :=
  account.occurs s ∧ account.commissioned s ∧ account.heard s = account.entrusted s

theorem test : (∀ s, safe s ↔ s = .birth) ∧
    (∀ s, safe s → actual noLabel account (account.heard s)) := by
  constructor
  · intro s
    cases s <;> simp [safe,account]
  · rintro s ⟨p,a,t⟩
    rw [t]; exact separate _ _ fair.1 fair.2 _ p a

theorem stillOpen (k q) :
    ∃ (r : Report X) (p : X → Prop), let w := addChecks account noLabel r p
    (civil w).a.Full ∧ (named w ↔ q) ∧ ¬marked w k ∧ ∀ i, i ≠ k → marked w i :=
  carry _ _ fair.1 fair.2 k q

end Calibration
end Basis.Bethlehem
