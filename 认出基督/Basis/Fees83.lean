import Basis.Borrow83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant

abbrev cut (k : Key) : Setting := {good with a := {good.a with
  present := fun _ p => p = F ∨ k ≠ .presence
  human := fun _ => k ≠ .license
  authorized := fun p _ => p = some J ∨ (p = some F ∧ k = .sonAlone)
  bears := fun p n t => n = true ∨ ((p = J ∨ k = .sonAlone) ∧ 1 ≤ t)
  sends := fun i j => (i = i0 ∧ j ≠ i0) ∧ k ≠ .earlier
  address := fun (i : Agent) => if i = i2 ∧ k = .earlier then J else F
  turns := fun i => i = i0 ∧ k ≠ .penitent } }

/-- Even the thirty-five candidates not used by the 83, with their
exact definitions, remain true in each of the five counterexamples. -/
theorem allBut (k j) (d : j ≠ k) : check (cut k) j := by
  have h := complete j
  by_cases a0 : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases a1 : j = .earlier
  · subst j
    intro i
    apply Transport.change ((show network good from h) i)
    rintro _ _ ⟨s,m⟩
    exact ⟨s.imp (fun t => ⟨t,Ne.symm d⟩) (fun t => ⟨t,Ne.symm d⟩),
      fun u => ⟨⟨(m u).1,Ne.symm d⟩,(m u).2⟩⟩
  by_cases a2 : j = .ourFather
  · subst j
    change (if i0 = i2 ∧ k = Key.earlier then J else F) = F
    exact if_neg (fun e => absurd e.1 (by decide : i0 ≠ i2))
  by_cases a3 : j = .sameAddress
  · subst j
    intro i j e
    have g : k ≠ Key.earlier := e.2
    simp [cut,good,model,scene,g]
  by_cases a4 : j = .formerGlory
  · subst j
    exact ⟨false,⟨rfl,rfl⟩,.inl rfl,rfl,rfl,rfl⟩
  by_cases a5 : j = .presence
  · subst j
    exact fun _ _ _ _ => .inr (Ne.symm d)
  by_cases a6 : j = .divineBearer
  · subst j
    exact fun _ _ _ _ => .inl rfl
  by_cases a7 : j = .assumes
  · subst j
    exact fun _ e => .inr ⟨.inl rfl,e⟩
  by_cases a8 : j = .twoKinds
  · subst j
    intro p n t _ _ _
    change Bool at n
    cases n <;> first | exact .inl rfl | exact .inr rfl
  by_cases a9 : j = .supply
  · subst j
    have u : ∀ n, (cut k).a.Repairs (some J) n :=
      fun _ => ⟨.inl rfl,.inl (by decide : some J ≠ none)⟩
    exact fun _ _ => ⟨_,u _,u _,u _⟩
  by_cases a10 : j = .down
  · subst j
    exact fun _ _ _ l u => ⟨u.1,u.2.imp id (fun e => Nat.lt_of_le_of_lt l e)⟩
  by_cases a11 : j = .license
  · subst j
    exact fun _ _ => Ne.symm d
  by_cases a12 : j = .embodied
  · subst j
    rintro p ⟨u,_⟩
    exact ⟨1,.inr ⟨u.imp Option.some.inj And.right,by decide⟩⟩
  by_cases a13 : j = .sonAlone
  · subst j
    rintro p t (b|⟨r,_⟩)
    · contradiction
    exact r.resolve_right (Ne.symm d)
  by_cases a14 : j = .finiteAgent
  · subst j
    exact ⟨0,fun e => e.1.elim (by decide : (none : Option Position) ≠ some J)
      (fun z => absurd z.1 (by decide : (none : Option Position) ≠ some F))⟩
  by_cases a15 : j = .divinity
  · subst j
    exact fun _ _ _ _ => nofun
  by_cases a16 : j = .benefit
  · subst j
    intro p i n _ g _
    exact ⟨(Option.some.inj (show some J = some p from n)).symm,g⟩
  by_cases a17 : j = .divineLife
  · subst j
    exact fun _ _ _ => .inl rfl
  by_cases a18 : j = .parentMember
  · subst j
    exact fun _ _ e => h _ _ e.1
  by_cases a19 : j = .keepBody
  · subst j
    exact fun _ _ e => h _ _ e.1
  by_cases a20 : j = .apostle
  · subst j
    exact ⟨i0,⟨rfl,rfl⟩,.stay⟩
  by_cases a21 : j = .carry
  · subst j
    exact fun _ _ e => h _ _ e.1
  by_cases a22 : j = .penitent
  · subst j
    exact ⟨i0,(by decide : i0 ≠ i2),rfl,Ne.symm d⟩
  by_cases a23 : j = .forgive
  · subst j
    exact fun _ _ e => ⟨e.1,rfl⟩
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction

end Basis.Rooted
