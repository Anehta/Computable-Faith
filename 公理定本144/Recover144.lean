import Floor144
/-! Rework the elimination argument of Bridge, Cases, Minimum and
Routes on scenes with the passage property. In particular, necessity
of condition 116 has its own model, not supplied by this passFront. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Floor
open Scope
open Simeon (HearingRecord)

theorem safeFront (w : HearingRecord) : safe (expanded w) := by
  intro _ t _ q d l _
  obtain ⟨_,_,p,_⟩ := q
  have e : t = (reg w).a.ascent+1 := p
  rw [e] at l
  exact l

theorem passFront {xs} (h : earlier xs) (w : HearingRecord)
    (a : ∀ j, k j ∈ xs → Role.check (reg w) j)
    (d : ∀ j, b j ∈ xs → extra w j)
    (e : ∀ j, c j ∈ xs → CompleteWork.newPay w j) :
    Inventory.target (enrich w) := by
  apply (h (expanded w) (safeFront w) _).1.1
  intro i m
  rcases i with ((r|r)|r)|r
  · exact retain _ r (a r m)
  · exact preservesB w r (d r m)
  · exact preservesC w r (e r m)
  · exact later _ r

theorem oldFloor {xs} (h : earlier xs) :
    Role.price (xs.filterMap Scope.oldKey ++ endKeys) := by
  intro v z
  obtain ⟨u,q,l,a⟩ := Inventory.obtainLate v
  obtain ⟨w,e,_,extraAll⟩ := occupant u q
  have y := passFront h (CompleteWork.add w) (by
    intro j m
    change Role.check (reg w) j
    rw [e]
    exact l j (z j (List.mem_append.mpr (.inl (List.mem_filterMap.mpr ⟨k j,m,rfl⟩)))))
    (fun j _ => (CompleteWork.preserved w j).mpr (extraAll j)) (fun j _ => CompleteWork.other w j)
  have ufull : (adjust (reg w)).a.Full := y.1.1
  rw [e] at ufull
  exact a (oldTargets u (fun i m => l i (z i (List.mem_append.mpr (.inr m)))) ufull)

theorem needFive {xs} (h : earlier xs) (i) : b i ∈ xs := by
  apply Classical.byContradiction
  intro n
  let u := fun j : Bonus => j ≠ i
  have good : allowed u := fun m d => m (by unfold u; rw [←d]; decide)
  have g : extra (file u False) = u := exactFile u False good (fun a => a _ rfl)
  have r := passFront h (CompleteWork.add (file u False)) (fun j _ => Role.every j)
    (fun j m => (CompleteWork.preserved _ j).mpr (by rw [g];exact fun e => n (e ▸ m)))
    (fun j _ => CompleteWork.other _ j)
  have y : Simeon.goal (file u False) := (r.1.2.1 _).mpr rfl
  exact (Appointment.positive _ _).mp y

theorem needSeven {xs} (h : earlier xs) (i) : c i ∈ xs := by
  apply Classical.byContradiction
  intro n
  let w := CompleteWork.file (some i)
  have u := CompleteWork.accepted (some i) true
  have a := Inventory.migrate w u
  have r := passFront h w (fun j _ => a j) (fun j _ => u (.inr j))
    (fun j m => CompleteWork.new (some i) j (fun g => n ((Option.some.inj g).symm ▸ m)))
  have t : Inventory.target w := ⟨⟨Role.optimum.2.1 _ (fun j _ => a j),r.1.2⟩,r.2⟩
  exact CompleteWork.fails true i t

theorem evaluateOld {xs} (h : earlier xs) (v : Setting) (x : Extra v.a)
    (l : carries v x) (q : occupied v) (a : ∀ j, k j ∈ xs → Role.check v j)
    (g : ∀ j, f j ∈ xs → Waiting.asks v x j) : outcome true v x := by
  obtain ⟨w,e,_,o⟩ := occupant v q
  subst v
  let s : Scene := ⟨CompleteWork.add w,x⟩
  have r := h s l (by
    intro i m
    rcases i with ((j|j)|j)|j
    · exact a j m
    · exact (CompleteWork.preserved _ j).mpr (o j)
    · exact CompleteWork.other w j
    · exact g j m)
  exact ⟨r.1.1.1.1,r.2,r.1.2⟩

theorem result (z : Ticket) {xs} (h : earlier xs) (d : z ∉ xs)
    (q : z = f .observation → k .returnPledge ∉ xs) :
    outcome true (Cases.v z) (Cases.x z) := by
  have n : z ≠ k .inhabit := by rintro rfl; exact d (needs116 h)
  refine evaluateOld h _ _ (casesCarry z n) (Cases.seat z) ?_
    (fun j m => Cases.later z j (by rintro rfl; exact d m))
  intro j m
  apply Cases.earlier z j (by rintro rfl; exact d m)
  rintro rfl e
  exact q e m

