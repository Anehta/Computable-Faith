import Basis.FinalCost
import Basis.Other101
import Basis.Together101

/-! Supplement to volume V. Keep exactly CompleteWork.goal true.
Only the reading of the first 118 possible questions changes. -/
namespace Basis.Inventory
open Canon.Free Canon.Existence JointWitness
open Simeon (HearingRecord)
open CompleteWork (Cost Further)
set_option maxHeartbeats 14000000
set_option maxRecDepth 10240

/-- One key means one entry in the stated vocabulary. -/
def read (w : HearingRecord) : Cost → Prop
  | .inl (.inl i) => Role.check (reg w) i
  | .inl (.inr i) => extra w i
  | .inr i => CompleteWork.newPay w i

def key (k : Key) : Cost := .inl (.inl k)
def bonus (k : Bonus) : Cost := .inl (.inr k)
def more (k : Further) : Cost := .inr k
def project : Cost → Option Key
  | .inl (.inl i) => some i
  | _ => none

def plus := JointWitness.more.map bonus ++ CompleteWork.more.map more
def order (xs : List Key) := xs.map key ++ plus
abbrev target := CompleteWork.goal true

theorem once {xs : List Key} (h : xs.Nodup) : (order xs).Nodup := by
  unfold order List.Nodup
  rw [List.pairwise_append]
  refine ⟨?_,by decide,?_⟩
  · apply List.pairwise_map.mpr
    simpa [List.Nodup,key] using h
  · intro i a j b
    obtain ⟨k,_,rfl⟩ := List.mem_map.mp a
    intro e
    subst j
    simp [key,plus,bonus,more] at b

theorem bookSize : plus.length = 12 ∧ (order Role.menu).length = 113 ∧
    (order Role.otherMenu).length = 113 := ⟨rfl,rfl,rfl⟩

theorem finish (w : HearingRecord)
    (f : (reg w).a.Full) (p : Role.check (reg w) .lordName)
    (t : Role.check (reg w) .afterThird)
    (b : ∀ i, extra w i) (g : ∀ i, CompleteWork.newPay w i) : target w := by
  have j := (f .t25).2.1.1
  refine ⟨⟨f,(force w (fun i _ => f i) b).2⟩,?_,p _ j,g .right _ j⟩
  apply Supplement.finish
  · have e := Appointment.throne (Appointment.world w.hearing) (f .t21) (b .david)
    obtain ⟨d,a⟩ := e
    refine ⟨d,fun n l => ?_⟩
    have k := (a n l _).mpr rfl
    have eq : (Appointment.world w.hearing).song = (Appointment.world w.hearing).david := g .song
    change Fusion.roll (Appointment.world w.hearing).b (Appointment.world w.hearing).song n = _
    rw [eq]
    exact k
  · have u : (reg w).a.third ≤ (reg w).a.ascent := t
    exact ⟨((f .t18).2 _ u).2,fun _ h _ => ((f .t18).2 _ (Nat.le_trans u (Nat.le.step h))).2⟩
  · exact fun i => g (.work i)

/-- Either of the two 101-item lists suffices when the twelve are added. -/
theorem high (ds : List Key) (c : Role.chosen ds) : Canon.Enough read target (order ds) := by
  intro w h
  have paid : ∀ i ∈ ds, Role.check (reg w) i := fun i m =>
    h (key i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)))
  apply finish w (Role.takeEither ds c _ paid) (paid _ (c.1 (by decide))) (paid _ (c.1 (by decide)))
  · exact fun j => h (bonus j) (List.mem_append.mpr (.inr
      (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,by cases j <;> decide,rfl⟩)))))
  · exact fun j => h (more j) (List.mem_append.mpr (.inr
      (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨j,CompleteWork.available j,rfl⟩)))))

/- Preserve the role readings when a record must be extended to
   a permanently occupied throne. The construction is FullChair.fill. -/
