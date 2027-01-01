import Basis.Reserve

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

def endless : Option Nat → Nat → Prop
  | none, _ => False
  | some p, n => p = 1 ∨ n ≤ p
def three : Option Nat → Nat → Prop
  | none, _ => False
  | some p, n => p = 1 ∨ (p ≤ 2 ∧ n = 0)
def lone (x : Option Nat) (_ : Nat) := x = some 1

theorem endlessWorks : fragment (offer endless) := by
  apply equal endless (fun _ => .inl rfl)
  rintro (_|p) f
  · exact (f 0).elim
  exact congrArg some ((f (p+1)).resolve_right (Nat.not_succ_le_self p))

theorem neverFinite : ¬ pool (offer endless).a.Repairs := by
  rintro ⟨k,xs,z⟩
  obtain ⟨n,h⟩ := bound changing (xs.map (fun x => x.getD 0)) moving.2.1
  have a : some (k+n) ∈ xs := z (some (k+n)) ⟨.inr (by omega),trivial⟩
  obtain ⟨m,e,f⟩ := h (k+n) (List.mem_map.mpr ⟨_,a,rfl⟩)
  exact f (by change m ≤ k+n; omega)

theorem threeWorks : fragment (offer three) := by
  apply equal three (fun _ => .inl rfl)
  rintro (_|p) f
  · exact (f 0).elim
  exact congrArg some ((f 1).resolve_right fun h => Nat.one_ne_zero h.2)

theorem beyondTwo : ¬ two (offer three).a.Repairs := by
  rintro ⟨a,b,h⟩
  have u : some (0:Nat) = a ∨ some 0 = b := h (some 0) ⟨.inr ⟨by decide,rfl⟩,trivial⟩
  have v : some (1:Nat) = a ∨ some 1 = b := h (some 1) ⟨.inl rfl,trivial⟩
  have w : some (2:Nat) = a ∨ some 2 = b := h (some 2) ⟨.inr ⟨by decide,rfl⟩,trivial⟩
  rcases u with rfl|rfl <;> rcases v with e|e <;> first | contradiction | subst_vars <;>
    rcases w with q|q <;> contradiction

theorem threeFinite : base .finite (offer three) := by
  refine (balance _ _).mpr ⟨threeWorks,paidTen _,?_⟩
  change pool _
  refine ⟨1,[some 1],?_⟩
  rintro (_|p) h
  · exact h.1.elim
  exact List.mem_singleton.mpr (congrArg some (h.1.resolve_right (fun e => Nat.one_ne_zero e.2)))

theorem loneWorks : fragment (offer lone) :=
  equal _ (fun _ => rfl) (fun _ f => f 0)

theorem oneOnly : base .pair (offer lone) := by
  refine (balance _ _).mpr ⟨loneWorks,paidTen _,?_⟩
  exact (show two (offer lone).a.Repairs from ⟨some 1,some 1,fun _ h => .inl h.1⟩)

theorem strict :
    (∃ v, base .pair v ∧ ¬ Rooted.accept v Rooted.menu) ∧
    (∃ v, base .finite v ∧ ¬base .pair v) ∧
    (∃ v, fragment v ∧ Rooted.accept v ten ∧ ¬base .finite v) := by
  refine ⟨⟨_,oneOnly,?_⟩,⟨_,threeFinite,fun h => beyondTwo (h .embodied (by decide))⟩,
    _,endlessWorks,paidTen _,fun h => neverFinite (h .embodied (by decide))⟩
  intro g
  exact Nat.zero_ne_one (g .sonAlone (by decide) 0 0 trivial)

end Basis.Sonship
