import Basis.Beyond82
import Basis.Apart82

namespace Basis.Screen
open Canon.Free Previous Logos Variant
open Sonship (ten offer)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

open Canon.Existence

/- Inert values for the other indices. This is precisely the 82
candidate list, with the chronology comparison available as well. -/
def pay (v : Setting) (k : Key) := if k = .arrive then v.a.ascent ≤ v.a.coming
  else k ∈ menu → test v k
def timed := Key.arrive :: menu

theorem noDate (k) (m : k ∈ menu) : k ≠ Key.arrive :=
  (Rooted.mem _).mp (size.2.2.1 m) |>.2

theorem exact (xs) : Canon.Enough pay fragment xs ↔ menu ⊆ xs := by
  constructor
  · intro h k m
    obtain ⟨v,p,d,s⟩ := counter k m
    apply Classical.byContradiction
    intro b
    apply p
    apply h
    intro i e
    by_cases t : i = .arrive
    · subst i; exact d
    rw [pay,if_neg t]
    exact fun j => s i j (by rintro rfl; exact b e)
  intro h v a
  apply all
  intro i m
  have g := a i (h m)
  rw [pay,if_neg (noDate i m)] at g
  exact g m

theorem includes (v) (h : base v) (d : v.a.ascent ≤ v.a.coming) : ∀ k, pay v k := by
  intro k
  rw [pay]
  split
  · exact d
  · exact h k

theorem ordered (xs) : Canon.Enough pay Rooted.ordered xs ↔ timed ⊆ xs := by
  rw [timed,List.cons_subset,← exact]
  constructor
  · intro h
    refine ⟨?_,fun v a => (h v a).1⟩
    apply Classical.byContradiction
    intro b
    have g : base Rooted.premature := original _ (fun i m =>
      Rooted.early _ ((Rooted.mem i).mp m).2)
    apply (by decide : ¬ (6:Nat) ≤ 1)
    refine (h Rooted.premature ?_).2
    intro i u
    rw [pay,if_neg (show i ≠ Key.arrive from by rintro rfl; exact b u)]
    exact g i
  exact fun ⟨m,g⟩ v s => ⟨g v s,s _ m⟩

theorem optimum : Canon.Enough pay fragment menu ∧
    (∀ xs, Canon.Enough pay fragment xs → 82 ≤ xs.length ∧
      (xs.length ≤ 82 → xs.Perm menu)) ∧
    Canon.Enough pay Rooted.ordered timed ∧
    ∀ xs, Canon.Enough pay Rooted.ordered xs → 83 ≤ xs.length ∧
      (xs.length ≤ 83 → xs.Perm timed) := by
  have u : timed.Nodup := .cons (by decide) size.2.1
  exact ⟨(exact _).mpr (fun _ m => m),
    fun _ h => Canon.compare size.2.1 ((exact _).mp h),
    (ordered _).mpr (fun _ m => m),fun _ h => Canon.compare u ((ordered _).mp h)⟩

theorem costs :
    (Canon.Enough (law pay) (actual fragment) (includeA0 menu) ∧
    (includeA0 menu).length = 83 ∧
    ∀ xs, Canon.Enough (law pay) (actual fragment) xs → 83 ≤ xs.length) ∧
    (Canon.Enough (law pay) (actual Rooted.ordered) (includeA0 timed) ∧
    (includeA0 timed).length = 84 ∧
    ∀ xs, Canon.Enough (law pay) (actual Rooted.ordered) xs → 84 ≤ xs.length) := by
  exact ⟨minimum optimum.1 (fun _ a => (optimum.2.1 _ a).1),
    minimum optimum.2.2.1 (fun _ a => (optimum.2.2.2 _ a).1)⟩

theorem joint : Jordan.cost pay fragment menu 90 ∧
    Jordan.cost pay Rooted.ordered timed 91 := by
  have h := includes JointWitness.base
    (original _ (fun k _ => Rooted.anchor k)) (by decide : (6:Nat) ≤ 9)
  exact ⟨Jordan.best _ _ h (fun _ f => f .t20 (by decide)) _
      optimum.1 (fun _ s => (optimum.2.1 _ s).1),
    Jordan.best _ _ h (fun _ f => f.1 .t20 (by decide)) _
      optimum.2.2.1 (fun _ s => (optimum.2.2.2 _ s).1)⟩

end Basis.Screen
