import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev missingReport : Setting := { model bright False with
    testimony := fun _ _ => False
    a := { scene bright False with
      event := False
      revives := fun _ _ _ => False
      livesAs := fun _ a _ => a = true
      throne := fun n => if n = 6 then some J else none
      judges := fun _ _ => False } }

theorem keep_missingReport : Keep missingReport [Key.report] := by
  exact {
    report := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [missingReport,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    trulyDead := .inr (fun _ _ _ _ => Bool.false_ne_true)
    restDay := .inr (Bool.false_ne_true)
    resurrection := .inr (fun _ _ h => (Bool.false_ne_true h).elim)
    divineLife := .inr (fun _ _ _ => rfl)
    permanent := .inr (fun _ _ h => (Bool.false_ne_true h).elim)
    installation := .inr (fun p h => by rw [h.1]; rfl)
    jurisdiction := .inr (fun _ e => (by cases e))
    succession := .inr (fun _ _ _ live => (Bool.false_ne_true live).elim)
    renew := .inr (fun n => n.elim)
    bodily := .inr (fun _ _ n => n.elim) }

theorem bad_missingReport : together [Key.report] [.t18,.t20,.t21,.t23] := by
  refine ⟨missingReport,keep_missingReport,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl
  · intro h
    exact Bool.false_ne_true (h.2 5 (Nat.le_refl _)).2
  · exact fun h => h.1 i0
  · exact fun h => (by decide : (none : Option Position) ≠ some J) (h 9 (by decide : 6 ≤ (9:Nat)))
  · rintro ⟨⟨_,no⟩,_⟩
    exact no

abbrev unreliable : Setting := { model bright False with
    a := { scene bright False with
      event := False
      revives := fun _ _ _ => False
      livesAs := fun _ a _ => a = true
      throne := fun n => if n = 6 then some J else none
      judges := fun _ _ => False } }

theorem keep_unreliable : Keep unreliable [Key.bodily] := by
  exact {
    bodily := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [unreliable,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    trulyDead := .inr (fun _ _ _ _ => Bool.false_ne_true)
    restDay := .inr (Bool.false_ne_true)
    resurrection := .inr (fun _ _ h => (Bool.false_ne_true h).elim)
    divineLife := .inr (fun _ _ _ => rfl)
    permanent := .inr (fun _ _ h => (Bool.false_ne_true h).elim)
    installation := .inr (fun p h => by rw [h.1]; rfl)
    jurisdiction := .inr (fun _ e => (by cases e))
    succession := .inr (fun _ _ _ live => (Bool.false_ne_true live).elim)
    renew := .inr (fun n => n.elim) }

theorem bad_unreliable : together [Key.bodily] [.t18,.t20,.t21,.t23] := by
  refine ⟨unreliable,keep_unreliable,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl
  · intro h
    exact Bool.false_ne_true (h.2 5 (Nat.le_refl _)).2
  · exact fun h => h.1 i0
  · exact fun h => (by decide : (none : Option Position) ≠ some J) (h 9 (by decide : 6 ≤ (9:Nat)))
  · rintro ⟨⟨_,no⟩,_⟩
    exact no

abbrev deniedEvent : Setting := { model bright False with
    a := { scene bright False with
      event := False
      revives := fun _ _ _ => False } }

theorem keep_deniedEvent : Keep deniedEvent [Key.resurrection] := by
  exact {
    resurrection := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [deniedEvent,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    renew := .inr (fun n => n.elim) }

theorem bad_deniedEvent : together [Key.resurrection] [.t23] := by
  refine ⟨deniedEvent,keep_deniedEvent,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · rintro ⟨⟨_,no⟩,_⟩
    exact no

end Basis.Focus