section Extension
variable (v : Setting) (n : Nat)
theorem keep (a : v.a.ascent ≤ n) (c : v.a.coming ≤ n) (k)
    (h : Role.check v k) : Role.check (fill v n) k := by
  by_cases u : k = .installation
  · subst k
    intro g
    exact (if_pos a).trans (h g)
  by_cases d : k = .jurisdiction
  · subst k
    exact fun p l => h p ((if_pos c).symm.trans l)
  by_cases s : k = .succession
  · subst k
    intro p t l b x
    change (if t ≤ n then v.a.throne t else some (inheritAt v n)) = some p at b
    change (if t+1 ≤ n then v.a.throne (t+1) else some (inheritAt v n)) = some p
    rcases Nat.lt_trichotomy t n with y|y|y
    · rw [if_pos (by omega)]
      exact h p _ l ((if_pos (by omega : t ≤ n)).symm.trans b) x
    · subst t
      have e : v.a.throne n = some p := (if_pos (Nat.le_refl n)).symm.trans b
      rw [if_neg (by omega),inheritAt,e]
      rfl
    · rw [if_neg (by omega)] at b ⊢
      exact b
  by_cases z : k = .meet
  · subst k; exact JointWitness.meet v n h
  cases k <;> rename_i b <;> cases b <;> first | exact h | contradiction

theorem obtainLate (s : Setting) :
    ∃ w, occupied w ∧ (∀ k, Role.check s k → Role.check w k) ∧
      (w.a.Full → s.a.Full) := by
  by_cases h : ∃ t, s.a.ascent ≤ t ∧ s.a.coming ≤ t ∧ s.a.throne t ≠ some s.a.jesus
  · obtain ⟨t,a,c,n⟩ := h
    exact ⟨_,filled s t,keep s t a c,All31.keepTargets s t a n⟩
  refine ⟨s,⟨s.a.jesus,s.a.ascent+s.a.coming,?_⟩,fun _ => id,id⟩
  intro t x
  exact Classical.byContradiction (fun e => h ⟨_,by omega,by omega,e⟩)


end Extension

def covers (xs : List Cost) :=
  ∀ w : HearingRecord, (∀ i, key i ∈ xs → Role.check (reg w) i) →
    (∀ j, bonus j ∈ xs → extra w j) → (reg w).a.Full ∧ Simeon.goal w

/-- With an arbitrary original record we can make all seven last
conditions true without changing the register or Simeon's testimony. -/
theorem strip {xs} (h : Canon.Enough read target xs) : covers xs := by
  intro w a b
  have g : target (CompleteWork.add w) := by
    apply h
    intro i m
    rcases i with (k|j)|z
    · exact a k m
    · exact (CompleteWork.preserved w j).mpr (b j m)
    · exact CompleteWork.other _ z
  exact ⟨g.1.1,(g.1.2.1 _).mpr rfl⟩

theorem needsBase {xs} (h : covers xs) :
    Role.price (xs.filterMap project) := by
  intro v s
  obtain ⟨u,late,holds,back⟩ := obtainLate v
  obtain ⟨w,e,_,k⟩ := occupant u late
  apply back
  rw [←e]
  apply (h w _ (fun j _ => k j)).1
  intro i m
  rw [e]
  exact holds i (s i (List.mem_filterMap.mpr ⟨_,m,rfl⟩))

theorem needsFive {xs} (h : covers xs) (k) : bonus k ∈ xs := by
  apply Classical.byContradiction
  intro n
  let u := fun j : Bonus => j ≠ k
  have p : allowed u := fun m d => m (by unfold u; rw [←d]; decide)
  have g : extra (file u False) = u := exactFile u False p (fun a => a _ rfl)
  have a : (reg (file u False)).a.Full ∧ Simeon.goal (file u False) := by
    apply h _ (fun i _ => Role.every i)
    intro j m
    rw [g]
    exact fun e => n (e ▸ m)
  exact (Appointment.positive _ _).mp a.2

theorem migrate (w : HearingRecord) (s : ∀ i, CompleteWork.oldPay true w i) :
    ∀ i, Role.check (reg w) i :=
  fun i => Role.migrate _ (fun j _ => s (.inl j)) i (s (.inl i))

