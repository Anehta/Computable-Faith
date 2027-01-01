import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev beyond (k : Key) : Setting := {good with a := {good.a with
  authorized := fun p _ => (p = some F ∧ k = .embodied) ∨ (p = none ∧ k = .finiteAgent)
  able := fun _ _ => True
  heals := fun _ _ => False } }

theorem beyondPass (k : Key) (hk : k ∈ [Key.supply,.embodied,.finiteAgent]) : apart (beyond k) k := by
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
  by_cases eq_supply : j = .supply
  · subst j
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk.resolve_left (Ne.symm d) with e|e
    · have p (n) : (beyond k).a.Repairs (some F) n := ⟨.inl ⟨rfl,e⟩,trivial⟩
      exact fun _ _ => ⟨_,p _,p _,p _⟩
    have p (n) : (beyond k).a.Repairs none n := ⟨.inr ⟨rfl,e⟩,trivial⟩
    exact fun _ _ => ⟨_,p _,p _,p _⟩
  by_cases eq_embodied : j = .embodied
  · subst j
    rintro _ ⟨⟨_,e⟩|⟨e,_⟩,_⟩
    · first | contradiction | exact (d e.symm).elim
    first | contradiction | exact (d e.symm).elim
  by_cases eq_finiteAgent : j = .finiteAgent
  · subst j
    refine ⟨0,?_⟩
    rintro ⟨⟨e,_⟩|⟨_,e⟩,_⟩
    · first | contradiction | exact (d e.symm).elim
    first | contradiction | exact (d e.symm).elim
  by_cases eq_benefit : j = .benefit
  · subst j
    intro p _ e _ _ a
    have y : J = p := Option.some.inj (show some J = some p from e)
    subst p
    exact a.1.elim (fun m => (by decide : some J ≠ some F) m.1) (fun m => Option.noConfusion m.1)
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem beyondFails (k : Key) (hk : k ∈ [Key.supply,Key.embodied,Key.finiteAgent]) : witness k := by
  have e : affected k = [Item.t11,Item.t14,Item.t16] := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with rfl|rfl|rfl <;> rfl
  apply finish _ _ e _ (beyondPass k hk)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  have z (n) : ¬(beyond k).a.Repairs (some J) n :=
    fun a => a.1.elim (fun m => (by decide : some J ≠ some F) m.1)
      (fun m => Option.noConfusion m.1)
  rcases l with rfl|rfl|rfl
  · exact fun h => z _ (h.2 i0 rfl).2.2
  · exact fun h => z _ (h.1 0)
  · rintro ⟨_,_,_,_,_,_,⟨_,h⟩,_⟩; exact h

abbrev oneNature : Setting := {good with a := {good.a with
  bears := fun p n t => n = false ∧ p = J ∧ 1 ≤ t
  divine := fun _ => False } }

theorem oneNaturePass : apart oneNature .divineBearer := by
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
  by_cases eq_assumes : j = .assumes
  · subst j
    exact fun _ e => ⟨rfl,rfl,e⟩
  by_cases eq_twoKinds : j = .twoKinds
  · subst j
    exact fun _ _ _ _ _ e => .inr e.1
  by_cases eq_license : j = .license
  · subst j
    intro p t
    exact .inl ⟨congrArg some t.2.1,rfl⟩
  by_cases eq_embodied : j = .embodied
  · subst j
    intro p z
    exact ⟨1,rfl,Option.some.inj (z.1.resolve_right (by nofun)),Nat.le_refl _⟩
  by_cases eq_sonAlone : j = .sonAlone
  · subst j
    exact fun _ _ t => t.2.1
  by_cases eq_divinity : j = .divinity
  · subst j
    exact fun _ _ _ t => (by decide : true ≠ false) t.1
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem oneNatureFails : witness .divineBearer := by
  have e : affected .divineBearer = [Item.t13,Item.t14] := rfl
  apply finish _ _ e _ (oneNaturePass)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl
  · intro g
    have z := (g.1.2.2.2 _ (Nat.le_refl _)).1 true
    exact (by decide : true ≠ false) (z.mpr (.inl rfl)).1
  · exact fun t => t.2.2.2

end Basis.Rooted.Local
