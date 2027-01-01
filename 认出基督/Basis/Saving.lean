import Basis.All

/-!
Two different economies. One available input is a consequence of the
others. A second input need not be true at all for any of the goals.
-/
namespace Basis.Saving
open Canon.Free

theorem born {v : Setting} (take : asks v .assumes) (only : asks v .sonAlone) :
    asks v .son :=
  only _ _ (take _ (Nat.le_refl _))

/-- A cover of a set by two inhabited sets has a pair of distinct
representatives if the set itself has at least two elements. The two
parts need not be disjoint. -/
theorem pair {I : Type} {a b : I → Prop} (ha : ∃ i, a i) (hb : ∃ j, b j)
    (both : ∀ i, a i ∨ b i) (two : ∃ i j : I, i ≠ j) :
    ∃ i j, i ≠ j ∧ a i ∧ b j := by
  obtain ⟨x,h⟩ := ha
  obtain ⟨y,g⟩ := hb
  by_cases ne : x = y
  · subst y
    obtain ⟨i,j,bigger⟩ := two
    have another : ∃ z, z ≠ x := by
      by_cases p : i = x
      · exact ⟨j,fun q => bigger (p.trans q.symm)⟩
      · exact ⟨i,p⟩
    obtain ⟨z,n⟩ := another
    rcases both z with d|l
    · exact ⟨z,x,n,d,g⟩
    · exact ⟨x,z,Ne.symm n,h,l⟩
  · exact ⟨x,y,ne,h,g⟩

theorem judge {v : Setting} (population : v.a.goal .t27)
    (office : v.a.goal .t21) (raising : v.a.goal .t30)
    (living : asks v .living) (everyone : asks v .everyone)
    (arrive : asks v .arrive) (law : asks v .jurisdiction) : v.a.goal .t20 := by
  obtain ⟨d,dead,_⟩ := raising.1
  obtain ⟨x,y,ne,_⟩ := population.2
  obtain ⟨l,w,n,hh,ww⟩ := pair living (show ∃ i, v.a.dead i from ⟨d,dead⟩)
    everyone ⟨x,y,ne⟩
  have every (i) := law _ (office _ arrive) i
    ((everyone i).imp id (fun h => (raising.2 i h).2.2))
  exact ⟨every,w,l,n.symm,ww,hh,every w,every l⟩

end Basis.Saving
