import Basis.SixBack

/-!
Recovering human life, choosing a date, and asserting the event are
separate questions. Days here are the indices of the earlier translation.
-/
namespace Basis.When
open Canon.Free Short Logos
variable (a : Data)

theorem earliest_unique (t) (h : a.Earliest t) (n) (k : a.Earliest n) : n = t :=
  Nat.le_antisymm (k.2.2 t h.1 h.2.1) (h.2.2 n k.1 k.2.1)

theorem find_first (p : Nat → Prop) (n) (h : p n) :
    ∃ t, p t ∧ ∀ j, p j → t ≤ j := by
  suffices ∀ k, (∃ x, x ≤ k ∧ p x) → ∃ t, p t ∧ ∀ j, p j → t ≤ j from
    this n ⟨n,Nat.le_refl _,h⟩
  intro k
  induction k with
  | zero =>
    rintro ⟨x,l,e⟩
    exact ⟨x,e,fun j _ => Nat.le_trans l (Nat.zero_le j)⟩
  | succ k ih =>
    rintro ⟨x,l,e⟩
    by_cases earlier : ∃ j, j ≤ k ∧ p j
    · exact ih earlier
    refine ⟨x,e,fun j f => ?_⟩
    have z : ¬j ≤ k := fun g => earlier ⟨j,g,f⟩
    omega

theorem what_remains (v : Setting) (b : allows v menu) :
    ExactlyOne v.a.Earliest ∧ ∀ t, v.a.Earliest t → t ≤ v.a.ascent := by
  obtain ⟨e,n,h,g⟩ := afterward v b
  obtain ⟨t,⟨k,y⟩,m⟩ := find_first (fun j => v.a.died < j ∧ v.a.lives v.a.jesus j) n ⟨h,g⟩
  have d : v.a.Earliest t := ⟨k,y,fun j u x => m j ⟨u,x⟩⟩
  exact ⟨⟨t,d,earliest_unique v.a _ d⟩,fun _ f =>
    f.2.2 _ e (b .report (by decide) (enough v b .t19 (by decide)).1)⟩

theorem third :
    a.goal .t17 ↔ a.event ∧ ¬a.lives a.jesus (a.died+1) ∧ a.lives a.jesus (a.died+2) := by
  constructor
  · intro h
    refine ⟨h.1,fun b => ?_,h.2.1.2.1⟩
    have l : a.died+2 ≤ a.died+1 := h.2.1.2.2 _ (Nat.lt_succ_self _) b
    omega
  · rintro ⟨e,n,u⟩
    have d : a.Earliest a.third := by
      refine ⟨by unfold Data.third; omega,u,?_⟩
      intro j l k
      have ne : j ≠ a.died + 1 := fun g => n (g ▸ k)
      unfold Data.third
      omega
    exact ⟨e,d,_,d,earliest_unique a _ d⟩

theorem window (v : Setting) :
    v.a.goal .t17 ↔ (asks v .resurrection ∧ asks v .restDay ∧
        ∃ t, v.a.died < t ∧ t ≤ v.a.third ∧ v.a.lives v.a.jesus t) := by
  rw [third]
  constructor
  · rintro ⟨e,n,t⟩
    exact ⟨fun _ _ _ => e,n,v.a.third,by unfold Data.third; omega,Nat.le_refl _,t⟩
  · rintro ⟨e,n,t,h,k,l⟩
    have no : ¬v.a.lives v.a.jesus (v.a.died+1) := n
    have ne : t ≠ v.a.died + 1 := fun g => no (g ▸ l)
    change t ≤ v.a.died + 2 at k
    have eq : t = v.a.died+2 := by omega
    have occurs : v.a.event := e t h l
    exact ⟨occurs,n,eq ▸ l⟩

end Basis.When
