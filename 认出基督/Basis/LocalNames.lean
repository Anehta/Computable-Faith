import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev splitName (k : Key) : Setting := {good with a := {good.a with
  jesus := F
  named := fun _ => if k = .namesake then some J else some F
  image := fun (p : Position) w => if p = J then w else false
  mission := fun p q => p = F ∧ q = S
  who := fun _ => some F
  heals := fun _ _ => False
  throne := fun _ => none
  judges := fun _ _ => False } }

theorem splitNamePass (k : Key) (h0 : k ∈ [Key.namesake,.childWord]) : apart (splitName k) k := by
  intro j m d
  have h := complete j
  have hk := h0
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
  · subst j
    exact if_neg (Ne.symm d)
  by_cases eq_childWord : j = .childWord
  · subst j
    have e : k = .namesake := (List.mem_cons.mp hk).resolve_right
      (fun u => d (List.mem_singleton.mp u).symm)
    exact if_pos e
  by_cases eq_icon : j = .icon
  · subst j
    rintro p z x y e
    change p = J at z
    subst p
    exact e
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
    intro p i e _ _ g
    have x : F = p := Option.some.inj e
    subst p
    exact g.1.elim (by decide : some F ≠ some J) (by decide : some F ≠ none)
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

theorem no18 : witness .namesake := by
  have e : affected .namesake = [Item.t05,Item.t06,Item.t07,Item.t11,Item.t13,Item.t14,Item.t15,Item.t16,Item.t19,Item.t20,Item.t21] := rfl
  apply finish _ _ e _ (splitNamePass .namesake (by decide))
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact fun g => (by decide : F ≠ J) g.1
  · rintro ⟨_,⟨_,_,_,_,h⟩,_⟩
    exact (by decide : F ≠ J) h.2.2
  · exact fun g => Bool.false_ne_true ((signal false).mp g)
  · rintro ⟨⟨_,_,h⟩,_⟩
    exact (by decide : F ≠ J) h.1
  · exact fun g => (by decide : J ≠ F) g.1.1
  · exact fun g => (g.1 0).1.elim (by decide : some F ≠ some J) (by decide : some F ≠ none)
  · exact fun g => (by decide : some F ≠ some J) g.1.1.2
  · rintro ⟨_,_,_,_,_,_,⟨_,g⟩,_⟩; exact g
  · exact fun g => (by decide : F ≠ J) g.1.1
  · exact fun g => g.1 i0
  · exact fun g => Option.noConfusion (g 6 (Nat.le_refl _))

theorem no36 : witness .childWord := by
  have e : affected .childWord = [Item.t05,Item.t06,Item.t07,Item.t11,Item.t12,Item.t13,Item.t14,Item.t15,Item.t16,Item.t19,Item.t20,Item.t21] := rfl
  apply finish _ _ e _ (splitNamePass .childWord (by decide))
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact fun g => (by decide : F ≠ J) g.1
  · rintro ⟨_,⟨_,_,_,_,h⟩,_⟩
    exact (by decide : F ≠ J) h.2.2
  · exact fun g => Bool.false_ne_true ((signal false).mp g)
  · rintro ⟨⟨_,_,h⟩,_⟩
    exact (by decide : F ≠ J) h.1
  · exact fun g => (by decide : some F ≠ some J) g.2.2.2.2
  · exact fun g => (by decide : J ≠ F) g.1.1
  · exact fun g => (g.1 0).1.elim (by decide : some F ≠ some J) (by decide : some F ≠ none)
  · exact fun g => (by decide : some F ≠ some J) g.1.1.2
  · rintro ⟨_,_,_,_,_,_,⟨_,g⟩,_⟩; exact g
  · exact fun g => (by decide : F ≠ J) g.1.1
  · exact fun g => g.1 i0
  · exact fun g => Option.noConfusion (g 6 (Nat.le_refl _))

end Basis.Rooted.Local
