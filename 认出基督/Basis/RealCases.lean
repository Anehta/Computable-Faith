import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev unreal : Setting := { model bright False with
    a := { scene bright False with
      positive := fun q => ∀ x, ¬q x } }

theorem keep_unreal : Keep unreal [Key.goodExample] := by
  exact {
    goodExample := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact (p z h).elim
    | discerns a b => simpa [unreal,model,scene,dim,bright] using h
    | offers => exact .inl rfl) }

theorem bad_unreal : together [Key.goodExample] [.t08] := by
  refine ⟨unreal,keep_unreal,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · exact fun h => h.2.2.2.2 (fun _ => False) (fun _ n => n)

abbrev flatView : Setting := { model bright False with
    a := { scene bright False with
      see := fun _ _ => false
      image := fun _ _ => false } }

theorem keep_flatView : Keep flatView [Key.separate] := by
  exact {
    separate := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => exact (h rfl).elim
    | offers => exact .inl rfl)
    icon := .inr (fun _ _ _ _ _ => rfl) }

theorem bad_flatView : together [Key.separate] [.t07] := by
  refine ⟨flatView,keep_flatView,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · intro h
    have e := Information.constant_on_fibers (h (· = true)) (show
      flatView.a.image J true = flatView.a.image J false from rfl)
    exact Bool.false_ne_true (Eq.mp e rfl)

end Basis.Focus
