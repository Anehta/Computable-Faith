import Logos.Making

/-!
Representative consequences of topics 11–14. The two Gospel accounts
are interpreted using referents and signs. No physiological explanation
of a conception is postulated or derived here.
-/
namespace Logos.Articles
open Synthesis Derivation Communion Mediator
variable (q : World)

/-- Topic 13. Real humanity is read through a non-eternal, persistent nature
borne by the same subject. This includes uniqueness of the subject, not merely
two separate bearers of two natures. -/
theorem article13 : Incarnate q.work ∧ q.c.eternal q.c.deity ∧ ¬ q.c.eternal q.c.humanity :=
  ⟨(mediator_and_incarnation q.work).2,q.c.immortal,q.c.creature⟩

/-- Topic 14. The same bearer covers every level. The extra candidate
'none' denotes the remaining, bounded kind of representative. -/
theorem article14 :
    Universal q.c.theory (some q.jesus) ∧
    (∀ x, Universal q.c.theory x → x = some q.jesus) ∧
    q.c.theory.human (some q.jesus) ∧ q.c.theory.divine (some q.jesus) := by
  have h : OneMediator q.work := (mediator_and_incarnation q.work).1
  obtain ⟨x,_,u⟩ := h.2
  exact ⟨h.1,fun y hy => (u y hy).trans (u _ h.1).symm,
      two_requirements q.c.theory h.1⟩

/-- Distinguish a purpose from an accomplished outcome. A commission states
one goal and rules for its means, indexed by intended beneficiaries. -/
inductive Aim (I : Type) where
  | will
  | preserve (i : I)
  | raise (i : I)
  | life (i : I)

structure Commission (q : World) where
  people : q.I → Prop
  entrusted : ∃ i, people i
  need : q.I → Nat
  intends : q.P → Aim q.I → Prop
  sent : intends q.word .will
  custody : ∀ p i, intends p .will → people i → intends p (.preserve i)
  rescue : ∀ p i, intends p (.preserve i) → intends p (.raise i)
  hope : ∀ p i, intends p (.raise i) → intends p (.life i)

variable {q}

/-- Topic 11. The mission reaches people and covers their needs. Purpose
and capacity are kept distinct from universal actual reception. -/
theorem article11 (a : Commission q) :
    (∃ i, a.people i ∧ a.intends q.jesus (.life i)) ∧
    ∀ i, a.people i → a.intends q.jesus (.raise i) ∧ a.intends q.jesus (.life i) ∧
      Repairs q.c.theory (some q.jesus) (a.need i) := by
  have will : a.intends q.jesus .will := q.identities.1 ▸ a.sent
  have plans (i) (h : a.people i) :=
    a.rescue q.jesus i (a.custody q.jesus i will h)
  obtain ⟨i,h⟩ := a.entrusted
  exact ⟨⟨i,h,a.hope _ _ (plans i h)⟩,
    fun j hj => ⟨plans j hj,a.hope _ _ (plans j hj),(article14 q).1 (a.need j)⟩⟩

/-- John 15:26 receives TWO relations. A mission need not be an account
of eternal origin. Relations are directed from source to recipient. -/
structure Sending (q : World) where
  helper : q.P
  origin : q.P → q.P → Prop
  mission : q.P → q.P → Prop
  fromFather : origin q.father helper
  bySon : mission q.jesus helper
  differentSource : ∀ x, ¬ origin x x
  another : ∀ x, ¬ mission x x

/-- Topic 24. Distinctness, joint identification, and both relations.
No inference to an additional relation of eternal procession is made. -/
theorem article24 (s : Sending q) :
    s.helper = q.spirit ∧ s.origin q.father q.spirit ∧ s.mission q.jesus q.spirit ∧
    ExactlyOne (fun x => s.origin q.father x ∧ s.mission q.jesus x) := by
  have test (x) (a : s.origin q.father x) (b : s.mission q.jesus x) : x = q.spirit := by
    refine q.other_than_both x (fun h => s.differentSource q.father (h ▸ a)) ?_
    exact fun h => s.another q.jesus (h.trans q.identities.1 ▸ b)
  have h := test _ s.fromFather s.bySon
  have a : s.origin q.father q.spirit := h ▸ s.fromFather
  have b : s.mission q.jesus q.spirit := h ▸ s.bySon
  exact ⟨h,a,b,q.spirit,⟨a,b⟩,fun _ t => test _ t.1 t.2⟩

