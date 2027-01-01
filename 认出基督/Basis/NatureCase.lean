import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev noDeity : Setting := { model bright False with
    a := { scene bright False with
      bears := fun p a t => p = J ∧ a = false ∧ 1 ≤ t
      divine := fun _ => False
      livesAs := fun _ a t => a = false ∧ 5 ≤ t } }

theorem keep_noDeity : Keep noDeity [Key.divineBearer] := by
  exact {
    divineBearer := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noDeity,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    bodily := .inr (fun _ _ h => ⟨rfl,by rw [h.2]; decide⟩)
    restDay := .inr (fun h => (by decide : ¬5 ≤ (4:Nat)) h.2)
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ h => (Bool.false_ne_true h.2.1.symm).elim)
    permanent := .inr (fun _ _ h => ⟨h.1,Nat.le.step h.2⟩)
    succession := .inr (by
    intro p t e _
    by_cases k : 6 ≤ t
    · have f : 6 ≤ t+1 := by omega
      simpa [noDeity,model,scene,bright,f,k] using e
    · simp [noDeity,model,scene,k] at e)
    assumes := .inr (fun _ ge => ⟨rfl,rfl,ge⟩)
    twoKinds := .inr (fun _ _ _ h => .inr h.2.1)
    embodied := .inr (by
    intro p h
    have e : p = J := Option.some.inj ((h.resolve_right (fun g => by cases g)).1)
    exact ⟨1,e,rfl,Nat.le_refl _⟩)
    sonAlone := .inr (fun _ _ h => h.1)
    divinity := .inr (fun _ _ h => (Bool.false_ne_true h.2.1.symm).elim)
    trulyDead := .inr (by
    intro r _ g _ h
    change r = 3 at g
    subst r
    exact (by decide : ¬5 ≤ (3:Nat)) h.2) }

theorem bad_noDeity : together [Key.divineBearer] [.t14,.t18] := by
  refine ⟨noDeity,keep_noDeity,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.2.2.2
  · exact fun h => Bool.false_ne_true h.1.1.1.symm

end Basis.Focus
