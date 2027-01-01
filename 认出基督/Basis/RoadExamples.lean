import Basis.RoadTotal
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400
open Canon.Free Previous

theorem totals :
    cost Rooted.check fragment Rooted.menu 91 ∧
    cost Rooted.check Rooted.ordered Rooted.chronological 92 ∧
    cost Role.check UseTogether.full Role.menu 109 ∧
    cost Role.check UseTogether.full Role.otherMenu 109 := by
  refine ⟨best _ _ Rooted.anchor (fun v h => h .t20 (by decide)) _
    Rooted.all (fun _ h => (Rooted.optimum.2 _ h).1),
    best _ _ Rooted.anchor (fun v h => h.1 .t20 (by decide)) _
    Rooted.inOrder.2.2.1 (fun _ h => (Rooted.inOrder.2.2.2 _ h).1),
    best _ _ Role.every (fun v h => h .t20) _ Role.high
    (fun _ h => (Role.optimum.2.2 _ h).1),
    best _ _ Role.every (fun v h => h .t20) _ Role.optimum.2.1
    (fun _ h => (Role.optimum.2.2 _ h).1)⟩

abbrev retitle (w : Inquiry) (a : C w → Prop) : Inquiry :=
  ⟨⟨⟨w.a.h.body,a⟩,w.a.r⟩,w.d⟩
def necessary (w : Inquiry) (f : File (C w)) :=
  ∀ i, w.a.h.christ i → jointly f i

theorem beforeTitle (w : Inquiry) (f : File (C w)) (a) (i) (n : i ≠ Test.title) :
    check (retitle w a) f i ↔ check w f i := by
  cases i <;> first | exact Iff.rfl | contradiction

def allOther (w : Inquiry) (f : File (C w)) := ∀ i, i ≠ Test.title → check w f i
abbrev base := model JointWitness.base
abbrev simple := generous (x base)

theorem ex (a : C base → Prop) :
    Independence.history (retitle base a) ∧ allOther (retitle base a) simple ∧
    necessary (retitle base a) simple ∧ jointly simple (x (retitle base a)) := by
  exact ⟨⟨Plain.ready _ (fun i _ => JointWitness.All31.accepted i),
    fun _ _ e => Option.some.inj e,Rooted.anchor,Role.every⟩,
    fun i n => (beforeTitle base simple a i n).mpr (anything _ _),
    fun _ _ => ⟨(),trivial,trivial⟩,⟨(),trivial,trivial⟩⟩

theorem notConverse :
    ∃ w f, Independence.history w ∧ allOther w f ∧ necessary w f ∧
      jointly f (x w) ∧ (∃ y, w.a.h.christ y ∧ ∀ i, w.a.h.christ i → i = y) ∧
      ¬named w := by
  obtain ⟨h,g,n,b⟩ := ex (· = none)
  exact ⟨_,_,h,g,n,b,⟨none,rfl,fun _ e => e⟩,fun h => Option.noConfusion h⟩

theorem notNecessary :
    ∃ w f, Independence.history w ∧ allOther w f ∧ necessary w f ∧
      named w ∧ ¬check w f .title := by
  obtain ⟨h,g,n,_⟩ := ex (· = x base)
  exact ⟨_,_,h,g,n,rfl,fun l => Option.noConfusion (l none ⟨(),trivial,trivial⟩)⟩

theorem noUniqueness :
    ∃ w f, full w ∧ (∀ i, check w f i) ∧ named w ∧ ¬Bethlehem.sole w.a := by
  obtain ⟨_,_,_,u,b⟩ := attach JointWitness.base
  exact ⟨base,simple,Plain.ready _ (fun i _ => JointWitness.All31.accepted i),
    anything JointWitness.base,u,b⟩

theorem noSelf :
    ∃ w f, Outcomes.Pair.stable w ∧ (∀ i, check w f i) ∧ named w ∧
      ¬observe w (.inr .discerning) ∧ ¬observe w (.inl .knowledge) := by
  obtain ⟨g,e⟩ := Outcomes.Pair.control True
  obtain ⟨_,_,_,d,_,b⟩ := Outcomes.Pair.unused _ g
  exact ⟨_,draft (fun _ => True) True,g,fun i => accepted _ True
    (fun _ => trivial) i trivial,e.mpr trivial,b,d⟩

end Basis.Jordan
