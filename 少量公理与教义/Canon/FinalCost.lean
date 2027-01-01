import Canon.United

/-! The 31 questions plus the explicit title claim and all 265 answers.
Add costs of clauses only in the same menu. A0 and the semantic
identifications are always reported separately. -/
namespace Canon.OneStory
open Logos Logic Joint Survey Support
open Exchange
open Menu.Paths (Selection Clean direct)

theorem anyArchive (xs : Selection) (y : Dual.Row) (ks : List Crown.Key)
    (ok : United xs y ks) : Crown.six ⊆ ks ∨ Crown.seven ⊆ ks := by
  apply (routes ks).mp
  intro m hm d hd
  have full : Menu.Full m := fun t => hm (.item t)
  obtain ⟨sat,con⟩ := (twoValues y _).mp (Support.all_accepted (jointText y))
  exact (ok m _ ⟨fun i _ => hm i,sat,(aligned _ full _).mpr con⟩ d hd).2.1

def Short (noAndrew : Bool) := if noAndrew then Crown.seven else Crown.six
def Honest (noAndrew : Bool) (ks : List Crown.Key) :=
  noAndrew = true → Crown.Key.witness (.reading .reliable) ∉ ks

theorem titleMinimum (noAndrew : Bool) (ks : List Crown.Key) (h : Honest noAndrew ks)
    (possible : Crown.six ⊆ ks ∨ Crown.seven ⊆ ks) :
    (Short noAndrew).length ≤ ks.length := by
  rcases possible with a|b
  · cases noAndrew with
    | true => exact (h rfl (a (by decide))).elim
    | false => exact (Canon.compare Crown.inventory.2.2.1 a).1
  · exact Nat.le_trans (show (Short noAndrew).length ≤ Crown.seven.length by
      cases noAndrew <;> decide) (Canon.compare Crown.inventory.2.2.2.1 b).1

def Budget (protect noAndrew : Bool) (cap total lines : Nat) :=
  ∃ (xs : Selection) (y : Dual.Row) (ks : List Crown.Key),
    Scripture.keep Repair.removed y = true ∧ United xs y ks ∧ Clean protect xs ∧
    Honest noAndrew ks ∧ direct xs ≤ cap ∧ xs.length + ks.length ≤ total ∧ y.length ≤ lines

theorem exactBudget (p a : Bool) (n w t : Nat) :
    Budget p a n w t ↔
    (Short a).length ≤ w ∧ Exchange.guard p n (w-(Short a).length) t := by
  rw [← Exchange.frontier]
  constructor
  · rintro ⟨xs,y,ks,clean,ok,protect,honest,cap,sz,lines⟩
    obtain ⟨coupled,needed⟩ := (precise _ _ _ clean).mp ok
    have le := titleMinimum a ks honest needed
    exact ⟨by omega,xs,y,clean,coupled,protect,cap,by omega,lines⟩
  · rintro ⟨pay,xs,y,clean,goal,safe,cap,sz,lines⟩
    have good : Crown.six ⊆ Short a ∨ Crown.seven ⊆ Short a := by cases a <;> decide
    have permitted : Honest a (Short a) := by cases a <;> unfold Honest <;> decide
    exact ⟨xs,y,Short a,clean,(precise _ _ _ clean).mpr ⟨goal,good⟩,safe,permitted,cap,
      by omega,lines⟩

theorem lowestAdmission (p : Bool) (w t : Nat) :
    Budget p false 24 w t ↔
      (525 ≤ t ∧ 44 ≤ w) ∨ (527 ≤ t ∧ 41 ≤ w) ∨ (529 ≤ t ∧ 40 ≤ w) := by
  rw [exactBudget,← Exchange.frontier,Exchange.fewestDirect]
  have h : (Short false).length = 6 := rfl
  omega

theorem noDirectEaster (w t : Nat) :
    Budget true false 31 w t ↔ (525 ≤ t ∧ 41 ≤ w) ∨ (527 ≤ t ∧ 38 ≤ w) := by
  rw [exactBudget,← Exchange.frontier,Exchange.protectBoth]
  have h : (Short false).length = 6 := rfl
  omega

theorem cheapest (w t : Nat) :
    Budget false false 31 w t ↔ 525 ≤ t ∧ 35 ≤ w := by
  rw [exactBudget,Exchange.guard]
  change (6 ≤ w ∧ 24 ≤ 31 ∧ ((525 ≤ t ∧ 29 ≤ w - 6) ∨ (527 ≤ t ∧ 29 ≤ w-6) ∨
    (529 ≤ t ∧ 29 ≤ w-6))) ↔ _
  omega

theorem newPrice (p : Bool) (n w t : Nat) :
    Budget p true n (w+1) t ↔ Budget p false n w t := by
  rw [exactBudget,exactBudget,show (Short true).length = 7 from rfl,
    show (Short false).length = 6 from rfl,show w+1-7 = w-6 by omega]
  exact and_congr (by omega) Iff.rfl

end Canon.OneStory
