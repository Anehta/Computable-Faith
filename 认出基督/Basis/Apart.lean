import Basis.Indirect

namespace Basis.Audit
open Cert Canon.Free Variant

theorem ordinary : (scene bright False).Full :=
  from_principles _ (Test.witness False)

abbrev birth : Setting := {model bright False with
  a := {scene bright False with
    conceived := true
    named := fun c => if c then some J else none } }

theorem birthOK : birth.a.Full :=
  all { t12 := ⟨rfl,⟨rfl,rfl⟩,⟨rfl,rfl⟩,rfl,rfl⟩ }

theorem not_namesake : ¬Direct .namesake := by
  intro h
  cases h birth birthOK
theorem not_mother : ¬Direct .mother :=
  fun h => (by decide : true ≠ false) (h _ birthOK)
theorem not_virgin : ¬Direct .virgin :=
  fun h => (by decide : true ≠ false) (h _ birthOK).2
theorem not_early : ¬Direct .early :=
  fun h => (by decide : true ≠ false) (h _ birthOK).1
theorem not_agency : ¬Direct .agency :=
  fun h => (by decide : F ≠ S) (h _ birthOK)

abbrev up : Setting := {model bright False with
  a := {scene bright False with ascends := fun _ _ => True} }

theorem not_returnPledge : ¬Direct .returnPledge := by
  have ok : Ends up := {t19 := ⟨trivial,(ordinary .t19).2⟩}
  exact fun h => (by decide : F ≠ J) (h _ (all ok) F trivial).1

abbrev early : Setting := {model bright False with
  a := {scene bright False with
    throne := fun t => if t = 5 then some F else some J
    coming := 5
    appears := fun _ _ => True} }

theorem not_jurisdiction : ¬Direct .jurisdiction := by
  have ok : Ends early := {
    t19 := ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,rfl,trivial⟩
    t21 := by
      intro t le
      change 6 ≤ t at le
      exact if_neg (by omega)
    t31 := ⟨by decide,(ordinary .t31).2⟩ }
  intro h
  have a := h _ (all ok) F rfl i1 (.inr ⟨rfl,rfl⟩)
  exact a.elim (fun l => (by decide : F ≠ J) l.1) (fun r => r.2)

abbrev extra : Setting := {model bright False with
  a := {scene bright False with sends := fun _ _ => True} }

theorem not_keepBody : ¬Direct .keepBody := by
  have ok : Ends extra := {
    t28 := ⟨fun i m => ⟨m,i0,⟨rfl,rfl⟩,.step (.stay) trivial⟩,(ordinary .t28).2⟩ }
  exact fun h => (by decide : true ≠ false) (h _ (all ok) i2 i0 trivial (by decide))

abbrev outside : Setting := {model bright False with
  a := {scene bright False with first := i2,body := fun _ => false} }

theorem not_dedicated : ¬Direct .dedicated := by
  have ok : Ends outside := {
    t27 := ⟨⟨false,fun _ _ => rfl,fun _ h => (h i0 (by decide)).symm⟩,
      i0,i1,by decide,by decide,by decide,rfl,by decide⟩
    t28 := by
      refine ⟨(ordinary .t28).1,?_⟩
      intro x
      obtain ⟨i,m,s,_⟩ := (ordinary .t28).2 x
      exact ⟨i,m,s,rfl⟩ }
  exact fun h => h _ (all ok) rfl

end Basis.Audit
