import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev unmatched : Setting := { model bright False with
    a := { scene bright False with
      spirit := J
      dwells := fun _ _ => True
      revives := fun _ _ _ => True } }

theorem keep_unmatched : Keep unmatched [Key.sourceSpirit] := by
  exact {
    sourceSpirit := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [unmatched,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    guest := .inr (fun _ _ => trivial)
    renew := .inr (fun _ _ _ => trivial) }

theorem bad_unmatched : together [Key.sourceSpirit] [.t08,.t12,.t22,.t26] := by
  refine ⟨unmatched,keep_unmatched,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl
  · exact fun h => h.1.2.2 rfl
  · exact fun h => (by decide : S ≠ J) h.2.2.2.1
  · exact fun h => h.2.2.1 rfl
  · exact fun h => (by decide : J ≠ S) h.2.1.1

abbrev secondOrigin : Setting := { model bright False with
    a := { scene bright False with
      spirit := J
      dwells := fun _ _ => True
      revives := fun _ _ _ => True
      origin := fun p q => p = F ∧ q ≠ F } }

theorem keep_secondOrigin : Keep secondOrigin [Key.justOne] := by
  exact {
    justOne := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [secondOrigin,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    guest := .inr (fun _ _ => trivial)
    renew := .inr (fun _ _ _ => trivial)
    sourceHelp := .inr (⟨rfl,(by decide : S ≠ F)⟩)
    sourceSpirit := .inr (⟨rfl,(by decide : J ≠ F)⟩)
    notOwnSource := .inr (fun _ h => h.2 h.1)
    relations := .inr (fun _ h _ => ⟨rfl,h⟩) }

theorem bad_secondOrigin : together [Key.justOne] [.t08,.t12,.t22,.t26] := by
  refine ⟨secondOrigin,keep_secondOrigin,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl
  · exact fun h => h.1.2.2 rfl
  · exact fun h => (by decide : S ≠ J) h.2.2.2.1
  · exact fun h => h.2.2.1 rfl
  · exact fun h => (by decide : J ≠ S) h.2.1.1

end Basis.Focus
