import Basis.Price81

namespace Basis.Passion.Split
open Canon.Free Short Previous
open Inverse (mark)
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096

def due := keepExtra.map Check.retained
theorem sum : due.length = 33 ∧ due ⊆ list := by
  refine ⟨rfl,?_⟩
  intro i l
  obtain ⟨k,m,rfl⟩ := List.mem_map.mp l
  have e : Check.retained k ∈ debt := List.mem_cons_of_mem _ l
  exact (present _).mpr ⟨Passion.sum.2.2 e,by simp⟩

variable (v : Setting)

theorem source : Source.four (view v accepted) ↔ Source.four v := by
  constructor
  · intro h q t
    apply h q
    cases t with
    | actual w => exact @Source.Test.actual (view v accepted).a w
    | positive _ p => exact .positive _ p
    | discerns a b => exact @Source.Test.discerns (view v accepted).a a b
    | offers a b => exact @Source.Test.offers (view v accepted).a a b
  · intro h q t
    apply h q
    cases t with
    | actual w => exact @Source.Test.actual v.a w
    | positive _ p => exact .positive _ p
    | discerns a b => exact @Source.Test.discerns v.a a b
    | offers a b => exact @Source.Test.offers v.a a b

theorem external_view (k) (n : k ∉ sceneKeys) :
    useAt (view v accepted) k ↔ ask v k := by
  cases k <;> rename_i x <;> cases x <;> first
    | rfl
    | exact healing v
    | exact source v
    | exact (n (by decide)).elim

theorem small (k) (m : k ∈ Refund.small) : k ∈ keepExtra := by
  simp only [Refund.small,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl <;> rw [more,member] <;> decide

theorem owed (f : fragment (view v accepted)) (d : ∀ j ∈ due, paid (v,accepted) j) :
    accept v retained := by
  have h (k) (m : k ∈ keepExtra) : ask v k :=
    d (.retained k) (List.mem_map.mpr ⟨_,m,rfl⟩) ((more k).mp m).2.1
  have r : Refund.reserve (view v accepted) := fun j b =>
    (external_view _ j ((more _).mp (small j b)).2.1).mpr (h j (small j b))
  intro k m
  obtain ⟨t,n⟩ := (mem _).mp m
  cases z : mark k with
  | extra => exact h k ((more _).mpr ⟨t,n,z⟩)
  | contained =>
    exact (external_view _ _ n).mp (((Refund.answer _ t).1.mpr z) _ f)
  | context => exact (external_view _ _ n).mp (Refund.close k z _ f r)

theorem balance (w : Setting × Reading) :
    (∀ j ∈ list, paid w j) ↔ target w ∧ ∀ j ∈ due, paid w j := by
  constructor
  · exact fun h => ⟨select w h,fun j m => h j (sum.2 m)⟩
  · obtain ⟨v,c⟩ := w
    rintro ⟨f,h⟩
    obtain ⟨e,n⟩ := reference v c f
    subst c
    have r := owed v f h
    intro j m
    obtain ⟨a,b⟩ := (present j).mp m
    rcases List.mem_append.mp a with p|p
    · simp only [five,List.mem_cons,List.not_mem_nil,or_false] at p
      rcases p with rfl|rfl|rfl|rfl|rfl <;> first | rfl | exact n | contradiction
    obtain ⟨k,u,rfl⟩ := List.mem_map.mp p
    exact fun _ => r k u

theorem difference (xs : List Check) (s : xs ⊆ list) :
    (∀ w, target w → (∀ j ∈ xs, paid w j) → ∀ j ∈ list, paid w j) ↔ due ⊆ xs := by
  constructor
  · intro all k m
    obtain ⟨i,t,rfl⟩ := List.mem_map.mp m
    obtain ⟨w,g,n,b⟩ := extras _ t
    have f : target w := ((compare _ _).mp g).1
    apply Classical.byContradiction
    intro no
    exact n (all _ f (fun _ z => b _ ((present _).mp (s z)).1
      (by rintro rfl; exact no z)) _ (sum.2 m))
  · exact fun t w g a => (balance w).mpr ⟨g,fun _ m => a _ (t m)⟩

end Basis.Passion.Split
