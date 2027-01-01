import Canon.Twelve

/-! Two stages rather than silently adding a new distinction to question
20. First require the 31 projections and all original text answer sheets.
Then apply the extra conditions to those same persons and answers. -/
namespace Canon.Links
open Logos Logic Joint Support Survey
open Menu.Paths (Selection Clean direct)
open Exchange (AcceptsBoth Paired)
open OneStory (Notes)
open Court (Key)

def certificate (p : Bool) (xs : Selection) (y : Dual.Row) (r : Pack) :=
  ∀ m v, AcceptsBoth xs y m v →
    (Menu.Full m ∧ ∀ w, Named w v → Canon.Profiles.Fill w) ∧ finish p r m

theorem factor (p : Bool) (xs : Selection) (y : Dual.Row) (r : Pack) :
    certificate p xs y r ↔ Paired xs y ∧ Aim p r := by
  constructor
  · intro h
    refine ⟨fun m v z => (h m v z).1,needed ?_⟩
    intro m all
    obtain ⟨sat,pair⟩ := (Exchange.twoValues y _).mp
      (Support.all_accepted (Exchange.jointText y))
    have full : Menu.Full m := fun t => all (.item t)
    exact (h m _ ⟨fun j _ => all j,sat,(Exchange.aligned m full _).mpr pair⟩).2
  · rintro ⟨prev,x⟩ m v ok
    exact ⟨prev m v ok,enough x m ((prev m v ok).1 .t20)⟩

theorem withPerson (w : Answers) (ok : Canon.Profiles.Fill w) (y : Dual.Row)
    (response : Prop) :
    ∃ m v, AcceptsBoth Menu.candidates y m v ∧ Return.Complete m ∧ Named w v ∧
    ∃ d : Notes m, OneStory.Holds d Crown.entire ∧ OneStory.Recognize d ∧
    ∃ log, SelfReport.Accept (SelfReport.truth d) log SelfReport.five ∧
    ∃ (a r : m.a.P → m.a.I → Prop) (s : m.a.I → Prop) (i : m.a.I),
      Court.liveOrDead m i ∧ Court.accepts (Court.read d a r s) i Court.seven ∧
      (∀ j, Court.liveOrDead m j → r m.a.jesus j) ∧ (∀ j, s j ↔ response) := by
  obtain ⟨m,all,d,a,r,i,law,full,rfl⟩ := Court.compatible response
  obtain ⟨v,sat,n⟩ := (Canon.Profiles.all_sheets Repair.raw
    (fun _ _ _ => Iff.rfl) w).mpr ok
  have test : Accepts (Exchange.jointText y) allLaws v :=
    fun q mem _ => sat q mem trivial
  obtain ⟨given,pair⟩ := (Exchange.twoValues _ _).mp test
  have f : Menu.Full m := fun t => all (.item t)
  have title : OneStory.Recognize (OneStory.affirm m True) := ⟨rfl,full.2⟩
  obtain ⟨log,h⟩ := (SelfReport.precise (SelfReport.truth (OneStory.affirm m True))
      SelfReport.five).mpr (by
    intro t _
    cases t with
    | christ => exact title.1
    | lord => exact title.2)
  refine ⟨m,v,⟨fun j _ => all j,given,(Exchange.aligned _ f _).mpr pair⟩,all,n,
    OneStory.affirm m True,OneStory.all (f .t05).1.symm title.2 _,title,log,h,
    a,r,fun _ => response,i,law .included (by decide),law,?_,fun _ => Iff.rfl⟩
  have yes := Court.universal (v:=Court.read (OneStory.affirm m True) a r (fun _ => response))
    (i:=i) (fun k mem => law k (List.mem_cons_of_mem _ mem))
  exact fun j part => (yes j part).2

def price (personal avoid : Bool) (n w t : Nat) :=
  ∃ (xs : Selection) (y : Dual.Row) (r : Pack),
  Scripture.keep Repair.removed y = true ∧ certificate personal xs y r ∧
  Clean avoid xs ∧ direct xs ≤ n ∧ xs.length + size r ≤ w ∧ y.length ≤ t

theorem frontier (p g : Bool) (n w t : Nat) :
    price p g n w t ↔ least p ≤ w ∧ Exchange.guard g n (w - least p) t := by
  rw [← Exchange.frontier]
  constructor
  · rintro ⟨xs,y,r,screen,passed,avoid,cap,lim,lines⟩
    obtain ⟨prior,z⟩ := (factor _ _ _ _).mp passed
    have lo := ((optimum p).2.2 r ((exactAll p r).mpr z)).1
    exact ⟨by omega,xs,y,screen,prior,avoid,cap,by omega,lines⟩
  · rintro ⟨a,xs,y,screen,prior,avoid,cap,lim,lines⟩
    have ok := (exact p (optimal p)).mp (optimum p).1
    exact ⟨xs,y,optimal p,screen,(factor _ _ _ _).mpr ⟨prior,ok⟩,avoid,
      cap,by rw [(optimum p).2.1];omega,lines⟩

theorem withRight (g : Bool) (n w t : Nat) :
    price true g n w t ↔ SelfReport.Budget g n w t := by
  rw [frontier,SelfReport.frontier]
  rfl

theorem onlyTitles (g : Bool) (n w t : Nat) :
    price false g n w t ↔ SelfReport.Budget g n (w+1) t := by
  rw [frontier,SelfReport.frontier]
  change (4 ≤ w ∧ _) ↔ _
  rw [show w+1-5 = w-least false by change w+1-5 = w-4;omega]
  exact and_congr_left fun _ => by omega

theorem atCap (p g : Bool) (w t : Nat) :
    price p g 24 w t ↔
    (525 ≤ t ∧ 38 + least p ≤ w) ∨ (527 ≤ t ∧ 35 + least p ≤ w) ∨
      (529 ≤ t ∧ 34 + least p ≤ w) := by
  rw [frontier,← Exchange.frontier,Exchange.fewestDirect]
  omega

theorem lessDirect (p : Bool) (w t : Nat) :
    price p true 31 w t ↔ (525 ≤ t ∧ 35 + least p ≤ w) ∨ (527 ≤ t ∧ 32 + least p ≤ w) := by
  rw [frontier,← Exchange.frontier,Exchange.protectBoth]
  omega

theorem unguarded (p : Bool) (w t : Nat) :
    price p false 31 w t ↔ 29 + least p ≤ w ∧ 525 ≤ t := by
  rw [frontier,Exchange.guard]
  change (least p ≤ w ∧ 24 ≤ 31 ∧ ((525 ≤ t ∧ 29 ≤ w-least p) ∨
    (527 ≤ t ∧ 29 ≤ w-least p) ∨ (529 ≤ t ∧ 29 ≤ w-least p))) ↔ _
  omega

end Canon.Links
