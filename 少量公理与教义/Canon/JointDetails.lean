import Canon.KeepDetails

/-! The stronger reading and the six repairs can be tested with no
restriction on which conclusions are allowed to use which premises. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

open Menu.Paths (direct Clean)
open Detail (test stronger needed)

def Both (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack) (ks : List Detail.Key) :=
  ∀ m v, AcceptsBoth xs y m v → ∀ d log a z s, Bundle b r m d log a z s →
    (∀ k ∈ ks, test m.a k) →
    (Full m ∧ ∀ w, Named w v → Canon.Profiles.Fill w) ∧
      (Recognize d ∧ Personal m z) ∧ stronger m.a

theorem noAssist (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack)
    (ks : List Detail.Key) (ok : Both b xs y r ks) : Jointly b xs y r := by
  intro m v joint d log a z s bundle
  have new : AcceptsBoth xs y (patch m) v :=
    ⟨fun k h => (sameOld m k).mpr (joint.1 k h),joint.2⟩
  obtain ⟨⟨full,ans⟩,rest,_⟩ :=
    ok (patch m) v new _ _ _ _ _ (unchangedNew bundle) (fun k _ => finer m.a k)
  exact ⟨⟨fun t => (invariant m.a t).mp (full t),ans⟩,rest⟩

theorem noShortcut (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack)
    (yes : legal r) (ks : List Detail.Key) (ok : Both b xs y r ks) : needed ⊆ ks := by
  intro k mem
  apply Classical.byContradiction
  intro missing
  obtain ⟨m,v,a,_,all,f,_,varyAll⟩ :=
    freeIdentity _ (Canon.Profiles.any (fun _ => False)).1 y _ (Detail.except k)
  have keepAll : AcceptsBoth xs y m v := ⟨fun c _ => all c,a.2⟩
  have h := (varyAll (fun _ => True) b r (fun _ => True) yes).mpr (fun _ => trivial)
  have rest : ∀ i ∈ ks, test m.a i := by
    intro i take
    have diff : i ≠ k := fun e => missing (e ▸ take)
    exact (f i).mpr (decide_eq_true diff)
  have done := ok m v keepAll _ _ _ _ _ h rest
  have neededNow := (Detail.recover _ done.1.1).mp done.2.2 k mem
  exact (of_decide_eq_true ((f k).mp neededNow)) rfl

theorem jointDetails (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack)
    (yes : legal r) (ks : List Detail.Key) :
    Both b xs y r ks ↔ Jointly b xs y r ∧ needed ⊆ ks := by
  constructor
  · exact fun ok => ⟨noAssist _ _ _ _ _ ok,noShortcut _ _ _ _ yes _ ok⟩
  · rintro ⟨done,sub⟩ m v joint d log a z s bundle details
    have out := done _ _ joint _ _ _ _ _ bundle
    exact ⟨out.1,out.2,(Detail.recover _ out.1.1).mpr (fun k h => details k (sub h))⟩

theorem realizeDetails (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack)
    (yes : legal r) (ks : List Detail.Key) (w : Answers) (ok : Canon.Profiles.Fill w)
    (reply : Prop) :
    ∃ m v, AcceptsBoth xs y m v ∧ Named w v ∧ Full m ∧ stronger m.a ∧
      (∀ k ∈ ks, test m.a k) ∧ ∃ d log a z s, Bundle b r m d log a z s ∧
      Recognize d ∧ Personal m z ∧ (∀ i, s i ↔ reply) := by
  obtain ⟨m,v,j,n,all,d,log,a,z,s,g,q,h,t⟩ := compatible b r yes y w ok reply
  have f : Full (patch m) := fun k => (invariant _ _).mpr (all (.item k))
  have u : AcceptsBoth xs y (patch m) v :=
    ⟨fun k _ => (sameOld m k).mpr (all k),j.2⟩
  exact ⟨patch m,v,u,n,f,(Detail.recover _ f).mpr (fun k _ => finer _ k),
    fun k _ => finer m.a k,transport d,log,a,z,s,unchangedNew g,q,h,t⟩

def Total (b : Policy) (g : Bool) (n w t : Nat) :=
  ∃ (xs : Selection) (y : Dual.Row) (r : Pack) (ks : List Detail.Key),
    legal r ∧ Scripture.keep Repair.removed y = true ∧ Both b xs y r ks ∧
    Clean g xs ∧ direct xs ≤ n ∧ xs.length + Links.size r + charge b + ks.length ≤ w ∧
    y.length ≤ t

theorem priceDetails (b : Policy) (g : Bool) (n w t : Nat) :
    Total b g n w t ↔ 6 ≤ w ∧ Price b g n (w-6) t := by
  constructor
  · rintro ⟨xs,y,r,ks,yes,clean,done,safe,cap,lim,rows⟩
    obtain ⟨ok,need⟩ := (jointDetails _ _ _ _ yes _).mp done
    have length := (Canon.compare Detail.inventory.2.1 need).1
    rw [Detail.inventory.2.2.1] at length
    exact ⟨by omega,xs,y,r,yes,clean,ok,safe,cap,by omega,rows⟩
  · rintro ⟨pay,xs,y,r,yes,clean,done,safe,cap,lim,rows⟩
    exact ⟨xs,y,r,needed,yes,clean,(jointDetails _ _ _ _ yes _).mpr
      ⟨done,fun _ h => h⟩,safe,cap,by rw [Detail.inventory.2.2.1];omega,rows⟩

theorem finalPairs (g : Bool) (w t : Nat) :
    (Total common g 23 w t ↔
      (525 ≤ t ∧ 49 ≤ w) ∨ (527 ≤ t ∧ 46 ≤ w) ∨ (529 ≤ t ∧ 45 ≤ w)) ∧
    (Total natural g 23 w t ↔
      (525 ≤ t ∧ 47 ≤ w) ∨ (527 ≤ t ∧ 44 ≤ w) ∨ (529 ≤ t ∧ 43 ≤ w)) := by
  rw [priceDetails,priceDetails,(at23 g (w-6) t).1,(at23 g (w-6) t).2]
  omega

end Canon.Sovereignty
