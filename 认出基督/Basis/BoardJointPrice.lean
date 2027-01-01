import Basis.BoardJoint
namespace Basis.BoardsTogether
open Anointed LastDay SixCases
open UseTogether (Judge reg honest foreground)
set_option maxHeartbeats 8500000
set_option maxRecDepth 6400
noncomputable section
open Classical
variable {R : Type} (pay : Judge R) (claim : Setting → Prop) (basic : List R)
variable (c : foreground pay claim basic) (u : Bool) (xs : List (Bill R))

theorem loss (i) (m : i ∈ top u) :
    ∃ w, given w ∧ ¬(if u then unique w else title w) ∧
      ∀ j ∈ top u, j ≠ i → observe w j := by
  rcases List.mem_cons.mp m with rfl|d
  · let v := UseTogether.stable False
    let w := place (UseTogether.recordW v)
    have h : ¬title w := UseTogether.elsewhere
    refine ⟨w,⟨rfl,fun _ _ e => Option.some.inj e⟩,?_,?_⟩
    · cases u
      · exact h
      · exact fun p => h ((p _).mpr rfl)
    intro j a b
    apply ready
    intro k t e
    subst j
    have l : k = .david ∨ k = .king ∨ k = .later := by
      cases u <;> simp [top,method,SixCases.more] at a
      · exact .inl a
      · exact a
    rcases l with rfl|rfl|rfl
    · contradiction
    · exact absurd t (by decide)
    · exact absurd t (by decide)
  rcases List.mem_append.mp d with a|b
  · obtain ⟨w,g,p,_,_,k⟩ := details i a False
    refine ⟨w,g,?_,fun j _ => k j⟩
    cases u
    · exact p.mp
    · exact fun e => p.mp ((e _).mpr rfl)
  cases u
  · contradiction
  · simp only [if_true,SixCases.more,List.mem_cons,List.not_mem_nil,or_false] at b
    rcases b with rfl|rfl
    · obtain ⟨p,h,r⟩ := beside _ (.inl rfl)
      exact ⟨_,p,h,fun j _ => r j⟩
    · obtain ⟨p,h,r⟩ := beside _ (.inr rfl)
      exact ⟨_,p,h,fun j _ => r j⟩

include c
theorem exact : enough pay claim u xs ↔ order basic u ⊆ xs := by
  constructor
  · intro h
    refine List.append_subset.mpr ⟨old pay claim basic c u xs h,?_⟩
    intro i m
    obtain ⟨k,y,rfl⟩ := List.mem_map.mp m
    obtain ⟨w,⟨e,s⟩,n,d⟩ := loss u k y
    apply Classical.byContradiction
    intro missing
    apply n
    apply (h w s _).2
    intro j a
    cases j with
    | inl j =>
      change pay (reg w.file) j
      rw [e]; exact c.2.2.2 j
    | inr j => exact fun p => d j p (by rintro rfl; exact missing a)
  · exact fun d w _ h => upper pay claim basic c u w (fun _ m => h _ (d m))

theorem price : Canon.Enough (entry pay u) (goal claim u) xs ↔ order basic u ⊆ xs :=
  ⟨fun h => (exact pay claim basic c u xs).mp (fun w _ => h w),
    fun d w h => upper pay claim basic c u w (fun _ m => h _ (d m))⟩

open Canon.Existence
theorem count :
    Canon.Enough (law (entry pay u)) (actual (goal claim u)) (includeA0 (order basic u)) ∧
    (includeA0 (order basic u)).length = basic.length + (if u then 9 else 7) + 1 ∧
    ∀ ys, Canon.Enough (law (entry pay u)) (actual (goal claim u)) ys →
      basic.length + (if u then 9 else 7) + 1 ≤ ys.length := by
  obtain ⟨n,r⟩ := amount basic u c.2.1
  have t := Canon.Existence.minimum (upper pay claim basic c u)
    (fun ys h => (Canon.compare n ((price pay claim basic c u ys).mp h)).1)
  rwa [r] at t

theorem nonempty : ∃ w, honest w.file ∧ (∀ i, entry pay u w i) ∧ goal claim u w := by
  obtain ⟨w,⟨e,d⟩,s,_⟩ := existsAll
  have f (i) : entry pay u w i := by
    cases i with
    | inl j =>
      change pay (reg w.file) j
      rw [e]; exact c.2.2.2 j
    | inr j => exact fun _ => s j
  exact ⟨w,d,f,upper pay claim basic c u _ (fun i _ => f i)⟩

end
end Basis.BoardsTogether
