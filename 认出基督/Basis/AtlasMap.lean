import Basis.AtlasConsequences
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

/- Only 5 keys require a different separating model. -/
def fresh := [Key.onlySon,.supply,.sonAlone,.finiteAgent,.assumes]
theorem subroute (t) : ∀ k ∈ route t, k ∉ fresh → k ∈ Rooted.Local.route t := by
  cases t <;> decide

theorem convert (k) (m : k ∈ menu) (u : k ∉ fresh) (v : Setting)
    (g : Rooted.Local.apart v k) : apart v k := by
  simp [fresh] at u
  have unique := g .onlySon (by decide) (Ne.symm u.1)
  have a : Rooted.check v .embodied := g .embodied (by decide)
    ((by decide : ∀ j ∈ menu, Key.embodied ≠ j) _ m)
  have b := g .sonAlone (by decide) (Ne.symm u.2.2.1)
  have h := g .assumes (by decide) (Ne.symm u.2.2.2.2)
  have born : v.a.begotten v.a.word := Saving.born (v := v) h b
  intro i p d
  by_cases e : i ∈ edits
  · simp [edits] at e
    rcases e with rfl|rfl|rfl|rfl|rfl
    · exact fun y t => unique y _ t born
    · intro y t
      have n : v.a.named v.a.conceived = some v.a.word := g _ (by decide) d
      exact (unique _ _ t born).symm ▸ n
    · have bound : Sonship.two v.a.Repairs := by
        refine ⟨none,some v.a.word,?_⟩
        rintro (_|y) q
        · exact .inl rfl
        obtain ⟨t,c⟩ := a _ q
        exact .inr (congrArg some (unique _ _ (b y _ c) born))
      exact (Sonship.bounded _ bound).mp (g _ (by decide) d)
    · exact fun y _ t => g _ (by decide) d y t
    · refine ⟨0,fun y t => ?_⟩
      obtain ⟨l,c⟩ := a y (t 0 (Nat.le_refl _))
      exact b y l c
  rw [normal v _ e]; exact g i (size.2.2.1 p) d

theorem inherited (k) (m : k ∈ menu) (u : k ∉ fresh) : witness k := by
  obtain ⟨v,p,r⟩ := Rooted.Local.remove k (size.2.2.1 m)
  refine ⟨v,convert k m u v p,?_⟩
  intro t h
  obtain ⟨a,b⟩ := List.mem_filter.mp h
  exact r t (List.mem_filter.mpr ⟨a,decide_eq_true (subroute t _ (of_decide_eq_true b) u)⟩)

end Basis.Screen.ByQuestion
