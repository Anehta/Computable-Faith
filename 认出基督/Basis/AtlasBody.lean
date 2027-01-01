import Basis.AtlasConsequences
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

abbrev disembodied : Setting := {good with a := {good.a with
  bears := fun _ n _ => n = true
  human := fun _ => False }}

theorem noBody : apart disembodied .assumes := by
  intro j m d
  have h := original good (fun i _ => Rooted.complete i) j m
  by_cases eq_meet : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases eq_lic : j = .license
  · subst j; exact fun _ _ h => Bool.false_ne_true h
  by_cases eq_div : j = .divineBearer
  · subst j; exact fun _ _ _ _ => rfl
  by_cases eq_twoKinds : j = .twoKinds
  · subst j
    intro _ n _ _ _ _
    change Bool at n
    cases n <;> first | exact .inl rfl | exact .inr rfl
  by_cases eq_divinity : j = .divinity
  · subst j; exact fun _ _ _ _ => nofun
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem no40 : witness .assumes := by
  refine ⟨disembodied,noBody,?_⟩
  intro t h
  have m : t = Item.t13 ∨ t = Item.t14 :=
    (by decide : ∀ i ∈ affected .assumes, i = Item.t13 ∨ i = Item.t14) _ h
  rcases m with rfl|rfl
  · intro u
    obtain ⟨_,⟨_,_,bad⟩,_⟩ := (u.1.2.2.2 _ (Nat.le_refl _)).2
    exact Bool.false_ne_true bad
  exact fun u => u.2.2.1

end Basis.Screen.ByQuestion
