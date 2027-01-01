import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_virgin : Setting := { model bright False with
  a := { scene bright False with
    virgin := fun _ _ => False } }

theorem drop_virgin : Lose .virgin .t12 := by
  refine ⟨w_virgin,?_,?_⟩
  · exact {
      virgin := Or.inl rfl }
  · exact fun h => h.2.1

abbrev w_mother : Setting := { model bright False with
  a := { scene bright False with
    mother := fun _ => true } }

theorem drop_mother : Lose .mother .t12 := by
  refine ⟨w_mother,?_,?_⟩
  · exact {
      mother := Or.inl rfl }
  · exact fun h => (by decide : true ≠ false) h.1

abbrev w_agency : Setting := { model bright False with
  a := { scene bright False with
    source := fun _ => F } }

theorem drop_agency : Lose .agency .t12 := by
  refine ⟨w_agency,?_,?_⟩
  · exact {
      agency := Or.inl rfl }
  · exact fun h => (by decide : F ≠ S) h.2.2.2.1

end Basis.Cert
