import Basis.SonPrice

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

variable (r : Option Nat → Nat → Prop)

def away : Option Nat → Nat → Prop
  | none, _ => False
  | some p, n => n ≤ p
def scatter : Option Nat → Nat → Prop
  | none, _ => False
  | some p, n => 1 ≤ p ∧ p ≤ 3 ∧ n ≠ p

theorem unchanged (s : Scale) (joint : batch s (offer r)) (outside : ∃ n, ¬r none n)
    (no : ¬allTests r) : ∀ i ∈ menu, i ≠ Key.embodied → test s (offer r) i := by
  intro k m d
  have h := larger _ oneOnly
  have same := h k m
  by_cases isSupply : k = .supply
  · subst k; exact joint
  by_cases isRank : k = .sonAlone
  · subst k; exact fun p e => (no ⟨some p,fun i => (e i).1⟩).elim
  by_cases isAgent : k = .finiteAgent
  · subst k; obtain ⟨n,t⟩ := outside
    exact ⟨n,fun u => t u.1⟩
  by_cases isPaid : k = .benefit
  · subst k; exact fun _ _ _ _ _ _ => trivial
  by_cases eq_meet : k = .meet
  · subst k
    intro q i
    apply (show Source.four (offer lone) from same) q
    cases i with
    | actual t => exact @Source.Test.actual (offer lone).a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns (offer lone).a x y
    | offers x y => exact @Source.Test.offers (offer lone).a x y
  cases k <;> rename_i l <;> cases l <;>
    first | exact same | contradiction | exact absurd m (by decide)

theorem noOne (s : Scale) (joint : batch s (offer r)) (outside : ∃ n, ¬r none n)
    (no : ¬allTests r) :
    (∀ i ∈ menu, i ≠ Key.embodied → test s (offer r) i) ∧ ¬(offer r).a.goal .t14 ∧
      (offer r).a.ascent ≤ (offer r).a.coming := by
  exact ⟨unchanged r s joint outside no,fun h => no ⟨_,fun i => (h.1 i).1⟩,(by decide : 6 ≤ (9:Nat))⟩

theorem changeForever :
    (∀ i ∈ menu, i ≠ Key.embodied → test .finite (offer away) i) ∧ ¬(offer away).a.goal .t14 ∧
      (offer away).a.ascent ≤ (offer away).a.coming := by
  apply noOne away .finite _ ⟨0,id⟩
  · rintro ⟨_|p,h⟩
    · exact h 0
    exact Nat.not_succ_le_self p (h _)
  · exact fun k => ⟨some k,fun _ e => ⟨e,trivial⟩⟩

theorem missOne :
    (∀ i ∈ menu, i ≠ Key.embodied → test .pair (offer scatter) i) ∧ ¬(offer scatter).a.goal .t14 ∧
      (offer scatter).a.ascent ≤ (offer scatter).a.coming := by
  apply noOne scatter .pair _ ⟨0,id⟩
  · rintro ⟨_|p,h⟩
    · exact h 0
    exact (h p).2.2 rfl
  · intro i j
    have pick : ∃ p : Nat, 1 ≤ p ∧ p ≤ 3 ∧ i ≠ p ∧ j ≠ p := by
      by_cases h : i ≠ 1 ∧ j ≠ 1
      · exact ⟨1,by omega⟩
      by_cases g : i ≠ 2 ∧ j ≠ 2
      · exact ⟨2,by omega⟩
      exact ⟨3,by omega⟩
    obtain ⟨p,a,b,c,d⟩ := pick
    exact ⟨some p,⟨⟨a,b,by omega⟩,trivial⟩,⟨⟨a,b,c⟩,trivial⟩,⟨⟨a,b,d⟩,trivial⟩⟩

theorem essential (s : Scale) :
    ∃ v, (∀ i ∈ menu, i ≠ Key.embodied → test s v i) ∧ ¬v.a.goal .t14 ∧
      v.a.ascent ≤ v.a.coming := by
  cases s
  · exact ⟨_,missOne⟩
  · exact ⟨_,changeForever⟩

end Basis.Sonship
