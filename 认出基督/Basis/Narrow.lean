import Basis.Ledger82

namespace Basis.Passion
open Canon.Free Previous Focus Variant
set_option maxHeartbeats 5300000
set_option maxRecDepth 4096

abbrev oneDay : Setting := {model bright False with
  a := {Variant.scene bright False with
    died := 1
    livesAs := fun _ n t => n = true ∨ 3 ≤ t } }

theorem preserved_oneDay : allExcept oneDay := by
  have p : Keep oneDay changed := {
    deathIndex := .inl (by decide)
    trulyDead := .inl (by decide)
    report := .inl (by decide)
    permanent := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [oneDay,model,Variant.scene,dim,bright] using h
      | offers => exact .inl rfl)
    alreadyBorn := .inr (Nat.le_refl _)
    afterThird := .inr (by exact (by decide : 3 ≤ (6:Nat)))
    bodily := .inr (fun _ _ h => .inr (h.2.symm ▸ (by decide : 3 ≤ (5:Nat))))
    restDay := .inr (fun h => h.elim Bool.false_ne_true (by decide : ¬3 ≤ (2:Nat)))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    succession := .inr (by
      intro p t g _
      by_cases h : 6 ≤ t
      · have a : 6 ≤ t+1 := Nat.le.step h
        simpa [oneDay,model,Variant.scene,bright,h,a] using g
      · simp [oneDay,model,Variant.scene,h] at g) }
  refine keep p {} (fun _ _ => trivial) (fun _ => .inr (by decide)) ?_
    (base .benefit (by unfold external; decide))
  intro t j _
  change 6 ≤ t at j
  exact .inr (by change 3 ≤ t+1; omega)

theorem narrow : gap .indexing := by
  have n : death oneDay := fun h => h.elim Bool.false_ne_true (by decide : ¬3 ≤ (1:Nat))
  have f : fragment (page oneDay accepted) := by
    intro i m
    cases i with
    | t15 =>
      have h := accepted_good .t15 (by decide)
      exact ⟨h.1,h.2.1,(by decide : 0 < (1:Nat)),(by decide : 0 < (2:Nat)),
        (by decide : 0 < (2:Nat)),n⟩
    | t17 | t18 => exact (absurd m (by decide))
    | _ => exact accepted_good _ m
  refine ⟨(oneDay,accepted),f,(by decide : ¬2 ≤ (1:Nat)),?_⟩
  intro i _ e
  cases i with
  | retained k => exact preserved_oneDay k
  | indexing => contradiction
  | loss => exact n
  | _ => rfl

theorem debt_exact (xs : List Check) (s : xs ⊆ bill) :
    (∀ w, goal w → (∀ j ∈ xs, paid w j) → ∀ j ∈ bill, paid w j) ↔ debt ⊆ xs := by
  constructor
  · intro all k m
    have h : gap k := by
      rcases List.mem_cons.mp m with rfl|a
      · exact narrow
      obtain ⟨i,t,rfl⟩ := List.mem_map.mp a
      exact extras _ t
    obtain ⟨w,g,n,b⟩ := h
    apply Classical.byContradiction
    intro no
    exact n (all _ g (fun _ z => b _ (s z) (by rintro rfl; exact no z)) _ (sum.2.2 m))
  · exact fun t w g a => (balance w).mpr ⟨g,fun _ m => a _ (t m)⟩

end Basis.Passion
