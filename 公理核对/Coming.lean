import Audit
import Basis.ReturnName

/-! Ask a stronger question than t19. Remove both the promise (#74)
and the chronological order (#78) before proving a future meeting.
No minimality assertion about the resulting combined count. -/
namespace Basis.Inventory.Waiting
open Canon.Free Canon.Existence JointWitness
open CompleteWork (Cost)
open Simeon (HearingRecord)
open Hope Hope.History
set_option maxHeartbeats 18000000
set_option maxRecDepth 16000

def left := (Role.otherMenu.erase Key.returnPledge).erase Key.arrive

theorem oldCount : left.length = 99 ∧ left.Nodup ∧
    Key.returnPledge ∉ left ∧ Key.arrive ∉ left := by
  exact ⟨rfl,by decide,by decide,by decide⟩

theorem leftMem (k) : k ∈ left ↔ k ≠ .arrive ∧ k ≠ .returnPledge ∧ k ∈ Role.otherMenu := by
  have n := Role.otherSize.2.2
  have m := List.Nodup.sublist (List.erase_sublist Key.returnPledge _) n
  rw [left,List.Nodup.mem_erase_iff m,List.Nodup.mem_erase_iff n]

/-- Build a different record only to extract the earlier three theorems.
The original record keeps its own dates, places and events throughout. -/
abbrev auxiliary (v : Setting) : Setting := {v with a := {v.a with
  coming := v.a.ascent
  beginning := v.a.ascent
  judges := fun _ _ => True
  appears := fun _ _ => True
  home := fun _ _ => True
  alive := fun _ _ => True
  tears := fun _ _ => False
  perishes := fun _ _ => False}}

theorem safe (v : Setting) (h : Role.accept v left) :
    Role.accept (auxiliary v) Role.otherMenu := by
  intro k m
  by_cases d : k = .arrive
  · subst k; exact Nat.le_refl _
  by_cases p : k = .returnPledge
  · subst k; exact fun _ => trivial
  have a := h k ((leftMem _).mpr ⟨d,p,m⟩)
  by_cases t : k = .meet
  · subst k
    intro q i
    apply (show Source.four v from a) q
    cases i with
    | actual r => exact @Source.Test.actual v.a r
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns v.a x y
    | offers x y => exact @Source.Test.offers v.a x y
  by_cases u : k = .jurisdiction
  · subst k; exact fun _ _ _ _ => trivial
  by_cases g : k = .afterComing
  · subst k; exact Nat.le_refl _
  by_cases r : k = .entry
  · subst k; exact fun _ _ => trivial
  by_cases z : k = .noExile
  · subst k; exact fun _ _ _ _ _ => trivial
  by_cases x : k = .inhabit
  · subst k; exact fun _ _ _ _ _ => trivial
  by_cases y : k = .noTears
  · subst k; exact fun _ _ _ _ _ => id
  by_cases j : k = .noDeath
  · subst k; exact fun _ _ _ _ _ => id
  cases k <;> rename_i b <;> cases b <;> first | exact a | contradiction

theorem early (v : Setting) (h : Role.accept v left) :
    v.a.goal .t08 ∧ v.a.goal .t11 ∧ v.a.goal .t14 := by
  have f := Role.optimum.2.1 (auxiliary v) (safe v h)
  exact ⟨f .t08,f .t11,f .t14⟩

inductive Add where
  | purpose | gift | faithful | death | life | home | meeting | pending
  | past | observation | date
  deriving DecidableEq, Repr

def eleven := [Add.purpose,.gift,.faithful,.death,.life,.home,.meeting,.pending,
  .past,.observation,.date]

def asks (v : Setting) (x : Extra v.a) : Add → Prop
  | .purpose => ∀ i, v.a.goalRaise v.a.jesus i → x.plan v.a.root i
  | .gift => (applyTo v.a x).rule .gift
  | .faithful => (applyTo v.a x).rule .faithful
  | .death => (applyTo v.a x).rule .death
  | .life => (applyTo v.a x).rule .life
  | .home => (applyTo v.a x).rule .home
  | .meeting => (applyTo v.a x).rule .meeting
  | .pending => (applyTo v.a x).rule .pending
  | .past => v.a.ascent ≤ x.today
  | .observation => observed v.a x
  | .date => calendar v.a x

/-- #29 and #83 together already provide the shared beneficiary. -/
theorem recipient (v : Setting) (x : Extra v.a) (h : Role.accept v left) :
    (applyTo v.a x).rule .entrusted := by
  obtain ⟨i,a⟩ := (show ∃ i, v.a.people i from h .given (by decide))
  exact ⟨i,a,h .guest (by decide) i a⟩

theorem link (v : Setting) (x : Extra v.a) (h : Role.accept v left)
    (f : ∀ i, asks v x i) : missing v.a x := by
  refine ⟨f .purpose,?_⟩
  intro i m
  cases i with
  | entrusted => exact recipient v x h
  | gift => exact f .gift
  | faithful => exact f .faithful
  | death => exact f .death
  | life => exact f .life
  | home => exact f .home
  | meeting => exact f .meeting
  | pending => exact f .pending
  | _ => simp [further] at m

def returns (v : Setting) (x : Extra v.a) :=
  v.a.ascent ≤ x.today ∧ x.today < v.a.coming ∧
  (applyTo v.a x).opening v.a.coming ∧
  v.a.appears v.a.jesus v.a.coming ∧
  Logos.ExactlyOne (fun p => v.a.Universal (some p) ∧
    ∃ t, x.today < t ∧ (applyTo v.a x).finalAt p t)

theorem recover (v : Setting) (x : Extra v.a) (h : Role.accept v left)
    (f : ∀ i, asks v x i) : Role.accept v Role.otherMenu ∧ returns v x := by
  obtain ⟨t,y,j⟩ := early v h
  have r : relevant v.a := ⟨(trinity v.a x t).1,y,j⟩
  have s := link v x h f
  obtain ⟨d,u,p,o⟩ := dated v.a x r s (f .observation)
  have e : v.a.coming = d := f .date _ o
  subst d
  have past : v.a.ascent ≤ x.today := f .past
  refine ⟨?_,past,u,o,p,identifies _ _ r s⟩
  intro k m
  by_cases a : k = .arrive
  · subst k; exact Nat.le_trans past (Nat.le_of_lt u)
  by_cases b : k = .returnPledge
  · subst k; exact fun _ => p
  exact h k ((leftMem k).mpr ⟨a,b,m⟩)

structure Scene where
  w : HearingRecord
  x : Extra (reg w).a

abbrev Fee := Sum Cost Add
def pay (s : Scene) : Fee → Prop
  | .inl i => read s.w i
  | .inr j => asks (reg s.w) s.x j
def menu : List Fee := (order left).map Sum.inl ++ eleven.map Sum.inr
def goal (s : Scene) := target s.w ∧ returns (reg s.w) s.x

theorem once : menu.Nodup := by
  unfold menu List.Nodup
  rw [List.pairwise_append]
  refine ⟨?_,by decide,?_⟩
  · apply List.pairwise_map.mpr
    simpa [List.Nodup] using Inventory.once oldCount.2.1
  · intro i a j b
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp b
    simp

theorem high : Canon.Enough pay goal menu := by
  intro s h
  have old : ∀ i ∈ order left, read s.w i :=
    fun i m => h (.inl i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)))
  have f : ∀ i, asks (reg s.w) s.x i := fun i =>
    h (.inr i) (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨i,by cases i <;> decide,rfl⟩)))
  obtain ⟨back,g⟩ := recover (reg s.w) s.x (fun i m =>
    old (key i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)))) f
  refine ⟨Inventory.high _ ((Role.exact _).mp Role.optimum.2.1) s.w ?_,g⟩
  intro i m
  rcases List.mem_append.mp m with u|u
  · obtain ⟨k,a,rfl⟩ := List.mem_map.mp u
    exact back k a
  exact old i (List.mem_append.mpr (.inr u))