theorem oldNeeded {xs} (h : earlier xs) (i) (m : i ∈ Scope.keep true) (e : i ∈ endKeys) :
    k i ∈ xs :=
  Classical.byContradiction (fun n => Cases.oldFailure true i m e
    (result _ h n (by intro u; cases u)))

theorem newNeeded {xs} (h : earlier xs) (j) :
    f j ∈ xs ∨ (j = .observation ∧ k .returnPledge ∈ xs) := by
  rcases Classical.em (f j ∈ xs) with t|t
  · exact .inl t
  by_cases m : j = .observation
  · subst j
    exact .inr ⟨rfl,Classical.byContradiction (fun no => Cases.newFailure true _
      (result _ h t (fun _ => no)))⟩
  exact (Cases.newFailure true j (result _ h t (fun g => (m (Sum.inr.inj g)).elim))).elim

theorem needKey {xs} (h : earlier xs) (i) (m : i ∈ Scope.keep true) :
    k i ∈ xs ∨ (i = .son ∧ k .sonAlone ∈ xs) := by
  by_cases e : i ∈ endKeys
  · exact .inl (oldNeeded h i m e)
  have g := (Role.exact _).mp (oldFloor h)
  rcases List.mem_cons.mp (cut m).1 with rfl|t
  · rcases g.2 with a|a
    · exact .inr ⟨rfl,put ((List.mem_append.mp a).resolve_right (by decide))⟩
    exact .inl (put ((List.mem_append.mp a).resolve_right e))
  exact .inl (put ((List.mem_append.mp (g.1 t)).resolve_right e))

theorem findPlan {xs} (h : earlier xs) :
    ∃ a r, route true a r ⊆ xs := by
  have l : ∃ a : Bool, (a = true ↔ k .son ∉ xs) := by
    rcases Classical.em (k .son ∈ xs) with y|y
    · exact ⟨false,iff_of_false Bool.false_ne_true (fun n => n y)⟩
    · exact ⟨true,iff_of_true rfl y⟩
  have u : ∃ r : Bool, (r = true ↔ f .observation ∉ xs) := by
    rcases Classical.em (f .observation ∈ xs) with y|y
    · exact ⟨false,iff_of_false Bool.false_ne_true (fun n => n y)⟩
    · exact ⟨true,iff_of_true rfl y⟩
  obtain ⟨a,q⟩ := l
  obtain ⟨r,j⟩ := u
  refine ⟨a,r,?_⟩
  intro i m
  obtain ⟨y,n,rfl⟩ := List.mem_map.mp m
  rcases List.mem_append.mp n with s|s
  · obtain ⟨z,bm,rfl⟩ := List.mem_map.mp s
    rcases List.mem_append.mp bm with e|e
    · obtain ⟨g,l,rfl⟩ := List.mem_map.mp e
      change swap a r (k g) ∈ xs
      have o : ¬(k g = f .observation ∧ r = true) := by simp [k,f]
      rcases needKey h g l with ok|⟨rfl,ok⟩
      · have d : ¬(k g = k .son ∧ a = true) :=
          fun p => q.mp p.2 (p.1 ▸ ok)
        rw [swap,if_neg d,if_neg o]
        exact ok
      rcases Classical.em (k .son ∈ xs) with y|y
      · rw [swap,if_neg (fun p => q.mp p.2 y),if_neg o]
        exact y
      rw [swap,if_pos ⟨rfl,q.mpr y⟩]
      exact ok
    rcases List.mem_append.mp e with t|t
    · obtain ⟨g,_,rfl⟩ := List.mem_map.mp t
      change swap a r (b g) ∈ xs
      rw [swap,if_neg (by simp [k,key,b,bonus]),if_neg (by simp [b,f])]
      exact needFive h g
    obtain ⟨g,_,rfl⟩ := List.mem_map.mp t
    change swap a r (c g) ∈ xs
    rw [swap,if_neg (by simp [k,c,more,key]),if_neg (by simp [c,f])]
    exact needSeven h g
  obtain ⟨v,_,rfl⟩ := List.mem_map.mp s
  change swap a r (f v) ∈ xs
  rw [swap,if_neg (by simp [f,k])]
  rcases newNeeded h v with ok|⟨rfl,ok⟩
  · have no : ¬(f v = f .observation ∧ r = true) := fun t => j.mp t.2 (t.1 ▸ ok)
    rw [if_neg no]
    exact ok
  rcases Classical.em (f .observation ∈ xs) with y|y
  · rw [if_neg (fun t => j.mp t.2 y)]
    exact y
  rw [if_pos ⟨rfl,j.mpr y⟩]
  exact ok

theorem recover {xs} (h : earlier xs) : Scope.enough true xs :=
  (Scope.classify true xs).mpr (findPlan h)

end Floor
end Basis.Inventory.Edition
