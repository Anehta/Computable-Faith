import Basis.AtlasSplit
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

def masked := [Item.t05,Item.t06,Item.t11,Item.t12,Item.t13,Item.t14,Item.t15,Item.t16,Item.t19,Item.t20,Item.t21]

theorem fails (k) : misses (split k) masked := by
  intro t l
  simp only [masked,List.mem_cons,List.not_mem_nil,or_false] at l
  rcases l with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact fun g => (by decide : F ≠ J) g.1
  · rintro ⟨_,⟨_,_,_,_,h⟩,_⟩
    exact (by decide : F ≠ J) h.2.2
  · rintro ⟨⟨_,_,h⟩,_⟩
    exact (by decide : F ≠ J) h.1
  · exact fun g => (by decide : some F ≠ some J) g.2.2.2.2
  · exact fun g => (by decide : J ≠ F) g.1.1
  · exact fun g => g.2.2.1
  · exact fun g => (by decide : some F ≠ some J) g.1.1.2
  · rintro ⟨_,rfl,_,_,_,_,⟨_,g⟩,_⟩; exact (by decide : J ≠ F) g
  · exact fun g => (by decide : F ≠ J) g.1.1
  · exact fun g => g.1 i0
  · exact fun g => Option.noConfusion (g 6 (Nat.le_refl _))

theorem obscured (k) (hk : k ∈ unusual) : witness k := by
  refine ⟨_,splitPass k hk,?_⟩
  intro t h
  have m : t ∈ masked ∨ (k ≠ Key.onlySon ∧ t = Item.t07) := by
    exact (by decide : ∀ i ∈ unusual, ∀ u ∈ affected i, u ∈ masked ∨ (i ≠ Key.onlySon ∧ u = Item.t07)) _ hk _ h
  rcases m with m|⟨n,rfl⟩
  · exact fails k t m
  intro g
  have e : (split k).a.image F = dim false := by
    funext w
    change (if k = Key.onlySon then w else false) = false
    exact if_neg n
  have d : ∀ q : Bool → Prop, Information.Factors (dim false) q :=
    e ▸ (show ∀ q : Bool → Prop, Information.Factors ((split k).a.image F) q from g)
  exact Bool.false_ne_true ((signal false).mp d)

end Basis.Screen.ByQuestion