theorem sufficient :
    Canon.Enough (law pay) (actual goal) (includeA0 menu) ∧
    (includeA0 menu).length = 123 :=
  ⟨(normal _ _ _).mpr high,rfl⟩

/-- Start with any model of the 101, and add the identity and office
data without touching any field in the original register. -/
theorem extend (v : Setting) (a : Role.accept v Role.otherMenu) :
    ∃ w : HearingRecord, reg w = v ∧ ∀ i ∈ order Role.otherMenu, read w i := by
  have f := Role.optimum.2.1 v a
  obtain ⟨w,e,_,g⟩ := occupant v ⟨_,_,f .t21⟩
  have l : reg (CompleteWork.add w) = v := e
  refine ⟨CompleteWork.add w,l,?_⟩
  intro i m
  rcases List.mem_append.mp m with u|u
  · obtain ⟨k,n,rfl⟩ := List.mem_map.mp u
    change Role.check (reg (CompleteWork.add w)) k
    rw [l]
    exact a k n
  rcases List.mem_append.mp u with d|d
  · obtain ⟨k,_,rfl⟩ := List.mem_map.mp d
    exact (CompleteWork.preserved w k).mpr (g k)
  obtain ⟨k,_,rfl⟩ := List.mem_map.mp d
  exact CompleteWork.other w k