theorem needsSeven {xs} (h : Canon.Enough read target xs) (k) : more k ∈ xs := by
  apply Classical.byContradiction
  intro miss
  apply CompleteWork.fails true k
  apply h
  intro i m
  rcases i with (j|j)|j
  · exact migrate _ (CompleteWork.accepted (some k) true) j
  · exact CompleteWork.accepted (some k) true (.inr j)
  · exact CompleteWork.new (some k) j (fun e => miss ((Option.some.inj e).symm ▸ m))

theorem needsAll {xs} (h : Canon.Enough read target xs) (ds)
    (s : ds ⊆ xs.filterMap project) : order ds ⊆ xs := by
  intro i m
  rcases List.mem_append.mp m with a|a
  · obtain ⟨j,n,rfl⟩ := List.mem_map.mp a
    obtain ⟨x,z,e⟩ := List.mem_filterMap.mp (s n)
    rcases x with (k|k)|k
    · obtain rfl := Option.some.inj e
      exact z
    · contradiction
    · contradiction
  rcases List.mem_append.mp a with b|b
  · obtain ⟨j,_,rfl⟩ := List.mem_map.mp b
    exact needsFive (strip h) j
  · obtain ⟨j,_,rfl⟩ := List.mem_map.mp b
    exact needsSeven h j

/-- This is a statement about *all* lists made up of the 118+5+7
allowed keys. It makes no minimality claim about other languages. -/
theorem alternatives (xs) :
    Canon.Enough read target xs ↔ order Role.menu ⊆ xs ∨ order Role.otherMenu ⊆ xs := by
  constructor
  · intro h
    exact ((Role.alternatives _).mp ((Role.exact _).mp (needsBase (strip h)))).imp
      (needsAll h _) (needsAll h _)
  · rintro (s|s) w a
    · exact high _ ((Role.exact _).mp Role.optimum.1) w (fun _ m => a _ (s m))
    · exact high _ ((Role.exact _).mp Role.optimum.2.1) w (fun _ m => a _ (s m))

theorem lower (xs) (h : Canon.Enough read target xs) :
    113 ≤ xs.length ∧ (xs.length ≤ 113 →
      xs.Perm (order Role.menu) ∨ xs.Perm (order Role.otherMenu)) := by
  rcases (alternatives xs).mp h with s|s
  · have r := Canon.compare (once Role.size.2) s
    rw [bookSize.2.1] at r
    exact ⟨r.1,fun n => .inl (r.2 n)⟩
  · have r := Canon.compare (once Role.otherSize.2.2) s
    rw [bookSize.2.2] at r
    exact ⟨r.1,fun n => .inr (r.2 n)⟩

def selected := includeA0 (order Role.otherMenu)

theorem total :
    Canon.Enough (law read) (actual target) selected ∧ selected.length = 114 ∧
    ∀ xs, Canon.Enough (law read) (actual target) xs → 114 ≤ xs.length := by
  have p := minimum (high _ ((Role.exact _).mp Role.optimum.2.1))
    (fun xs h => (lower xs h).1)
  rw [bookSize.2.2] at p
  exact p

/-- This rules out a proof by contradictory premises. It also
separates authority over a person from that person's assent. -/
theorem realized :
    ∃ w, distinct w ∧ (∀ i, read w i) ∧ target w ∧ Simeon.goal w ∧
      ¬ (Appointment.world w.hearing).b.reply (reg w).a.first := by
  obtain ⟨w,d,s,g,n,r⟩ := CompleteWork.realized true
  refine ⟨w,d,?_,g,n,r⟩
  intro i
  rcases i with (k|k)|k
  · exact migrate w (fun j => s (.inl j)) k
  · exact s (.inl (.inr k))
  · exact s (.inr k)

/-- Asking only the 31 questions leaves the title free. -/
theorem noTitle :
    ∃ w : HearingRecord, Role.accept (reg w) Role.otherMenu ∧ (reg w).a.Full ∧
      ¬ Simeon.goal w := by
  obtain ⟨w,_,h,f,_⟩ := realized
  let u : HearingRecord := {w with hearing := {w.hearing with christ := fun _ => False}}
  exact ⟨u,fun i _ => h (key i),f.1.1,fun a => a⟩

