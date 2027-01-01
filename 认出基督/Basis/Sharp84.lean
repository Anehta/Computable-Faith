import Basis.SplitCost84
namespace Basis.DirectText.Details
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200

theorem loss (i) (h : i ∈ debt) :
    ∃ v, fragment v ∧ ¬law v i ∧ ∀ j ∈ plan, j ≠ i → law v j := by
  rcases List.mem_append.mp h with a|b
  · obtain ⟨k,m,rfl⟩ := List.mem_map.mp a
    obtain ⟨g,n⟩ := (dated k).mp m
    obtain ⟨v,f,neg,s⟩ := extra_loss _ g
    refine ⟨v,f,neg,?_⟩
    intro j t d
    apply refineOne
    rcases List.mem_append.mp t with x|y
    · obtain ⟨l,z,rfl⟩ := List.mem_map.mp x
      exact s l ((memKeep _).mp z).1 (by rintro rfl; exact d rfl)
    · obtain ⟨l,_,rfl⟩ := List.mem_map.mp y
      cases l with
      | person =>
        exact s .sameVictim (by decide) (by rintro rfl; exact absurd g (by rw [items]; decide))
      | time => exact s .later (by decide) (Ne.symm n)
  · obtain ⟨k,m,rfl⟩ := List.mem_map.mp b
    cases k with
    | person => simp [dates] at m
    | time t =>
      refine ⟨_,still t,fun q => (loses t (.time t)).mp q rfl,?_⟩
      intro j n e
      rcases List.mem_append.mp n with x|y
      · obtain ⟨l,z,rfl⟩ := List.mem_map.mp x
        exact others t l z
      · obtain ⟨l,_,rfl⟩ := List.mem_map.mp y
        exact (loses t l).mpr (by rintro rfl; exact e rfl)

theorem sharp (xs) (s : xs ⊆ plan) :
    (∀ v, fragment v → (∀ i ∈ xs, law v i) → (∀ i ∈ plan, law v i)) ↔ debt ⊆ xs := by
  constructor
  · intro u i h
    obtain ⟨v,f,n,r⟩ := loss _ h
    apply Classical.byContradiction
    intro d
    exact n (u v f (fun _ m => r _ (s m) (by rintro rfl; exact d m)) _ (length.2.2 h))
  · exact fun u v f a => (balance v).mpr ⟨f,fun _ m => a _ (u m)⟩

end Basis.DirectText.Details
