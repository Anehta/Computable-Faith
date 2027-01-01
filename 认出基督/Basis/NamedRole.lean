import Basis.Ties

namespace Basis.Ties
open Threefold Chain Seven
set_option maxHeartbeats 5500000
set_option maxRecDepth 4600

section
variable (r : RelationOn Who) (s : RelationOn Job)

abbrev world : World where
  b := {
    v := Variant.good
    R := Unit
    m := fun _ => ()
    X := Prop
    person := fun _ => side r .candidate .candidate
    candidate := side r .candidate .candidate
    other := fun _ _ => none
    authority := fun _ _ => True
    reply := fun _ => False }
  david := ()
  song := ()

abbrev apart : File where
  body := {
    world := world r
    Service := Prop
    mission := side s .empowered .empowered
    empowered := fun x m => x = side r .candidate .empowered ∧ m = side s .empowered .empowered
    mandated := fun x m => x = side r .candidate .charged ∧ m = side s .empowered .charged
    delivered := fun x m => x = side r .candidate .speaking ∧ m = side s .empowered .speaking
    priest := fun x _ => x = side r .candidate .priest }
  actor := side r .candidate
  service := side s .empowered

theorem reading :
    agrees r (cast (apart r s)) ∧ agrees s (subject (apart r s)) ∧
    ∀ i, statement (apart r s) i := by
  have a : cast (apart r s) = side r .candidate := by funext j; cases j <;> rfl
  have b : subject (apart r s) = side s .empowered := by funext j; cases j <;> rfl
  rw [a,b]
  refine ⟨separates _ _,separates _ _,?_⟩
  intro i
  cases i with
  | ascend => exact ⟨rfl,rfl⟩
  | alive => exact (Casebook.allKeys .report) ⟨rfl,rfl⟩
  | forever => exact Casebook.allKeys .permanent
  | honor => exact Casebook.allKeys .honor
  | enter => exact Casebook.allKeys .installation
  | reign => exact Casebook.allKeys .succession
  | song | oath | priest => rfl
  | power | order | sent => exact ⟨rfl,rfl⟩
  | retain => exact fun _ _ u _ => u

theorem exact :
    joinedCase r s ↔ joined r .candidate ∧ joined s .empowered := by
  constructor
  · intro all
    obtain ⟨p,q,u⟩ := reading r s
    obtain ⟨⟨m,⟨a,b⟩,⟨c,d⟩,e,f⟩,⟨t,h⟩,_⟩ := all _ p q u
    have z : side r .candidate .candidate = side r .candidate .priest :=
      h t (Nat.le_refl _)
    constructor
    · intro j
      cases j with
      | candidate => exact .stay _
      | empowered => exact Eq.mp a (.stay _)
      | charged => exact Eq.mp c (.stay _)
      | speaking => exact Eq.mp e (.stay _)
      | priest => exact Eq.mp z (.stay _)
    · intro j
      cases j with
      | empowered => exact .stay _
      | charged => exact Eq.mp (b.symm.trans d) (.stay _)
      | speaking => exact Eq.mp (b.symm.trans f) (.stay _)
  · exact fun h => forward h.1 h.2

end

theorem six (us : List (Who × Who)) (ms : List (Job × Job))
    (ok : joinedCase (edge us) (edge ms)) :
    4 ≤ us.length ∧ 2 ≤ ms.length := by
  obtain ⟨p,q⟩ := (exact _ _).mp ok
  have a : 5 ≤ 1 + us.length := bound _ _ p people (by decide)
  have b : 3 ≤ 1 + ms.length := bound _ _ q tasks (by decide)
  omega

theorem sharp : joinedCase (edge personEdges) (edge taskEdges) ∧
    personEdges.length + taskEdges.length = 6 := ⟨(exact _ _).mpr connects,rfl⟩

end Basis.Ties