/-- The same scheme, ending at the five extra claims. -/
def middle (ds : List Key) := ds.map key ++ JointWitness.more.map bonus
def title (w : HearingRecord) := (reg w).a.Full ∧ Simeon.goal w

theorem withFive (ds : List Key) (c : Role.chosen ds) :
    Canon.Enough read All31.aim (middle ds) := by
  intro w a
  have f := Role.takeEither ds c (reg w) (fun i m =>
    a (key i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩))))
  refine ⟨f,(force w (fun i _ => f i) ?_).2⟩
  exact fun j => a (bonus j) (List.mem_append.mpr (.inr
    (List.mem_map.mpr ⟨j,by cases j <;> decide,rfl⟩)))

theorem coversTitle {xs} (s : Canon.Enough read title xs) : covers xs := by
  intro w a b
  have u := s (CompleteWork.add w) (by
    intro i m
    rcases i with (k|j)|z
    · exact a k m
    · exact (CompleteWork.preserved w j).mpr (b j m)
    · exact CompleteWork.other _ z)
  exact u

theorem middleLower (xs) (h : Canon.Enough read title xs) : 106 ≤ xs.length := by
  have u := coversTitle h
  have req (ds : List Key) (d : ds.Nodup) (n : ds.length = 101)
      (s : ds ⊆ xs.filterMap project) : 106 ≤ xs.length := by
    have single : (middle ds).Nodup := by
      unfold middle List.Nodup
      rw [List.pairwise_append]
      refine ⟨?_,by decide,?_⟩
      · apply List.pairwise_map.mpr
        simpa [List.Nodup,key] using d
      · intro i a j b
        obtain ⟨k,_,rfl⟩ := List.mem_map.mp a
        obtain ⟨r,_,rfl⟩ := List.mem_map.mp b
        simp [key,bonus]
    have paid : middle ds ⊆ xs := by
      intro i m
      rcases List.mem_append.mp m with a|a
      · obtain ⟨j,q,rfl⟩ := List.mem_map.mp a
        obtain ⟨x,z,e⟩ := List.mem_filterMap.mp (s q)
        rcases x with (k|k)|k
        · obtain rfl := Option.some.inj e
          exact z
        · contradiction
        · contradiction
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp a
      exact needsFive u j
    have m : (middle ds).length = 106 := by simp [middle,n,JointWitness.more]
    rw [←m]
    exact (Canon.compare single paid).1
  rcases (Role.alternatives _).mp ((Role.exact _).mp (needsBase u)) with a|a
  · exact req _ Role.size.2 Role.size.1 a
  · exact req _ Role.otherSize.2.2 Role.otherSize.2.1 a

/-- Even if the required output is reduced to 31 + the title,
107 are necessary within this particular vocabulary. -/
theorem middleCount :
    Canon.Enough (law read) (actual All31.aim) (includeA0 (middle Role.otherMenu)) ∧
    (includeA0 (middle Role.otherMenu)).length = 107 ∧
    ∀ xs, Canon.Enough (law read) (actual title) xs → 107 ≤ xs.length := by
  refine ⟨(normal _ _ _).mpr (withFive _ ((Role.exact _).mp Role.optimum.2.1)),rfl,?_⟩
  intro xs h
  exact Nat.le_trans (Nat.succ_le_succ (middleLower _
    ((Canon.Existence.price _ _ _).mp h).2)) (below _ h)

theorem coreCount :
    Canon.Enough (law Role.check) (actual UseTogether.full) (includeA0 Role.otherMenu) ∧
    (includeA0 Role.otherMenu).length = 102 ∧
    ∀ xs, Canon.Enough (law Role.check) (actual UseTogether.full) xs → 102 ≤ xs.length :=
  ⟨(normal _ _ _).mpr Role.optimum.2.1,rfl,Role.existence.2.2⟩

end Basis.Inventory
