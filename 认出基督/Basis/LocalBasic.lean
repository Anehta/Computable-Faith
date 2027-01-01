import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev lower (k : Key) : Setting := {good with a := {good.a with
  before := fun (x : Nat) _ => x = 0 ∨ k = .bare
  real := fun _ (e : Nat) => e = 1
  present := fun _ p => p = F
  see := fun (e : Nat) w => if e = 0 then false else w
  image := fun _ _ => false
  worship := fun _ => False } }

theorem lowerPass (k : Key) (hk : k ∈ [Key.meet,.bare]) : apart (lower k) k := by
  intro j m d
  have h := complete j
  by_cases eq_meet : j = .meet
  · subst j
    have f : k = .bare := List.mem_singleton.mp (List.mem_cons.mp hk |>.resolve_left (Ne.symm d))
    exact fun _ _ _ x m => ⟨x,.inr f,.inr f,m⟩
  by_cases eq_bare : j = .bare
  · subst j
    exact fun _ _ x => x.resolve_right (Ne.symm d)
  by_cases eq_inhabitedWorld : j = .inhabitedWorld
  · subst j
    exact fun _ => ⟨(1:Nat),rfl⟩
  by_cases eq_formerGlory : j = .formerGlory
  · subst j
    exact ⟨false,⟨rfl,rfl⟩,rfl,rfl,rfl,rfl⟩
  by_cases eq_presence : j = .presence
  · subst j
    exact fun _ _ _ u => absurd u (by decide : (0:Nat) ≠ 1)
  by_cases eq_separate : j = .separate
  · subst j
    exact fun _ _ e => ⟨(1:Nat),e⟩
  by_cases eq_icon : j = .icon
  · subst j
    exact fun _ _ _ _ _ => rfl
  by_cases eq_revere : j = .revere
  · subst j
    exact fun _ _ z => (by decide : (0:Nat) ≠ 1) (z.2.1 false)
  by_cases eq_praise : j = .praise
  · subst j
    exact fun _ _ _ => Or.inr rfl
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem lowerFails (k : Key) (hk : k ∈ [Key.meet,Key.bare]) : witness k := by
  have e : affected k = [Item.t01,Item.t03,Item.t06,Item.t07,Item.t25] := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with rfl|rfl <;> rfl
  apply finish _ _ e _ (lowerPass k hk)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl|rfl|rfl
  · rintro ⟨_,g,_⟩
    exact (by decide : (0:Nat) ≠ 1) ((g.2.2.2 F).trans (g.2.1 false))
  · exact fun g => Bool.false_ne_true ((signal false).mp g.1)
  · exact fun g => (by decide : J ≠ F) (g.1 false)
  · exact fun g => Bool.false_ne_true ((signal false).mp g)
  · exact fun g => g.1.1

abbrev blur : Setting := {good with a := {good.a with
  see := fun _ _ => false
  image := fun _ _ => false } }

theorem blurPass : apart blur .separate := by
  intro j m d
  have h := complete j
  by_cases eq_meet : j = .meet
  · subst j
    intro q i
    cases i with
    | discerns x y => exact fun _ _ z => (z rfl).elim
    | actual t => exact (show Source.four good from h) _ (@Source.Test.actual good.a t)
    | positive g a => exact (show Source.four good from h) _ (@Source.Test.positive good.a _ a)
    | offers x y => exact (show Source.four good from h) _ (@Source.Test.offers good.a x y)
  by_cases eq_icon : j = .icon
  · subst j
    exact fun _ _ _ _ _ => rfl
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem blurFails : witness .separate := by
  have e : affected .separate = [Item.t03,Item.t07] := rfl
  apply finish _ _ e _ (blurPass)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl
  · exact fun g => Bool.false_ne_true ((signal false).mp g.1)
  · exact fun g => Bool.false_ne_true ((signal false).mp g)

end Basis.Rooted.Local
