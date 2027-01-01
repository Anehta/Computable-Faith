import Basis.Pools

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

variable (scale : Scale)

theorem recovery (v) : assumptions scale v ↔ accept scale v extras := by
  constructor
  · rintro ⟨p,q⟩ k m
    rcases index.2.2.2.2 k m with e|e
    · subst k; exact q
    rw [ordinary _ _ k (index.2.2.1 _ e)]
    exact p k e
  intro h
  refine ⟨?_,h .embodied (by decide)⟩
  intro k m
  rw [← ordinary _ _ k (index.2.2.1 k m)]
  exact h _ ((by decide : ten ⊆ extras) m)

theorem loss (k) (m : k ∈ extras) :
    ∃ v, fragment v ∧ v.a.ascent ≤ v.a.coming ∧ ¬test scale v k ∧
    ∀ i ∈ menu, i ≠ k → test scale v i := by
  rcases index.2.2.2.2 k m with e|t
  · subst k
    refine ⟨_,endlessWorks,by decide,?_,?_⟩
    · change ¬available scale (offer endless)
      cases scale
      · exact fun a => neverFinite (limited _ a)
      · exact neverFinite
    intro i a d
    by_cases b : i ∈ altered
    · simp [altered] at b
      rcases b with rfl|rfl|rfl|rfl|rfl|rfl
      · exact (show (1:Nat)=1 from rfl)
      · exact (show (1:Nat)=1 from rfl)
      · change batch _ _
        cases scale
        · exact fun i j => ⟨_,(endlessWorks .t14 (by decide)).1 0,
            (endlessWorks .t14 (by decide)).1 i,(endlessWorks .t14 (by decide)).1 j⟩
        · exact fun _ => ⟨_,fun i _ => (endlessWorks .t14 (by decide)).1 i⟩
      · exact fun _ _ _ => trivial
      · contradiction
      · exact fun p h => Option.some.inj ((endlessWorks .t14 (by decide)).2.1 (some p) h)
    rw [ordinary _ _ _ b]
    apply remainder _ endlessWorks (paidTen _) _ _ b
    exact (List.mem_cons.mp a).resolve_left (fun q => b (q.symm ▸ (by decide : Key.son ∈ altered)))
  obtain ⟨v,z,date,b,g⟩ := Rooted.timed_loss k (index.2.1 t)
  have dif := (by decide : ∀ i ∈ ten, Key.onlySon ≠ i ∧ Key.embodied ≠ i ∧ Key.sonAlone ≠ i) _ t
  have p := toTwo _ (g _ (by decide) dif.1) (g _ (by decide) dif.2.1) (g _ (by decide) dif.2.2)
    (Canon.Free.fifth _ (z .t06 (by decide)) (z .t13 (by decide))).2.1
  refine ⟨v,z,date,?_,?_⟩
  · rw [ordinary _ _ _ (index.2.2.1 k t)]; exact b
  intro i a d
  by_cases x : i ∈ altered
  · exact different scale _ z (pass scale _ p) _ x
  rw [ordinary _ _ _ x]
  exact g i ((List.mem_cons.mp a).resolve_left (fun q =>
    x (q.symm ▸ (by decide : Key.son ∈ altered)))) d

/- No subset of the other 84 inputs can replace a missing one of these
eleven, even if the order of events is settled separately. -/
theorem bill (xs) (u : xs ⊆ menu) :
    (∀ v, fragment v → v.a.ascent ≤ v.a.coming → accept scale v xs → base scale v) ↔
    extras ⊆ xs := by
  constructor
  · intro h k m
    obtain ⟨v,f,d,z,g⟩ := loss scale _ m
    exact Classical.byContradiction fun n => z (h v f d
      (fun i a => g i (u a) (fun q => n (q ▸ a))) k (inventory.2.2.2.2.1 m))
  intro h v f _ a
  exact (balance _ _).mpr ⟨f,(recovery _ _).mpr fun _ m => a _ (h m)⟩

theorem cost (xs) (u : xs ⊆ menu) :
    (∀ v, fragment v → accept scale v xs → base scale v) ↔ extras ⊆ xs :=
  ⟨fun h => (bill _ _ u).mp (fun v t _ => h v t),
    fun g _ f h => (balance _ _).mpr ⟨f,(recovery _ _).mpr fun _ m => h _ (g m)⟩⟩

end Basis.Sonship
