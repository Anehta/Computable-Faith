import Basis.Pay82

namespace Basis.Screen
open Canon.Free Previous Logos Variant
open Sonship (ten offer)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

def apart (v : Setting) (k) := ∀ i ∈ menu, i ≠ k → test v i

/- To separate the two conditional naming rules, keep the name Jesus
and change just the referent of Word and its associated records. -/
abbrev otherWord : Setting := {good with a := {good.a with
  word := F
  goalLife := fun _ => good.a.goalLife J
  gloryBefore := fun w p _ => good.a.gloryBefore w p J
  bears := fun _ => good.a.bears J
  ascends := fun _ => good.a.ascends J }}

theorem oneGap : apart otherWord .onlySon := by
  intro k m d
  have h := original good (fun j _ => Rooted.complete j) k m
  by_cases isMeet : k = .meet
  · subst k
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases a : k = .formerGlory
  · subst k; exact ⟨false,⟨rfl,rfl⟩,trivial,rfl,rfl,rfl⟩
  by_cases b : k = .raiseGoal
  · subst k; exact fun _ _ u v _ => ⟨u,v,rfl⟩
  by_cases c : k = .twoKinds
  · subst k
    intro _ n _ _ _ _
    change Bool at n
    cases n <;> first | exact .inl rfl | exact .inr rfl
  by_cases e : k = .license
  · subst k; exact fun _ u _ => .inl ⟨congrArg some u,rfl⟩
  by_cases f : k = .divinity
  · subst k; exact fun _ _ _ _ => fun x => Option.noConfusion x
  by_cases g : k = .divineBearer
  · subst k; exact fun _ _ _ _ => .inl rfl
  cases k <;> rename_i z <;> cases z <;>
    first | exact h | contradiction | exact absurd m (by decide)

theorem wordMissing : ¬fragment otherWord := by
  intro f
  have t : J = F := (Canon.Free.fifth _ (f .t06 (by decide)) (f .t13 (by decide))).1
  cases t

theorem lift (k) (m : k ∈ menu) (d : k ≠ Key.onlySon) (v)
    (g : ∀ i, i ≠ k → Rooted.check v i)
    (p : Key.supply ≠ k → Finite.joint v.a.Repairs) : apart v k := by
  have son : v.a.begotten v.a.word :=
    g .son ((by decide : ∀ j ∈ menu, Key.son ≠ j) _ m)
  have unique : Rooted.check v .onlySon := g .onlySon (Ne.symm d)
  intro i _ a
  by_cases e : i ∈ edits
  · simp [edits] at e
    rcases e with rfl|rfl|rfl|rfl|rfl
    · exact fun y t => unique y _ t son
    · intro y t
      have n : v.a.named v.a.conceived = some v.a.word := g _ a
      exact (unique _ _ t son).symm ▸ n
    · exact p a
    · exact fun y _ h => g _ a y h
    · have c : Rooted.check v .embodied :=
        g .embodied ((by decide : ∀ j ∈ menu, Key.embodied ≠ j) _ m)
      refine ⟨0,fun y t => ?_⟩
      obtain ⟨u,l⟩ := c y (t 0 (Nat.le_refl _))
      exact g _ a y u l
  rw [normal v _ e]; exact g i a

theorem counter (k) (m : k ∈ menu) : ∃ v, ¬fragment v ∧ v.a.ascent ≤ v.a.coming ∧ apart v k := by
  by_cases d : k = .onlySon
  · subst k; exact ⟨_,wordMissing,by decide,oneGap⟩
  by_cases r : k = .sonAlone
  · subst k
    refine ⟨_,Rooted.notAll .sonAlone (by decide) (by decide),(by decide : 6 ≤ (9:Nat)),
      lift _ m d _ (Rooted.allBut _) ?_⟩
    exact fun _ _ => ⟨some J,fun _ _ => ⟨.inl rfl,.inl (by decide : some J ≠ none)⟩⟩
  obtain ⟨v,l,g⟩ := Rooted.counter _ (size.2.2.1 m)
  refine ⟨_,l,g .arrive (Ne.symm ((Rooted.mem _).mp (size.2.2.1 m)).2),lift _ m d _ g ?_⟩
  intro h
  have a : Rooted.check v .embodied := g .embodied
    ((by decide : ∀ j ∈ menu, Key.embodied ≠ j) _ m)
  have b := g .onlySon (Ne.symm d)
  have born : v.a.begotten v.a.word :=
    g .son ((by decide : ∀ j ∈ menu, Key.son ≠ j) _ m)
  have u : Sonship.two v.a.Repairs := by
    refine ⟨none,some v.a.word,?_⟩
    rintro (_|p) q
    · exact .inl rfl
    obtain ⟨t,c⟩ := a _ q
    exact .inr (congrArg some (b _ _ (g .sonAlone (Ne.symm r) p _ c) born))
  exact (Sonship.bounded _ u).mp (g _ h)

end Basis.Screen
