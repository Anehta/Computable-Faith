import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev differentBody (k : Key) : Setting := {good with a := {good.a with
  body := fun (i : Agent) => decide (i = i1)
  rite := fun (i : Agent) => decide (i = i1)
  sends := fun i j => (i = i0 ∧ j ≠ i0) ∧ k ≠ .earlier
  address := fun (i : Agent) => if i = i2 ∧ k = Key.earlier then J else F } }

theorem differentBodyPass (k : Key) (hk : k ∈ [Key.earlier,.keepBody]) : apart (differentBody k) k := by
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
  by_cases eq_earlier : j = .earlier
  · subst j
    intro i
    apply Transport.change ((show network good from h) i)
    rintro _ _ ⟨s,m⟩
    exact ⟨s.imp (fun t => ⟨t,Ne.symm d⟩) (fun t => ⟨t,Ne.symm d⟩),
      fun u => ⟨⟨(m u).1,Ne.symm d⟩,(m u).2⟩⟩
  by_cases eq_ourFather : j = .ourFather
  · subst j
    change (if i0 = i2 ∧ k = Key.earlier then J else F) = F
    exact if_neg (fun e => absurd e.1 (by decide : i0 ≠ i2))
  by_cases eq_sameAddress : j = .sameAddress
  · subst j
    intro a b e
    have g : k ≠ Key.earlier := e.2
    simp [differentBody,good,model,scene,g]
  by_cases eq_keepBody : j = .keepBody
  · subst j
    intro i j e
    exact absurd (List.mem_singleton.mp ((List.mem_cons.mp hk).resolve_left e.2)) (Ne.symm d)
  by_cases eq_apostle : j = .apostle
  · subst j
    exact ⟨i0,⟨rfl,rfl⟩,.stay⟩
  by_cases eq_carry : j = .carry
  · subst j
    exact fun _ _ e => h _ _ e.1
  by_cases eq_oneRite : j = .oneRite
  · subst j
    exact fun _ _ _ _ e => e
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem no10 : witness .earlier := by
  have e : affected .earlier = [Item.t02,Item.t27,Item.t28,Item.t29] := rfl
  apply finish _ _ e _ (differentBodyPass .earlier (by decide))
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl|rfl
  · exact fun g => (by decide : J ≠ F) (g.1 i2)
  · rintro ⟨⟨_,h,_⟩,_⟩
    exact Bool.false_ne_true ((h i0 (by decide : i0 ≠ i2)).trans (h i1 (by decide : i1 ≠ i2)).symm)
  · intro h
    obtain ⟨i,_,⟨_,e⟩|⟨e,_⟩,t⟩ := h.2 true
    · contradiction
    change i = i1 at e
    subst i
    exact Bool.false_ne_true t.symm
  · rintro ⟨⟨_,h,_⟩,_⟩
    exact Bool.false_ne_true ((h i0 (by decide : i0 ≠ i2)).trans (h i1 (by decide : i1 ≠ i2)).symm)

theorem no97 : witness .keepBody := by
  have e : affected .keepBody = [Item.t27,Item.t28,Item.t29] := rfl
  apply finish _ _ e _ (differentBodyPass .keepBody (by decide))
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl
  · rintro ⟨⟨_,h,_⟩,_⟩
    exact Bool.false_ne_true ((h i0 (by decide : i0 ≠ i2)).trans (h i1 (by decide : i1 ≠ i2)).symm)
  · intro h
    obtain ⟨i,_,⟨_,e⟩|⟨e,_⟩,t⟩ := h.2 true
    · contradiction
    change i = i1 at e
    subst i
    exact Bool.false_ne_true t.symm
  · rintro ⟨⟨_,h,_⟩,_⟩
    exact Bool.false_ne_true ((h i0 (by decide : i0 ≠ i2)).trans (h i1 (by decide : i1 ≠ i2)).symm)

end Basis.Rooted.Local
