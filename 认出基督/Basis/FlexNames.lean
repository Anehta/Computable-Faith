import Basis.Contrast
import Basis.Apart

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_sameChild : Setting := { model bright False with
  a := { scene bright False with
    conceived := true
    mother := fun _ => false
    virgin := fun _ _ => True
    beforeUnion := fun _ => True
    source := fun _ => S
    named := fun _ => some J } }

theorem flexible_sameChild : Alternative .sameChild := by
  refine ⟨alt_sameChild,?_,?_,?_⟩
  · exact {
      sameChild := Or.inl rfl
      namesake := Or.inr (rfl)
      mother := Or.inr (rfl)
      virgin := Or.inr (trivial)
      early := Or.inr (trivial)
      agency := Or.inr (rfl)
      childWord := Or.inr (rfl) }
  · exact {
      t12 := (⟨rfl,trivial,trivial,rfl,rfl⟩) }
  · exact (by decide : true ≠ false)

abbrev alt_presence : Setting := { model bright False with
  a := { scene bright False with
    present := fun _ p => p ≠ S } }

theorem flexible_presence : Alternative .presence := by
  refine ⟨alt_presence,?_,?_,?_⟩
  · exact {
      presence := Or.inl rfl }
  · exact {
      t06 := (⟨fun _ => (by decide : J ≠ S),⟨false,⟨rfl,rfl⟩,by decide,by decide,rfl,rfl,rfl⟩,(ordinary .t06).2.2⟩) }
  · exact fun h => h true S trivial rfl

abbrev alt_notOwnSource : Setting := { model bright False with
  a := { scene bright False with
    origin := fun _ q => q = S } }

theorem flexible_notOwnSource : Alternative .notOwnSource := by
  refine ⟨alt_notOwnSource,?_,?_,?_⟩
  · exact {
      notOwnSource := Or.inl rfl
      sourceHelp := Or.inr (rfl)
      sourceSpirit := Or.inr (rfl)
      justOne := Or.inr (fun _ _ a b => a.trans b.symm)
      relations := Or.inr (fun p d ne => (Test.witness False .relations p d ne).2.1) }
  · exact {
      t24 := (⟨rfl,rfl,⟨rfl,rfl⟩,S,⟨rfl,rfl,rfl⟩,fun _ h => h.1⟩) }
  · exact fun h => h S rfl

abbrev alt_notOwnSender : Setting := { model bright False with
  a := { scene bright False with
    mission := fun _ q => q = S } }

theorem flexible_notOwnSender : Alternative .notOwnSender := by
  refine ⟨alt_notOwnSender,?_,?_,?_⟩
  · exact {
      notOwnSender := Or.inl rfl
      sendHelp := Or.inr (rfl) }
  · exact {
      t24 := (⟨rfl,⟨rfl,rfl,rfl⟩,rfl,S,⟨⟨rfl,rfl,rfl⟩,rfl⟩,fun _ h => h.2⟩) }
  · exact fun h => h S rfl

abbrev alt_justOne : Setting := { model bright False with
  a := { scene bright False with
    origin := fun p q => p = F ∧ q ≠ F } }

theorem flexible_justOne : Alternative .justOne := by
  refine ⟨alt_justOne,?_,?_,?_⟩
  · exact {
      justOne := Or.inl rfl
      sourceHelp := Or.inr (⟨rfl,by decide⟩)
      sourceSpirit := Or.inr (⟨rfl,by decide⟩)
      notOwnSource := Or.inr (fun _ a => a.2 a.1)
      relations := Or.inr (fun _ k _ => ⟨rfl,k⟩) }
  · exact {
      t24 := (⟨rfl,⟨rfl,by decide⟩,⟨rfl,rfl⟩,S,⟨⟨rfl,by decide⟩,rfl,rfl⟩,fun _ h => h.2.2⟩) }
  · exact fun h => (by decide : S ≠ J) (h S J ⟨rfl,by decide⟩ ⟨rfl,by decide⟩)

end Basis.Audit