theorem realizeUsing (v : Setting) (x : Extra v.a) (a : Role.accept v Role.otherMenu)
    (b : ∀ k, asks v x k) : ∃ s, (∀ i ∈ menu, pay s i) ∧ goal s := by
  obtain ⟨w,e,g⟩ := extend v a
  subst v
  have all : ∀ i ∈ menu, pay ⟨w,x⟩ i := by
    intro i m
    rcases List.mem_append.mp m with m|m
    · obtain ⟨k,u,rfl⟩ := List.mem_map.mp m
      apply g k
      rcases List.mem_append.mp u with l|l
      · obtain ⟨j,q,rfl⟩ := List.mem_map.mp l
        exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,((leftMem _).mp q).2.2,rfl⟩))
      exact List.mem_append.mpr (.inr l)
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp m
    exact b j
  exact ⟨_,all,high _ all⟩

open Variant Hope.Examples

theorem model101 : Role.accept (edit True True 9) Role.otherMenu := by
  intro k m
  have h := ((Role.strict).1 _ Role.witness) k m
  by_cases d : k = .meet
  · subst k
    intro q a
    apply (show Source.four good from h) q
    cases a with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ t => exact .positive _ t
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases n : k = .noDeath
  · subst k
    intro i t r l p death
    exact h i t r l p ⟨death.1,Nat.lt_trans death.2 (by decide : 9 < 10)⟩
  by_cases p : k = .returnPledge
  · subst k; exact fun _ => ⟨rfl,rfl,trivial,trivial⟩
  cases k <;> rename_i u <;> cases u <;> first | exact h | contradiction

theorem realized : ∃ s, (∀ i ∈ menu, pay s i) ∧ goal s := by
  apply realizeUsing (edit True True 9) (sceneAt True True 9) model101
  have h := Examples.full 9 (Nat.le_refl _)
  intro k
  cases k with
  | purpose => exact h.1
  | gift => exact h.2 .gift (by decide)
  | faithful => exact h.2 .faithful (by decide)
  | death => exact h.2 .death (by decide)
  | life => exact h.2 .life (by decide)
  | home => exact h.2 .home (by decide)
  | meeting => exact h.2 .meeting (by decide)
  | pending => exact h.2 .pending (by decide)
  | past => exact (by decide : (edit True True 9).a.ascent ≤ 8)
  | observation => exact transparent _ _ _
  | date => exact calendar9 _ _

/-- Do not equate t19 with a future event relative to today. Even
with the 114 and an ascension already past, there need be no appearance
later than the day of asking. Time indices are purely illustrative. -/
theorem insufficient :
    ∃ (w : HearingRecord) (today : Nat), (∀ i ∈ order Role.otherMenu, read w i) ∧
      target w ∧ (reg w).a.ascent ≤ today ∧
      ¬∃ t, today < t ∧ (reg w).a.appears (reg w).a.jesus t := by
  obtain ⟨w,e,p⟩ := extend _ model101
  refine ⟨w,10,p,Inventory.high _ ((Role.exact _).mp Role.optimum.2.1) _ p,?_⟩
  rw [e]
  refine ⟨by decide,?_⟩
  rintro ⟨t,l,ns⟩
  have q : t = 9 := ns.2.1
  omega

end Basis.Inventory.Waiting
