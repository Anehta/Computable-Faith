import Refine
/-! Keep two targets distinct. The literal t31 gives an ever-living
individual and makes promises to every welcomed individual. It does
not put the ever-living witness inside the welcomed class. -/
namespace Basis.Inventory.Scope
open Canon.Free Canon.Existence JointWitness
open Hope Hope.History
open Waiting (Scene Add pay eleven)
set_option maxHeartbeats 20000000
set_option maxRecDepth 14000

abbrev Ticket := Waiting.Fee
def k (j : Key) : Ticket := .inl (key j)
def b (j : Bonus) : Ticket := .inl (bonus j)
def c (j : CompleteWork.Further) : Ticket := .inl (more j)
def f (i : Add) : Ticket := .inr i

def keep (positive : Bool) :=
  if positive then ReturnCheck.keep else ReturnCheck.keep.erase Key.received
def menu (positive : Bool) : List Ticket :=
  (order (keep positive)).map Sum.inl ++ eleven.map Sum.inr
def purpose (positive : Bool) (s : Scene) :=
  Waiting.goal s ∧ (positive = true → ∃ i, (reg s.w).a.welcomed i)
def enough (positive : Bool) := Canon.Enough pay (purpose positive)
def count (positive : Bool) : Nat := if positive then 122 else 121
def paid (s : Scene) (xs : List Ticket) := ∀ i ∈ xs, pay s i

theorem sizes (p) :
    (keep p).Nodup ∧ (menu p).Nodup ∧
    (menu p).length+1 = count p ∧ (includeA0 (menu p)).length = count p := by
  have r : (keep p).Nodup := by cases p <;> decide
  refine ⟨r,?_,by cases p <;> rfl,by cases p <;> rfl⟩
  unfold menu List.Nodup
  rw [List.pairwise_append]
  refine ⟨?_,by decide,?_⟩
  · apply List.pairwise_map.mpr
    simpa [List.Nodup] using Inventory.once r
  · intro i a j q
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp q
    simp

theorem basePaid {p s} (h : paid s (menu p)) : Role.accept (reg s.w) (keep p) :=
  fun j m => h (k j) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨key j,
      List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,m,rfl⟩)),rfl⟩)))

theorem newPaid {p s} (h : paid s (menu p)) :
    ∀ j, Waiting.asks (reg s.w) s.x j :=
  fun j => h (f j) (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨j,by cases j <;> decide,rfl⟩)))

abbrev useWitness (v : Setting) : Setting := {v with a := {v.a with
  welcomed := fun _ => True, home := fun _ _ => True, alive := fun _ _ => True
  tears := fun _ _ => False}}

theorem no113 (j) : j ∈ keep false ↔ j ≠ .received ∧ j ∈ ReturnCheck.keep :=
  List.Nodup.mem_erase_iff ReturnCheck.omitted.2.1

theorem first (v : Setting) (h : Role.accept v (keep false)) :
    Role.accept (useWitness v) ReturnCheck.keep := by
  intro i m
  by_cases g : i = .received
  · subst i; exact ⟨v.a.first,trivial⟩
  have a := h i ((no113 _).mpr ⟨g,m⟩)
  by_cases t : i = .meet
  · subst i
    intro q u
    apply (show Source.four v from a) q
    cases u with
    | actual j => exact @Source.Test.actual v.a j
    | positive _ l => exact .positive _ l
    | discerns x y => exact @Source.Test.discerns v.a x y
    | offers x y => exact @Source.Test.offers v.a x y
  by_cases j : i = .entry
  · subst i; exact fun _ _ => trivial
  by_cases u : i = .noExile
  · subst i; exact fun _ _ _ _ _ => trivial
  by_cases x : i = .inhabit
  · subst i; exact fun _ _ _ _ _ => trivial
  by_cases d : i = .noTears
  · subst i; exact fun _ _ _ _ _ => id
  by_cases dn : i = .noDeath
  · subst i; exact (ReturnCheck.omitted.2.2.2.2 m).elim
  cases i <;> rename_i z <;> cases z <;> first | exact a | contradiction

theorem basic (v : Setting) (x : Extra v.a) (h : Role.accept v (keep false))
    (e : ∀ i, Waiting.asks v x i) : v.a.goal .t08 ∧ v.a.goal .t11 ∧
    v.a.goal .t14 ∧ missing v.a x := by
  have r := ReturnCheck.before _ (first v h)
  obtain ⟨a,y,t⟩ := Waiting.early _ r
  refine ⟨a,y,t,e .purpose,?_⟩
  intro i m
  cases i with
  | entrusted => exact Waiting.recipient (ReturnCheck.neutral (useWitness v)) x r
  | gift => exact e .gift
  | faithful => exact e .faithful
  | death => exact e .death
  | life => exact e .life
  | home => exact e .home
  | meeting => exact e .meeting
  | pending => exact e .pending
  | _ => simp [further] at m

