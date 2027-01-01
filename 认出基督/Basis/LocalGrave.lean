import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev grave (k : Key) : Setting := {good with a := {good.a with
  buried := fun _ => k ≠ .grave
  who := fun (r : Nat) => if k = .prisoner ∨ (r = 4 ∧ k = .sameVictim) then none else some J } }

theorem gravePass (k : Key) : apart (grave k) k := by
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
  by_cases eq_grave : j = .grave
  · subst j
    exact Ne.symm d
  by_cases eq_prisoner : j = .prisoner
  · subst j
    exact if_neg (fun t => t.elim (Ne.symm d) (fun e => (by decide : (1:Nat) ≠ 4) e.1))
  by_cases eq_sameVictim : j = .sameVictim
  · subst j
    intro x y _
    have q : k ≠ .sameVictim := Ne.symm d
    simp [grave,q]
  by_cases eq_trulyDead : j = .trulyDead
  · subst j
    intro p _ e
    change (if k = .prisoner ∨ (3 = (4:Nat) ∧ k = .sameVictim) then none else some J) = some p at e
    split at e
    · contradiction
    have a : J = p := Option.some.inj e
    subst p
    exact (show ¬ good.a.lives J 3 from h J rfl rfl)
  by_cases eq_benefit : j = .benefit
  · subst j
    intro p i e _ b _
    change (if k = .prisoner ∨ (3 = (4:Nat) ∧ k = .sameVictim) then none else some J) = some p at e
    split at e
    · contradiction
    exact ⟨(Option.some.inj e).symm,b⟩
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem graveFails (k : Key) (hk : k ∈ [Key.grave,Key.prisoner,Key.sameVictim]) : witness k := by
  have e : affected k = [Item.t15,Item.t16] := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with rfl|rfl|rfl <;> rfl
  apply finish _ _ e _ (gravePass k)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  have no : ∀ p, (grave k).a.buried (grave k).a.grave → (grave k).a.who (grave k).a.grave ≠ some p := by
    intro p m e
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    have f : k = .prisoner ∨ (4 = (4:Nat) ∧ k = .sameVictim) :=
      (hk.resolve_left m).imp id (fun d => ⟨rfl,d⟩)
    have c : (grave k).a.who (grave k).a.grave = none := if_pos f
    exact Option.noConfusion (c.symm.trans e)
  rcases l with rfl|rfl
  · exact fun t => no J t.1.2.2.2.1 t.1.2.2.2.2
  · rintro ⟨p,_,_,_,a,b,_⟩
    exact no p a b

end Basis.Rooted.Local
