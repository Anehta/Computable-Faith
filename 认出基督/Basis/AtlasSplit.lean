import Basis.AtlasConsequences
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

def unusual := [Key.onlySon, .supply, .sonAlone, .finiteAgent]

abbrev split (k : Key) : Setting := {good with a := {good.a with
  jesus := F
  named := fun _ => some F
  begotten := fun p => p = F ∧ k = .onlySon
  image := fun _ w => if k = .onlySon then w else false
  authorized := fun p _ => (p = some F ∧ (k = .onlySon ∨ k = .sonAlone)) ∨
    (p = none ∧ k = .finiteAgent)
  able := fun _ _ => True
  human := fun _ => False
  mission := fun p q => p = F ∧ q = S
  who := fun _ => some F
  heals := fun p _ => p = F
  throne := fun _ => none
  judges := fun _ _ => False } }

theorem splitPass (k : Key) (hk : k ∈ unusual) : apart (split k) k := by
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
  by_cases eq_namesake : j = .namesake
  · subst j; exact rfl
  by_cases eq_presence : j = .presence
  · subst j; exact fun _ _ _ _ => trivial
  by_cases eq_onlySon : j = .onlySon
  · subst j; exact fun _ e => (d e.2.symm).elim
  by_cases eq_childWord : j = .childWord
  · subst j; exact fun _ e => congrArg some e.1.symm
  by_cases eq_supply : j = .supply
  · subst j
    simp only [unusual,List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with rfl|rfl|rfl|rfl
    · exact fun _ => ⟨some F,fun _ _ => ⟨.inl ⟨rfl,.inl rfl⟩,trivial⟩⟩
    · contradiction
    · exact fun _ => ⟨some F,fun _ _ => ⟨.inl ⟨rfl,.inr rfl⟩,trivial⟩⟩
    · exact fun _ => ⟨none,fun _ _ => ⟨.inr ⟨rfl,rfl⟩,trivial⟩⟩
  by_cases eq_sonAlone : j = .sonAlone
  · subst j
    refine ⟨0,fun p z => ?_⟩
    rcases (z 0 (Nat.le_refl _)).1 with ⟨g,u⟩|⟨g,_⟩
    · exact ⟨Option.some.inj g,u.resolve_right (Ne.symm d)⟩
    · contradiction
  by_cases eq_finiteAgent : j = .finiteAgent
  · subst j
    refine ⟨0,fun p => ?_⟩
    rcases p.1 with ⟨g,_⟩|⟨_,u⟩
    · contradiction
    exact d u.symm
  by_cases eq_license : j = .license
  · subst j
    rintro p e (g|⟨g,_⟩)
    · contradiction
    · exact (by decide : F ≠ J) (e.1.symm.trans g)
  by_cases eq_icon : j = .icon
  · subst j
    intro _ e x y m
    change (if k = .onlySon then x else false) = (if k = .onlySon then y else false) at m
    rw [if_pos e.2,if_pos e.2] at m
    exact m
  by_cases eq_raiseGoal : j = .raiseGoal
  · subst j
    exact fun _ _ e _ h => absurd (e.1.symm.trans h.1) (by decide : F ≠ J)
  by_cases eq_divineBearer : j = .divineBearer
  · subst j; exact fun _ _ _ _ => .inl rfl
  by_cases eq_twoKinds : j = .twoKinds
  · subst j
    intro _ n _ _ _ _
    change Bool at n
    cases n <;> first | exact .inl rfl | exact .inr rfl
  by_cases eq_divinity : j = .divinity
  · subst j; exact fun _ _ _ _ => nofun
  by_cases eq_sendHelp : j = .sendHelp
  · subst j
    exact ⟨rfl,rfl⟩
  by_cases eq_sourceSpirit : j = .sourceSpirit
  · subst j
    exact fun _ a _ => a.2.1
  by_cases eq_sameVictim : j = .sameVictim
  · subst j
    exact fun _ _ _ => rfl
  by_cases eq_prisoner : j = .prisoner
  · subst j
    rfl
  by_cases eq_trulyDead : j = .trulyDead
  · subst j
    rintro p a b
    have g : F = p := Option.some.inj b
    subst p
    rintro (e|⟨e,_⟩) <;> contradiction
  by_cases eq_benefit : j = .benefit
  · subst j
    exact fun _ _ e _ _ _ => (Option.some.inj e).symm
  by_cases eq_honor : j = .honor
  · subst j
    exact fun a => absurd a.1 (by decide : F ≠ J)
  by_cases eq_installation : j = .installation
  · subst j
    exact fun a => absurd a.1 (by decide : F ≠ J)
  by_cases eq_report : j = .report
  · subst j
    exact fun a => absurd a.1 (by decide : F ≠ J)
  by_cases eq_permanent : j = .permanent
  · subst j
    rintro _ _ (e|⟨e,_⟩) <;> contradiction
  by_cases eq_returnPledge : j = .returnPledge
  · subst j
    exact fun a => absurd a.1 (by decide : F ≠ J)
  by_cases eq_succession : j = .succession
  · subst j
    exact fun _ _ _ e => Option.noConfusion e
  by_cases eq_jurisdiction : j = .jurisdiction
  · subst j
    exact fun _ e => Option.noConfusion e
  by_cases eq_revere : j = .revere
  · subst j
    exact fun _ _ _ => trivial
  by_cases eq_praise : j = .praise
  · subst j
    exact fun _ _ _ => Or.inr rfl
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

end Basis.Screen.ByQuestion
