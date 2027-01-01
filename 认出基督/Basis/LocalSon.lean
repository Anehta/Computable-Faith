import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev otherSon (k : Key) : Setting := {good with a := {good.a with
  begotten := fun p => p = F ∨ p = J ∧ k = .onlySon
  present := fun _ p => p = F ∨ k = .onlySon
  image := fun (p : Position) w => if p = F ∨ k = .onlySon then w else false
  goalRaise := fun _ _ => True
  authorized := fun p _ => p = some F
  able := fun _ _ => True
  human := fun _ => True
  heals := fun _ _ => False
  bears := fun p n _ => n = true ∨ p = F ∨ p = J ∧ k ≠ .assumes } }

theorem otherSonPass (k : Key) (hk : k ∈ [Key.onlySon,.assumes,.sonAlone]) : apart (otherSon k) k := by
  intro j m d
  have h := complete j
  by_cases eq_meet : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases eq_onlySon : j = .onlySon
  · subst j
    intro p q a b
    exact (a.resolve_right (fun e => d e.2.symm)).trans (b.resolve_right (fun e => d e.2.symm)).symm
  by_cases eq_formerGlory : j = .formerGlory
  · subst j
    exact ⟨false,⟨rfl,rfl⟩,.inl rfl,rfl,rfl,rfl⟩
  by_cases eq_presence : j = .presence
  · subst j
    exact fun _ _ g _ => g.imp id And.right
  by_cases eq_icon : j = .icon
  · subst j
    intro p a x y d
    change Position at p
    have b : p = F ∨ k = .onlySon := a.imp id And.right
    change (if p = F ∨ k = .onlySon then x else false) = (if p = F ∨ k = .onlySon then y else false) at d
    rw [if_pos b,if_pos b] at d
    exact d
  by_cases eq_raiseGoal : j = .raiseGoal
  · subst j
    exact fun _ _ _ _ _ => trivial
  by_cases eq_divineBearer : j = .divineBearer
  · subst j
    exact fun _ _ _ _ => .inl rfl
  by_cases eq_assumes : j = .assumes
  · subst j
    exact fun _ _ => .inr (.inr ⟨rfl,Ne.symm d⟩)
  by_cases eq_twoKinds : j = .twoKinds
  · subst j
    intro _ n _ _ _ _
    change Bool at n
    cases n <;> first | exact .inl rfl | exact .inr rfl
  by_cases eq_supply : j = .supply
  · subst j
    exact fun _ _ => ⟨some F,⟨rfl,trivial⟩,⟨rfl,trivial⟩,⟨rfl,trivial⟩⟩
  by_cases eq_license : j = .license
  · subst j
    exact fun _ _ => trivial
  by_cases eq_embodied : j = .embodied
  · subst j
    intro p h
    exact ⟨0,.inr (.inl (Option.some.inj h.1))⟩
  by_cases eq_sonAlone : j = .sonAlone
  · subst j
    rintro _ _ (e|p|⟨q,u⟩)
    · contradiction
    · exact .inl p
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    exact .inr ⟨q,hk.resolve_right (fun z => d (z.resolve_left u).symm)⟩
  by_cases eq_finiteAgent : j = .finiteAgent
  · subst j
    exact ⟨0,fun f => Option.noConfusion f.1⟩
  by_cases eq_divinity : j = .divinity
  · subst j
    exact fun _ _ _ _ => nofun
  by_cases eq_benefit : j = .benefit
  · subst j
    intro p _ e _ _ a
    have y : J = F := (Option.some.inj (show some J = some p from e)).trans (Option.some.inj a.1)
    contradiction
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem no21 : witness .onlySon := by
  have e : affected .onlySon = [Item.t05,Item.t06,Item.t11,Item.t14,Item.t16] := rfl
  apply finish _ _ e _ (otherSonPass .onlySon (by decide))
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl|rfl|rfl
  · exact fun a => (by decide : F ≠ J) (a.2.2 F (.inl rfl))
  · rintro ⟨_,_,p,_,e⟩
    exact (by decide : F ≠ J) ((e F (.inl rfl)).trans (e J (.inr ⟨rfl,rfl⟩)).symm)
  · exact fun g => (by decide : some J ≠ some F) (g.2 i0 rfl).2.2.1
  · exact fun g => (by decide : some J ≠ some F) (g.1 0).1
  · rintro ⟨_,_,_,_,_,_,⟨_,g⟩,_⟩; exact g

theorem otherSonFails (k : Key) (hk : k ∈ [Key.assumes,Key.sonAlone]) : witness k := by
  have e : affected k = [Item.t05,Item.t06,Item.t07,Item.t11,Item.t13,Item.t14,Item.t16] := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with rfl|rfl <;> rfl
  apply finish _ _ e _ (otherSonPass k (List.mem_cons_of_mem _ hk))
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  have n : k ≠ .onlySon := by rintro rfl; exact absurd hk (by decide)
  rcases l with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact fun a => (by decide : F ≠ J) (a.2.2 F (.inl rfl))
  · exact fun g => (g.1 false).elim (by decide : J ≠ F) n
  · intro g
    have d : ∀ q : Bool → Prop, Information.Factors (dim false) q := by
      have e : (otherSon k).a.image J = dim false := by
        funext w
        change (if J = F ∨ k = Key.onlySon then w else false) = false
        exact if_neg (fun h => h.elim (by decide : J ≠ F) n)
      exact e ▸ (show ∀ q : Bool → Prop, Information.Factors ((otherSon k).a.image J) q from g)
    exact Bool.false_ne_true ((signal false).mp d)
  · exact fun g => (by decide : some J ≠ some F) (g.2 i0 rfl).2.2.1
  · exact fun g => g.1.2.1.elim (by decide : J ≠ F) (fun e => n e.2)
  · exact fun g => (by decide : some J ≠ some F) (g.1 0).1
  · rintro ⟨_,_,_,_,_,_,⟨_,g⟩,_⟩; exact g

end Basis.Rooted.Local
