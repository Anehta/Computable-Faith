import Basis.LimitedLine

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

def required : Seal.Choice := fun p => p ≠ .honest ∧ p ≠ .recognize
def claims (v c) := Seal.evidence v Seal.allR required c
variable (v : Venue) (c : Seal.Case) (r : Register (Jordan.C c.1))
abbrev approved := accepts r c.1.a.r c.1.a.h.christ

theorem seals (g : claims v c) : issued c.1.a.r (.finalKing,x c.1) := by
  have a : ∀ i ∈ Seal.act, required i := by unfold required; decide
  have t : ∀ i ∈ Seal.scope, required i := by unfold required; decide
  have h := speech (x c.1) (named c.1) c.1.d v (fun _ m => g.1 _ m trivial)
  exact ⟨(by decide : Kind.finalKing ≠ Kind.birth),Seal.message c.1 c.2 v h (fun i m => g.2 i (a i m))
    (fun i m => g.2 i (t i m)) (g.2 .fidelity ⟨by decide,by decide⟩)⟩

theorem appointment (g : claims v c) (t : approved c r instrument) :
    deed r (.finalKing,x c.1) :=
  making _ _ _ t _ (seals _ _ g)

theorem christ (g : claims v c) (t : approved c r steps) :
    Seal.holdsHere c :=
  valid _ _ _ t _ (seals _ _ g)

theorem onlyThis (g : claims v c) (i : r.Node)
    (t : chain r i (.finalKing,x c.1))
    (u : test r c.1.a.r c.1.a.h.christ .effect) : Seal.holdsHere c :=
  confined _ _ _ _ i ⟨seals _ _ g,t⟩ u

def otherActs :=
  ∀ n, proper r n → label r n ≠ (Kind.finalKing,x c.1) →
    (label r n).1 ≠ .birth → Bethlehem.actual c.1.a.h.christ c.1.a.r (label r n)

theorem danger (g : claims v c) (t : approved c r instrument) :
    test r c.1.a.r c.1.a.h.christ .effect ↔ Seal.holdsHere c ∧ otherActs c r := by
  constructor
  · intro h
    exact ⟨christ v c r g (fun i m => by
      rcases List.mem_append.mp m with k|k
      · exact t i k
      exact (List.mem_singleton.mp k).symm ▸ h),fun n p _ => h n p⟩
  rintro ⟨u,e⟩ n p b
  by_cases m : label r n = (Kind.finalKing,x c.1)
  · rw [m]; exact u
  exact e n p m b

theorem alias (g : claims v c) (t : approved c r instrument) (a : otherActs c r) :
    test r c.1.a.r c.1.a.h.christ .effect ↔ Seal.holdsHere c :=
  (danger v c r g t).trans ⟨And.left,fun h => ⟨h,a⟩⟩

/- On this model the two discarded reliability conditions are both
false. No birth report, no flawless self-knowledge, no trusted role law. -/
noncomputable section
abbrev book := {(Seal.records v Seal.allR required) with office := fun y => y = son}
def marked (q : Prop) (y : X) := y = past ∨ (y = son ∧ q)
abbrev meeting (q : Prop) : Inquiry :=
  ⟨Bethlehem.bld (marked q) (book v),Samples.scene (Seal.paper v Seal.allR)⟩
abbrev trial (q : Prop) : Seal.Case := ⟨meeting v q,Seal.model v required⟩

theorem price (q) :
    claims v (trial v q) ∧ (Seal.holdsHere (trial v q) ↔ q) ∧
      ¬Seal.check v (trial v q) .honest ∧ ¬Seal.check v (trial v q) .recognize ∧
      ¬look (meeting v q) .honest ∧ ¬look (meeting v q) .discerning ∧
      ¬observe (meeting v q) (.inl .event) ∧ Independence.history (meeting v q) := by
  have e : ¬Seal.complete v Seal.allR required := fun a =>
    (a.2 .honest (by decide)).1 rfl
  obtain ⟨a,_⟩ := Seal.observed v Seal.allR required q (fun h => (e h).elim)
  have d : look (meeting v q) = Seal.paper v Seal.allR :=
    Samples.allSteps _ _ (fun h => (Seal.absent _ _ h).elim)
  refine ⟨⟨fun i m f => Eq.mpr (congrFun d i) ⟨m,f⟩,?_⟩,
    ⟨fun g => (g.resolve_left (by decide : son ≠ past)).2,fun g => .inr ⟨rfl,g⟩⟩,?_,?_,?_,?_,fun h => h rfl,
    ⟨Bethlehem.all31 _ _,fun _ _ t => Option.some.inj t,Rooted.anchor,Role.every⟩⟩
  · intro i f
    have k := a.2 i f
    cases i <;> first | exact k | exact (f.1 rfl).elim | exact (f.2 rfl).elim
  · intro h
    exact ((Seal.candor v Seal.allR required).mp h).1 rfl
  · intro h
    have z := h (.office,out) (by decide : Kind.office ≠ Kind.birth) (by decide : out ≠ son)
    exact (z.resolve_left (by decide : (Kind.office,out) ≠ (Kind.birth,out))).1.2 rfl
  · rw [d]
    exact fun h => (by cases v <;> decide : Step.honest ∉ history v) h.1
  · rw [d]
    exact fun h => (by cases v <;> decide : Step.discerning ∉ history v) h.1

theorem otherRole (q : Prop) :
    ∃ f, Jordan.allOther (meeting v q) f ∧ ¬Jordan.check (meeting v q) f .title := by
  refine ⟨Jordan.generous son,?_,?_⟩
  · intro k d
    cases k <;> first | rfl | exact trivial | exact fun _ _ => trivial |
      exact fun _ _ _ => trivial | contradiction
  intro z
  exact (z out ⟨(),trivial,trivial⟩).elim (by decide : out ≠ past)
    (fun e => absurd e.1 (by decide : out ≠ son))

end
end Basis.Deed
