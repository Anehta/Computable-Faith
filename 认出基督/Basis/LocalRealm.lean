import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev noExample (k : Key) : Setting := {good with a := {good.a with
  real := fun _ _ => k ≠ .inhabitedWorld
  positive := fun q => k = .goodExample ∧ ∀ x, ¬q x
  present := fun _ p => p = F ∨ k ≠ .inhabitedWorld
  worship := fun _ => False } }

theorem noExamplePass (k : Key) (hk : k ∈ [Key.inhabitedWorld,.goodExample]) : apart (noExample k) k := by
  intro j m d
  have h := complete j
  by_cases eq_meet : j = .meet
  · subst j
    intro q u
    cases u with
    | actual => exact fun _ _ x => ⟨(0:Nat),⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,x⟩
    | positive _ p => exact fun _ y h => (p.2 y h).elim
    | discerns x y => exact (show Source.four good from h) _ (@Source.Test.discerns good.a x y)
    | offers x y => exact (show Source.four good from h) _ (@Source.Test.offers good.a x y)
  by_cases eq_inhabitedWorld : j = .inhabitedWorld
  · subst j
    exact fun _ => ⟨(0:Nat),Ne.symm d⟩
  by_cases eq_goodExample : j = .goodExample
  · subst j
    exact fun _ t => absurd t.1 (Ne.symm d)
  by_cases eq_presence : j = .presence
  · subst j
    exact fun _ _ _ e => .inr e
  by_cases eq_formerGlory : j = .formerGlory
  · subst j
    exact ⟨false,⟨rfl,rfl⟩,.inl rfl,rfl,rfl,rfl⟩
  by_cases eq_revere : j = .revere
  · subst j
    intro _ _ g
    have e := (List.mem_cons.mp hk).resolve_left (g.2.1 false)
    exact g.2.2.1 (fun _ => False) ⟨List.mem_singleton.mp e,fun _ => id⟩
  by_cases eq_praise : j = .praise
  · subst j
    exact fun _ _ _ => .inr rfl
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem no6 : witness .inhabitedWorld := by
  have e : affected .inhabitedWorld = [Item.t01,Item.t06,Item.t25] := rfl
  apply finish _ _ e _ (noExamplePass .inhabitedWorld (by decide))
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl
  · rintro ⟨_,g,_⟩; exact g.2.1 false rfl
  · exact fun g => (g.1 false).elim (by decide : J ≠ F) (fun e => e rfl)
  · exact fun g => g.1.1

theorem no8 : witness .goodExample := by
  have e : affected .goodExample = [Item.t01,Item.t25] := rfl
  apply finish _ _ e _ (noExamplePass .goodExample (by decide))
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl
  · rintro ⟨_,g,_⟩; exact g.2.2.1 (fun _ => False) ⟨rfl,fun _ => id⟩
  · exact fun g => g.1.1

abbrev noWorld : Setting := {good with a := {good.a with
  W := Empty
  real := fun _ _ => False
  before := fun _ _ => False
  positive := fun _ => False
  offer := fun _ _ _ => False
  see := fun _ _ => false
  image := fun _ _ => false
  present := fun _ _ => False
  prior := fun _ => False
  gloryBefore := fun _ _ _ => False
  worship := fun _ => False } }

theorem noWorldPass : apart noWorld .formerGlory := by
  intro j m d
  have h := complete j
  by_cases eq_meet : j = .meet
  · subst j
    intro q u
    cases u with
    | actual x => cases x
    | positive _ p => exact p.elim
    | discerns x => cases x
    | offers => exact fun _ _ g => g.elim
  by_cases eq_bare : j = .bare
  · subst j
    exact fun _ _ h => h.elim
  by_cases eq_inhabitedWorld : j = .inhabitedWorld
  · subst j
    exact fun e => nomatch e
  by_cases eq_goodExample : j = .goodExample
  · subst j
    exact fun _ g => g.elim
  by_cases eq_presence : j = .presence
  · subst j
    exact fun e => nomatch e
  by_cases eq_separate : j = .separate
  · subst j
    exact fun e => nomatch e
  by_cases eq_icon : j = .icon
  · subst j
    exact fun _ _ e => nomatch e
  by_cases eq_revere : j = .revere
  · subst j
    exact fun _ _ c => c.1 (0:Nat)
  by_cases eq_praise : j = .praise
  · subst j
    exact fun _ _ _ => .inr rfl
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem noWorldFails : witness .formerGlory := by
  have e : affected .formerGlory = [Item.t01,Item.t06,Item.t25] := rfl
  apply finish _ _ e _ (noWorldPass)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl
  · rintro ⟨_,g,_⟩; exact g.1 (0:Nat)
  · rintro ⟨_,⟨w,_⟩,_⟩; cases w
  · exact fun g => g.1.1

end Basis.Rooted.Local
