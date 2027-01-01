import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev noSeat (k : Key) : Setting := {good with a := {good.a with
  ascends := fun p t => p = J ∧ t = 6 ∧ k ≠ .ascentRecord
  seat := fun p t => p = J ∧ t = 6 ∧ k ≠ .ascentRecord ∧ k ≠ .honor
  throne := fun t => if 6 ≤ t ∧ k ≠ .ascentRecord ∧ k ≠ .honor ∧ k ≠ .installation then some J else none
  judges := fun _ _ => k ≠ .ascentRecord ∧ k ≠ .honor ∧ k ≠ .installation } }

theorem noSeatPass (k : Key) : apart (noSeat k) k := by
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
  by_cases eq_ascentRecord : j = .ascentRecord
  · subst j
    exact ⟨rfl,rfl,Ne.symm d⟩
  by_cases eq_honor : j = .honor
  · subst j
    exact fun z => ⟨rfl,rfl,z.2.2,Ne.symm d⟩
  by_cases eq_installation : j = .installation
  · subst j
    intro z
    exact if_pos ⟨Nat.le_refl 6,z.2.2.1,z.2.2.2,Ne.symm d⟩
  by_cases eq_report : j = .report
  · subst j
    exact fun z => h ⟨z.1,z.2.1⟩
  by_cases eq_returnPledge : j = .returnPledge
  · subst j
    exact fun _ => ⟨rfl,rfl,rfl⟩
  by_cases eq_jurisdiction : j = .jurisdiction
  · subst j
    intro p e _ _ _
    change (if 6 ≤ (6:Nat) ∧ k ≠ .ascentRecord ∧ k ≠ .honor ∧ k ≠ .installation then some J else none) = some p at e
    split at e
    · rename_i u; exact u.2
    contradiction
  by_cases eq_succession : j = .succession
  · subst j
    intro p t g b _
    change (if 6 ≤ t ∧ k ≠ .ascentRecord ∧ k ≠ .honor ∧ k ≠ .installation then some J else none) = some p at b
    split at b
    · rename_i z; exact (if_pos ⟨Nat.le.step g,z.2⟩).trans b
    contradiction
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem noSeatFails (k : Key) (hk : k ∈ [Key.ascentRecord,Key.honor,Key.installation]) : witness k := by
  have e : affected k = [Item.t19,Item.t20,Item.t21] := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with rfl|rfl|rfl <;> rfl
  apply finish _ _ e _ (noSeatPass k)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  have cut : ¬(k ≠ .ascentRecord ∧ k ≠ .honor ∧ k ≠ .installation) := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    exact fun ⟨x,y,z⟩ => z ((hk.resolve_left x).resolve_left y)
  have no (t) : (noSeat k).a.throne t ≠ some J := by
    change (if 6 ≤ t ∧ k ≠ .ascentRecord ∧ k ≠ .honor ∧ k ≠ .installation then some J else none) ≠ some J
    simp [cut]
  rcases l with rfl|rfl|rfl
  · intro t
    exact no 6 t.2.2.1
  · intro t
    exact cut (t.1 i0)
  · intro t
    exact no 6 (t _ (Nat.le_refl _))

abbrev noShow : Setting := {good with a := {good.a with
  appears := fun _ _ => False
  judges := fun _ _ => False } }

theorem noShowPass : apart noShow .returnPledge := by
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
  by_cases eq_jurisdiction : j = .jurisdiction
  · subst j
    exact fun _ _ f => f.elim
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem noShowFails : witness .returnPledge := by
  have e : affected .returnPledge = [Item.t19,Item.t20] := rfl
  apply finish _ _ e _ (noShowPass)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl
  · exact fun q => q.2.2.2
  · exact fun q => q.1 i0

end Basis.Rooted.Local