/-- The abstract family record allows many mothers and children.
'mary' is the selected mother. 'source' attributes a conception in
the account. It is NOT a biological father or a second begetting. -/
structure Nativity (s : Sending q) where
  Woman : Type
  Child : Type
  mary : Woman
  mother : Child → Woman
  named : Child → Option q.P
  source : Child → q.P
  beforeUnion : Child → Prop
  virgin : Woman → Child → Prop
  conceived : Child
  delivered : Child
  toMary : mother conceived = mary
  attribution : source conceived = s.helper
  chronology : beforeUnion conceived
  condition : virgin mary conceived
  carried : Child → Child → Prop
  continuous : ∀ a b, carried a b → a = b
  chain : Walk carried conceived delivered
  record : named delivered = some q.jesus

/-- Topic 12. Continuity of the referent across the account. The claims
about Mary and the source of the conception remain narrative testimony. -/
theorem article12 {s : Sending q} (n : Nativity s) :
    n.mother n.delivered = n.mary ∧ n.virgin n.mary n.delivered ∧
    n.beforeUnion n.delivered ∧ n.source n.delivered = q.spirit ∧
    n.named n.conceived = some q.word := by
  have same : n.conceived = n.delivered :=
    Walk.transport (P := fun c => n.conceived = c) n.chain rfl
      (fun x y h edge => h.trans (n.continuous x y edge))
  have s : n.source n.conceived = q.spirit :=
    n.attribution.trans (article24 s).1
  have named : n.named n.conceived = some q.word := by
    rw [same,n.record,q.identities.1]
  rw [← same]
  exact ⟨n.toMary,n.condition,n.chronology,s,named⟩

noncomputable def dutySample : Commission sample where
  people (i : Bool) := i = true
  entrusted := ⟨true,rfl⟩
  need (i : Bool) := if i then 7 else 2
  intends p _ := p = sample.word
  sent := rfl
  custody _ _ h _ := h
  rescue _ _ h := h
  hope _ _ h := h

/-- Keep the same two narrative relations involving the Father, Christ,
and the Helper required by the reading, while changing the extra relation. -/
noncomputable def sendingSample (extra : Prop) : Sending sample where
  helper := sample.spirit
  origin x y := (x = sample.father ∨ (x = sample.jesus ∧ extra)) ∧ y = sample.spirit
  mission x y := x = sample.jesus ∧ y = sample.spirit
  fromFather := ⟨Or.inl rfl,rfl⟩
  bySon := ⟨rfl,rfl⟩
  differentSource := by
    rintro x ⟨hx,eq⟩
    exact hx.elim (fun e => (article08 sample).1.2.1 (e.symm.trans eq))
      (fun c => (article08 sample).1.2.2 (c.1.symm.trans eq))
  another := fun _ h => (article08 sample).1.2.2 (h.1.symm.trans h.2)

theorem procession_open :
    (sendingSample True).origin sample.jesus sample.spirit ∧
    ¬ (sendingSample False).origin sample.jesus sample.spirit ∧
    (sendingSample True).mission = (sendingSample False).mission := by
  refine ⟨⟨Or.inr ⟨rfl,trivial⟩,rfl⟩,fun h => ?_,rfl⟩
  exact h.1.elim (fun e => (article08 sample).1.1 e.symm) And.right

noncomputable def birthSample (extra : Prop) : Nativity (sendingSample extra) where
  Woman := Bool
  Child := Bool
  mary := true
  mother := id
  named c := if c then some sample.jesus else none
  source c := if c then sample.spirit else sample.father
  beforeUnion c := c = true
  virgin m c := m = true ∧ c = true
  conceived := true
  delivered := true
  toMary := rfl
  attribution := rfl
  chronology := rfl
  condition := ⟨rfl,rfl⟩
  carried := Eq
  continuous _ _ e := e
  chain := .step .stay rfl
  record := rfl

end Logos.Articles
