import Canon.SixRoutes

/-! Final specification of the proposed catalogue. Minimum among choices
from it. The arities and semantic background are part of this specification. -/
namespace Canon.SelfReport
open Logos Survey
open Menu.Paths (Selection Clean direct)

def Budget (p : Bool) (n w t : Nat) :=
  ∃ (xs : Selection) (y : Dual.Row) (ks : List Crown.Key) (ys : List Key),
    Scripture.keep Repair.removed y = true ∧ Whole xs y ks ys ∧ Clean p xs ∧
    direct xs ≤ n ∧ xs.length + (ks.length + ys.length) ≤ w ∧ y.length ≤ t

theorem frontier (p : Bool) (n w t : Nat) :
    Budget p n w t ↔ 5 ≤ w ∧ Exchange.guard p n (w-5) t := by
  rw [← Exchange.frontier]
  constructor
  · rintro ⟨xs,y,ks,ys,clean,ok,safe,cap,sz,lines⟩
    obtain ⟨paired,need⟩ := (exactWhole _ _ _ _ clean).mp ok
    have lower := (best _ _ need).1
    exact ⟨by omega,xs,y,clean,paired,safe,cap,by omega,lines⟩
  · rintro ⟨pay,xs,y,clean,goal,safe,cap,sz,lines⟩
    exact ⟨xs,y,[],five,clean,(exactWhole _ _ _ _ clean).mpr ⟨goal,attained⟩,
      safe,cap,show xs.length + 5 ≤ w by omega,lines⟩

theorem fullChoice (w t : Nat) :
    Budget false 31 w t ↔ 34 ≤ w ∧ 525 ≤ t := by
  rw [frontier,Exchange.guard]
  change (5 ≤ w ∧ 24 ≤ 31 ∧ ((525 ≤ t ∧ 29 ≤ w-5) ∨ (527 ≤ t ∧ 29 ≤ w-5) ∨
    (529 ≤ t ∧ 29 ≤ w-5))) ↔ _
  omega

theorem refuseEaster (w t : Nat) :
    Budget true 31 w t ↔ (525 ≤ t ∧ 40 ≤ w) ∨ (527 ≤ t ∧ 37 ≤ w) := by
  rw [frontier,← Exchange.frontier,Exchange.protectBoth]
  omega

theorem fewest (p : Bool) (w t : Nat) :
    Budget p 24 w t ↔ (525 ≤ t ∧ 43 ≤ w) ∨ (527 ≤ t ∧ 40 ≤ w) ∨ (529 ≤ t ∧ 39 ≤ w) := by
  rw [frontier,← Exchange.frontier,Exchange.fewestDirect]
  omega

theorem nonempty (xs : Selection) (y : Dual.Row) (ks : List Crown.Key) (ys : List Key)
    (w : Answers) (ok : Canon.Profiles.Fill w) :
    ∃ m v, Exchange.AcceptsBoth xs y m v ∧ Menu.Full m ∧ Named w v ∧
      ∃ d : OneStory.Notes m, OneStory.Holds d ks ∧ OneStory.Recognize d ∧
        ∃ a, Accept (truth d) a ys := by
  obtain ⟨m,v,h,f,n,_,_,_,_,_,_,d,records,titles,_⟩ :=
    OneStory.realizes xs y ks w ok 0 False False
  refine ⟨m,v,h,f,n,d,records,titles,(precise _ _).mpr ?_⟩
  intro i _
  cases i with
  | christ => exact titles.1
  | lord => exact titles.2

theorem namedPrice :
    Enough (Existence.law (fun pair : (Σ m, OneStory.Notes m) × Log =>
      law (truth pair.1.2) pair.2)) (Existence.actual (fun p => OneStory.Recognize p.1.2))
      (Existence.includeA0 five) := by
  apply (Existence.normal _ _ _).mpr
  intro z h
  exact ⟨travel h .christ (by unfold Forced;decide),
    travel h .lord (by unfold Forced;decide)⟩


theorem uniqueFive (ks : List Crown.Key) (ys : List Key)
    (given : ∀ m, ∀ d : OneStory.Notes m, OneStory.Holds d ks →
      ∀ a, Accept (truth d) a ys → OneStory.Recognize d) :
    5 ≤ ks.length + ys.length ∧
      (ks.length + ys.length = 5 → ks = [] ∧ ys.Perm five) :=
  best _ _ ((complete _ _).mp (fun m _ => given m))

theorem lowest (zs : List (Option Key)) (suff :
    Enough (Existence.law (fun pair : (Σ m, OneStory.Notes m) × Log =>
      law (truth pair.1.2) pair.2)) (Existence.actual (fun p => OneStory.Recognize p.1.2)) zs) :
    6 ≤ zs.length := by
  have lo := (Existence.minimum (xs := five)
    (claim := fun pair : (Σ m, OneStory.Notes m) × Log => law (truth pair.1.2) pair.2)
    (goal := fun p => OneStory.Recognize p.1.2)
    ((Existence.normal _ _ _).mp namedPrice)
    (fun ys h => by
      have min := (uniqueFive [] ys (fun m d _ a k => h (⟨m,d⟩,a) k)).1
      rw [List.length_nil,Nat.zero_add] at min
      exact min)).2.2
  exact lo _ suff

end Canon.SelfReport