/-- Changing the interpretation of the welcomed class is never used to
infer facts about that class in the original register. -/
theorem front (v : Setting) (x : Extra v.a) (h : Role.accept v (keep false))
    (e : ∀ i, Waiting.asks v x i) : Waiting.returns v x := by
  obtain ⟨a,y,t,d⟩ := basic v x h e
  have r : relevant v.a := ⟨(trinity _ x a).1,y,t⟩
  obtain ⟨u,p,o,n⟩ := dated v.a x r d (e .observation)
  have w : v.a.coming = u := e .date _ n
  subst u
  exact ⟨e .past,p,n,o,identifies _ _ r d⟩

/-- Recover the literal t31 using one living witness from the encounter.
This does not establish a single instance of welcome. -/
theorem last (v : Setting) (x : Extra v.a) (h : Role.accept v (keep false))
    (r : Waiting.returns v x) : v.a.goal .t31 := by
  obtain ⟨i,_,_,u⟩ := r.2.2.1.1
  have after : v.a.coming ≤ v.a.beginning := h .afterComing (by decide)
  refine ⟨after,?_,i,fun t g => (u _ (Nat.le_trans after g)).1⟩
  intro j m t g
  have reside : v.a.home j t := by
    induction g with
    | refl => exact h .entry (by decide) _ m
    | step l ih => exact h .noExile (by decide) _ _ m l ih
  exact ⟨h .inhabit (by decide) _ _ m g reside,reside,
    h .noTears (by decide) _ _ m g reside,
    fun death => (u _ (Nat.le_trans after g)).2 ⟨j,death⟩⟩

theorem complete (v : Setting) (x : Extra v.a) (h : Role.accept v (keep false))
    (r : Waiting.returns v x) : v.a.Full := by
  have h' : Role.accept (useWitness v) Role.otherMenu := by
    intro i m
    by_cases a : i = .arrive
    · subst i; exact Nat.le_trans r.1 (Nat.le_of_lt r.2.1)
    by_cases g : i = .returnPledge
    · subst i; exact fun _ => r.2.2.2.1
    by_cases d : i = .noDeath
    · subst i
      obtain ⟨_,_,_,u⟩ := r.2.2.1.1
      have late : v.a.coming ≤ v.a.beginning := h .afterComing (by decide)
      exact fun j _ _ b _ death => (u _ (Nat.le_trans late b)).2 ⟨j,death⟩
    exact first v h _ ((ReturnCheck.mem _).mpr ⟨d,(Waiting.leftMem _).mpr ⟨a,g,m⟩⟩)
  have ans := Role.optimum.2.1 _ h'
  intro j
  have t := ans j
  cases j <;> first | exact t | exact last v x h r

theorem high (p) : enough p (menu p) := by
  intro s h
  have a := basePaid h
  cases p with
  | true =>
    exact ⟨Waiting.high _ ((ReturnCheck.equivalent s).mp h),fun _ => a .received (by decide)⟩
  | false =>
    have r := front _ _ a (newPaid h)
    have z := complete _ _ a r
    have v (i) (m : i ∈ plus) : read s.w i :=
      h (.inl i) (List.mem_append.mpr (.inl (List.mem_map.mpr
        ⟨i,List.mem_append.mpr (.inr m),rfl⟩)))
    refine ⟨⟨finish s.w z (a .lordName (by decide)) (a .afterThird (by decide)) ?_ ?_,r⟩,nofun⟩
    · exact fun j => v (bonus j) (List.mem_append.mpr (.inl
        (List.mem_map.mpr ⟨j,by cases j <;> decide,rfl⟩)))
    · exact fun j => v (more j) (List.mem_append.mpr (.inr
        (List.mem_map.mpr ⟨j,CompleteWork.available j,rfl⟩)))

theorem welcomed (s) (h : purpose true s) :
    ∃ i, (reg s.w).a.welcomed i ∧
      ∀ t, (reg s.w).a.beginning ≤ t → (reg s.w).a.Future i t := by
  obtain ⟨i,r⟩ := h.2 rfl
  exact ⟨i,r,(h.1.1.1.1 .t31).2.1 i r⟩

end Basis.Inventory.Scope
