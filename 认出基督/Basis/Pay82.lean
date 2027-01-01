import Basis.Selection82

namespace Basis.Screen
open Canon.Free Previous Logos Variant
open Sonship (ten offer)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

variable (v : Setting)

theorem back (s : base v) : Rooted.accept v Sonship.carry := by
  intro k a
  have g := (by decide : ∀ j ∈ Sonship.carry, j ∈ menu ∧
      (j = Key.onlySon ∨ j = Key.childWord ∨ j ∉ edits)) k a
  rcases g.2 with h|h|h
  · subst k
    have u : identified v := s .onlySon (by decide)
    exact fun p q b c => (u p b).trans (u q c).symm
  · subst k
    have c : inCradle v := s .childWord (by decide)
    obtain ⟨e,b,_⟩ := named _ s
    exact (c _ b).trans (congrArg some e)
  rw [← normal _ k h]
  exact s _ g.1

theorem all (s : base v) : fragment v :=
  Sonship.close v ⟨back v s,named v s,s .license (by decide),solves v s⟩

theorem extraCost : limit v ↔ accept v extras := by
  constructor
  · rintro ⟨h,c⟩ i m
    rcases List.mem_cons.mp m with rfl|m
    · exact c
    rw [normal _ i ((by decide : ∀ j ∈ ten, j ∉ edits) _ m)]
    exact h i m
  intro h
  refine ⟨?_,h .sonAlone (by decide)⟩
  intro k m
  rw [← normal _ _ ((by decide : ∀ j ∈ ten, j ∉ edits) k m)]
  exact h k (List.mem_cons_of_mem _ m)

theorem rebuild (f : fragment v) (a : limit v) (k) (m : k ∈ menu) : test v k := by
  have b := Canon.Free.fifth _ (f .t06 (by decide)) (f .t13 (by decide))
  have t := f .t14 (by decide)
  by_cases e : k ∈ edits
  · simp [edits] at e
    rcases e with rfl|rfl|rfl|rfl|rfl
    · exact fun p h => (b.2.2 p h).trans b.1
    · have g : v.a.named v.a.conceived = some v.a.jesus :=
        Sonship.remainder v f a.1 .namesake (by decide) (by decide)
      exact fun p h => (b.2.2 p h).symm ▸ g
    · exact fun _ => ⟨_,fun i _ => t.1 i⟩
    · exact fun p h _ => (b.2.2 p h).symm ▸ t.2.2.1
    · exact a.2
  rw [normal _ k e]
  exact Sonship.remainder v f a.1 k (size.2.2.1 m)
    ((by decide : ∀ i ∈ menu, i ∉ edits → i ∉ Sonship.altered) _ m e)

theorem balance : base v ↔ fragment v ∧ limit v :=
  ⟨fun h => ⟨all _ h,(extraCost _).mpr (fun _ m => h _ (size.2.2.2.2.2.2 m))⟩,
   fun t _ m => rebuild v t.1 t.2 _ m⟩

/- The earlier assumptions suffice, without a designated name. -/
theorem picked (f : Sonship.rank v) (a : Sonship.pool v.a.Repairs) : cutoff v := by
  obtain ⟨k,xs,h⟩ := a
  have finite (ys : List (Option v.a.P)) :
      ∃ n, ∀ p, some p ∈ ys → (∀ i, i ≤ n → v.a.Repairs (some p) i) → v.a.begotten p := by
    induction ys with
    | nil => exact ⟨0,fun _ u => by cases u⟩
    | cons x ys ih =>
      obtain ⟨n,g⟩ := ih
      have t (y : Option v.a.P) : ∃ m, ∀ p, some p = y →
          (∀ i, i ≤ m → v.a.Repairs (some p) i) → v.a.begotten p := by
        cases y with
        | none => exact ⟨0,fun _ u => by cases u⟩
        | some p =>
          by_cases b : v.a.begotten p
          · exact ⟨0,fun _ e _ => (Option.some.inj e).symm ▸ b⟩
          obtain ⟨m,u⟩ : ∃ i, ¬ v.a.Repairs (some p) i :=
            Classical.byContradiction (fun no => b (f p (fun i =>
              Classical.byContradiction (fun z => no ⟨i,z⟩))))
          exact ⟨m,fun _ e s => (u (e ▸ s m (Nat.le_refl _))).elim⟩
      obtain ⟨m,t1⟩ := t x
      refine ⟨n+m,?_⟩
      intro p u s
      rcases List.mem_cons.mp u with u|u
      · exact t1 p u (fun i b => s i (by omega))
      exact g p u (fun i b => s i (by omega))
  obtain ⟨n,f1⟩ := finite xs
  exact ⟨k+n,fun p b => f1 p (h _ (b k (by omega))) (fun i u => b i (by omega))⟩

theorem prior (s : Sonship.base .finite v) : base v := by
  obtain ⟨t,e,g⟩ := (Sonship.balance _ _).mp s
  exact (balance _).mpr ⟨t,e,picked _ (s .sonAlone (by decide)) g⟩

theorem original (s : Rooted.accept v Rooted.menu) : base v :=
  prior v (Sonship.earlier _ _ s)

theorem coverage (i) : (∀ w, base w → w.a.goal i) ↔ i ∈ old ∨ i = .t05 :=
  ⟨fun h => (Rooted.coverage i).mp (fun w s => h w (original w s)),
    fun e w s => e.elim (all w s i) (fun b => b.symm ▸ named _ s)⟩

end Basis.Screen
