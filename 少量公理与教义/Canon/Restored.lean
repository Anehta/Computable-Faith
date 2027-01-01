import Canon.Patterns

namespace Canon.Detail
open Logos Survey
open Menu.Paths (Selection Clean direct)
open Links (certificate)
open Exchange (AcceptsBoth)

def extended (p : Bool) (xs : Selection) (y : Dual.Row) (r : Links.Pack) (ks : List Key) :=
  certificate p xs y r ∧
  ∀ m v, AcceptsBoth xs y m v → (∀ k ∈ ks, test m.a k) → stronger m.a

theorem factor (p : Bool) (xs : Selection) (y : Dual.Row) (r : Links.Pack) (ks : List Key) :
    extended p xs y r ks ↔ certificate p xs y r ∧ needed ⊆ ks := by
  constructor
  · rintro ⟨c,q⟩
    refine ⟨c,(corrected _ (Canon.Profiles.any (fun _ => False)).1 y ks).mp ?_⟩
    intro m both h
    obtain ⟨v,a,_⟩ := both.2
    exact q _ v ⟨fun i _ => both.1 i,a.2⟩ h
  · rintro ⟨c,inc⟩
    exact ⟨c,fun m v a h =>
      (recover m.a (c _ _ a).1.1).mpr (fun k hk => h k (inc hk))⟩

def price (personal avoid : Bool) (n w t : Nat) :=
  ∃ (xs : Selection) (y : Dual.Row) (r : Links.Pack) (ks : List Key),
  Scripture.keep Repair.removed y = true ∧ extended personal xs y r ks ∧
  Clean avoid xs ∧ direct xs ≤ n ∧ xs.length + Links.size r + ks.length ≤ w ∧ y.length ≤ t

theorem correctionCost (p g : Bool) (n w t : Nat) :
    price p g n w t ↔ 6 ≤ w ∧ Links.price p g n (w - 6) t := by
  constructor
  · rintro ⟨xs,y,r,ks,screen,ok,protect,cap,words,lines⟩
    obtain ⟨base,need⟩ := (factor _ _ _ _ _).mp ok
    have lower := (Canon.compare inventory.2.1 need).1
    rw [inventory.2.2.1] at lower
    exact ⟨by omega,xs,y,r,screen,base,protect,cap,by omega,lines⟩
  · rintro ⟨pay,xs,y,r,screen,cert,protect,cap,words,lines⟩
    exact ⟨xs,y,r,needed,screen,(factor _ _ _ _ _).mpr ⟨cert,fun _ h => h⟩,protect,
      cap,by rw [inventory.2.2.1];omega,lines⟩

theorem withPersonal (g : Bool) (w t : Nat) :
    price true g 24 w t ↔
    (525 ≤ t ∧ 49 ≤ w) ∨ (527 ≤ t ∧ 46 ≤ w) ∨ (529 ≤ t ∧ 45 ≤ w) := by
  rw [correctionCost,Links.atCap,show Links.least true = 5 by rfl]
  omega

theorem together (w : Answers) (ok : Canon.Profiles.Fill w) (y : Dual.Row) (general : Bool) :
    ∃ m, combined m y w ∧ stronger m.a ∧ (test m.a .words ↔ general = true) := by
  let bits : Pattern := fun k => if k = .words then general else true
  obtain ⟨m,a,h⟩ := (exactJoint bits w ok y).mpr (by simp [bits,Possible])
  refine ⟨m,a,(recover _ (fun k => a.1 (.item k))).mpr ?_,h .words⟩
  intro k m
  exact (h k).mpr (if_neg (fun (e : k = .words) => (by decide : Key.words ∉ needed) (e ▸ m)))

end Canon.Detail
