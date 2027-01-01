import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev guide (k : Key) : Setting := {good with a := {good.a with
  helper := F
  origin := fun p q => p = F ∧ q = F ∧ k ≠ .sourceHelp
  mission := fun p q => p = J ∧ q = F ∧ k ≠ .sendHelp
  source := fun _ => F
  moved := fun p _ => p = F
  behind := fun _ _ => True } }

theorem guidePass (k : Key) (hk : k ∈ [Key.sourceHelp,.sourceSpirit,.sendHelp]) : apart (guide k) k := by
  intro j m d
  have h := complete j
  have nok : k ≠ .sourceHelp → k ≠ .sourceSpirit → k ≠ .sendHelp → False := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    exact fun x y z => z ((hk.resolve_left x).resolve_left y)
  by_cases eq_meet : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases eq_agency : j = .agency
  · subst j
    rfl
  by_cases eq_sourceHelp : j = .sourceHelp
  · subst j
    exact ⟨rfl,rfl,Ne.symm d⟩
  by_cases eq_sendHelp : j = .sendHelp
  · subst j
    exact ⟨rfl,rfl,Ne.symm d⟩
  by_cases eq_sourceSpirit : j = .sourceSpirit
  · subst j
    intro p a b
    exact (nok (a.2.2) (Ne.symm d) b.2.2).elim
  by_cases eq_inspire : j = .inspire
  · subst j
    rfl
  by_cases eq_sourceText : j = .sourceText
  · subst j
    exact fun _ _ => trivial
  by_cases eq_chainText : j = .chainText
  · subst j
    apply Transport.change (show Transport.record good from h)
    exact fun _ _ g => ⟨g.1,fun _ _ => trivial⟩
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem guideFails (k : Key) (hk : k ∈ [Key.sourceHelp,Key.sourceSpirit,Key.sendHelp]) : witness k := by
  have e : affected k = [Item.t12,Item.t24,Item.t26] := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with rfl|rfl|rfl <;> rfl
  apply finish _ _ e _ (guidePass k hk)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl
  · exact fun t => (by decide : F ≠ S) t.2.2.2.1
  · exact fun t => (by decide : F ≠ S) t.1
  · exact fun t => (by decide : S ≠ F) t.2.1

end Basis.Rooted.Local
