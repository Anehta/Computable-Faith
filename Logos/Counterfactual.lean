import Logos.Contexts
import Logos.Event

/-!
Keep the instance link R04.1. For the counterfactual "there are no
instances of resurrection", suspend two additional confidence claims.
Compute the least change from *any* admissible starting point, even if
four further semantic links are selected independently. Minimality is
inclusion of changed coordinates, not just optimality of a cardinality.
-/
namespace Logos.Counterfactual
open Logic Joint Support Activity

set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024

structure Reading where
  future : Bool
  promised : Bool
  enduring : Bool
  dominion : Bool

def basic : Reading := ⟨false,false,false,false⟩
def strict : Reading := ⟨true,true,true,true⟩

/-- The first two options treat a future resurrection as implying some
instance in the time range of R04. The other two supply converses. -/
def Links (s : Reading) (v : Meaning) :=
  (s.future = true → v 699 → v 1) ∧
  (s.promised = true → v 701 → v 1) ∧
  (s.enduring = true → v 709 → v 0) ∧
  (s.dominion = true → ¬ v 710 → v 0)

def Trial (s : Reading) (v : Meaning) :=
  Accepts Repair.test allLaws v ∧ ¬ v 1 ∧ Links s v

def install (s : Reading) (k : Nat) : Option Bool :=
  if k = 0 ∨ k = 1 ∨ k = 705 then some false
  else if k = 2 ∨ k = 697 ∨ k = 698 then some true
  else if k = 699 ∧ s.future = true then some false
  else if k = 701 ∧ s.promised = true then some false
  else if k = 709 ∧ (s.enduring = true ∨ s.dominion = true) then some false
  else if k = 710 ∧ s.dominion = true then some true
  else none

def revise (s : Reading) (v : Meaning) : Meaning :=
  fun k => match install s k with
    | some b => b = true
    | none => v k

def area : Nat := 2^0 + 2^1 + 2^2 + 2^697 + 2^698 + 2^699 + 2^701 + 2^705 + 2^709 + 2^710

theorem outside (s : Reading) (v : Meaning) : FixedOutside area v (revise s v) := by
  intro k h
  have ok : k ≠ 0 ∧ k ≠ 1 ∧ k ≠ 2 ∧ k ≠ 697 ∧ k ≠ 698 ∧ k ≠ 699 ∧
      k ≠ 701 ∧ k ≠ 705 ∧ k ≠ 709 ∧ k ≠ 710 := by
    repeat' first | constructor | (rintro rfl; revert h; decide)
  obtain ⟨a,b,c,d,e,f,g,i,j,m⟩ := ok
  simp [revise,install,a,b,c,d,e,f,g,i,j,m]

theorem stable_background : stable Event.rest area = true := by decide

theorem keep_record (s : Reading) (v : Meaning) :
    Evidence (revise s v) ↔ Evidence v := by
  simp [Evidence,revise,install]

theorem works (s : Reading) {v : Meaning} (h : Accepts Repair.test allLaws v) :
    Trial s (revise s v) := by
  obtain ⟨law,other⟩ := (Event.split v).mp ((Contexts.test_iff v).mp h)
  have keep := preserve (outside s v) other stable_background
  have statement : v 704 := ((Event.relevant_iff v).mp law).2.2.1.1
  refine ⟨(Contexts.test_iff _).mpr ((Event.split _).mpr
    ⟨(Event.relevant_iff _).mpr ?_,keep⟩),by simp [revise,install],?_⟩
  · simp [Event.conditions,revise,install,statement]
    intro a b
    obtain ⟨_,_,_,_,_,_,last⟩ := (Event.relevant_iff v).mp law
    cases ee : s.enduring <;> cases dd : s.dominion <;> simp [ee,dd] at a b
    exact last a b
  · unfold Links
    refine ⟨?_,?_,?_,?_⟩ <;> intro on <;> simp [revise,install,on]

theorem forced {s : Reading} {w : Meaning} (h : Trial s w)
    (i : Nat) : revise s w i = w i := by
  obtain ⟨valid,none,fut,prom,endure,dom⟩ := h
  obtain ⟨futile,_,⟨said,trust⟩,⟨cause,empty⟩,⟨_,_,sin⟩,_,last⟩ :=
    (Event.relevant_iff w).mp ((Event.split w).mp ((Contexts.test_iff w).mp valid)).1
  have notRaised := cause none
  have noTrust : ¬ w 705 := fun a => notRaised (trust ⟨said,a⟩)
  by_cases a : i = 0 ∨ i = 1 ∨ i = 705
  · rcases a with rfl|rfl|rfl <;> simp [revise,install,none,notRaised,noTrust]
  by_cases b : i = 2 ∨ i = 697 ∨ i = 698
  · rcases b with rfl|rfl|rfl <;> simp [revise,install,futile notRaised,empty notRaised,sin notRaised]
  by_cases c : i = 699 ∧ s.future = true
  · obtain ⟨rfl,on⟩ := c
    have bad : ¬ w 699 := fun h => none (fut on h)
    simp [revise,install,on,bad]
  by_cases d : i = 701 ∧ s.promised = true
  · obtain ⟨rfl,on⟩ := d
    have bad : ¬ w 701 := fun h => none (prom on h)
    simp [revise,install,on,bad]
  by_cases e : i = 709 ∧ (s.enduring = true ∨ s.dominion = true)
  · obtain ⟨rfl,on⟩ := e
    have bad : ¬ w 709 := by
      intro p
      rcases on with yes|yes
      · exact notRaised (endure yes p)
      · exact notRaised (dom yes (last p))
    simp [revise,install,on,bad]
  by_cases f : i = 710 ∧ s.dominion = true
  · obtain ⟨rfl,on⟩ := f
    have yes : w 710 := Classical.byContradiction fun p => notRaised (dom on p)
    simp [revise,install,on,yes]
  simp only [revise,install,a,b,c,d,e,f,if_false]

def AtMost (start x y : Meaning) :=
  ∀ i, start i ≠ x i → start i ≠ y i

theorem minimum {s : Reading} {v w : Meaning} (h : Trial s w) :
    AtMost v (revise s v) w := by
  intro k changed same
  apply changed
  rw [same,← forced h k]
  unfold revise
  cases install s k <;> simp [same]

/-- Every alternative witness must change every changed coordinate of
this witness. Conversely these are the only forced changes. -/
theorem best (s : Reading) {v : Meaning} (h : Accepts Repair.main allLaws v) :
    Trial s (revise s v) ∧
    ∀ w, Trial s w → (AtMost v w (revise s v) ↔ w = revise s v) := by
  have ok : Accepts Repair.test allLaws v :=
    fun p hp _ => (Repair.equivalent _).mp h p hp trivial
  refine ⟨works s ok,?_⟩
  intro w valid
  constructor
  · intro least
    funext k
    by_cases same : v k = w k
    · exact same.symm.trans (Classical.byContradiction fun a => minimum valid k a same)
    · have changed := least k same
      rw [← forced valid k]
      unfold revise at *
      cases eq : install s k with
      | some b => rfl
      | none => exact (changed (by simp [eq])).elim
  · rintro rfl _ hk
    exact hk

theorem triggers (s : Reading) {v : Meaning} (h : Accepts Repair.main allLaws v) :
    Active (revise s v) Directory.entries[94] ∧
    Active (revise s v) Directory.entries[95] ∧
    Active v Directory.entries[98] := by
  have none := (best s h).1.2.1
  have yes : Risen v := four_routes ((Contexts.main_iff v).mp h) (.inl rfl)
  exact ⟨none,none,yes⟩

open Directory Scope Dual

/-- If the other 597 clauses are retained, both extra assumptions of the
main reading must be suspended. This is a statement about this interval
of subtheories, not about arbitrary rewrites. -/
theorem suspension (p : Select) (lo : ∀ i, Repair.test i → p i)
    (hi : ∀ i, p i → Repair.main i) (s : Reading) :
    (∃ v, Accepts p allLaws v ∧ ¬ v 1 ∧ Links s v) ↔ p = Repair.test := by
  constructor
  · rintro ⟨v,ok,none,_⟩
    have trial : Accepts Repair.test allLaws v := fun i m g => ok i m (lo _ g)
    obtain ⟨fu,_,⟨said,trust⟩,⟨inst,_⟩,_⟩ :=
      (Event.relevant_iff _).mp ((Event.split _).mp ((Contexts.test_iff _).mp trial)).1
    have no := inst none
    have first : ¬ p ("R06",2) := fun kept =>
      (show ¬ v 2 from ok (("R06",2),.neg (.atom 2))
        (List.mem_flatMap.mpr ⟨entries[0],List.getElem_mem _,.tail _ (.head _)⟩) kept) (fu no)
    have second : ¬ p ("R10",2) := fun kept =>
      no (trust ⟨said,ok (("R10",2),.atom 705)
        (List.mem_flatMap.mpr ⟨entries[3],List.getElem_mem _,.tail _ (.head _)⟩) kept⟩)
    funext i
    apply propext
    refine ⟨?_,lo i⟩
    intro kept k
    rcases List.mem_append.mp k with old|added
    · exact hi i kept old
    rcases List.mem_cons.mp added with rfl|last
    · exact first kept
    · rw [List.mem_singleton.mp last] at kept
      exact second kept
  · rintro rfl
    exact ⟨_,works s (all_accepted _)⟩

def Demonstrated (e : Entry) (sel : Select) (x : Meaning) :=
  Active x e ∧ Consequence e true sel

theorem valid_tests :
    tests.all (fun e => valid (assumptions e.binding.argument.premises
      e.binding.argument.goal)) = true := by decide

theorem in_main {e : Entry} (m : e ∈ tests) : Consequence e true Repair.main := by
  intro v h
  have i : e.binding ∈ census enabled := by
    rw [← Directory.aligned.1]
    exact List.mem_map.mpr ⟨e,(List.mem_filter.mp m).1,rfl⟩
  have yes := (valid_exact _).mp (List.all_eq_true.mp valid_tests e m)
  exact (assumptions_exact _ _ _).mp (yes (localMeaning e.binding v))
    ((Contexts.main_iff _).mp h e.binding i)

/-- The same pair covers every one of the 160 tests, with genuine
antecedents and universal validity in the corresponding context. -/
theorem all_live (s : Reading) :
    let x := mask affirm
    let y := revise s x
    Accepts Repair.main allLaws x ∧ Links s x ∧ Trial s y ∧ Evidence x ∧ Evidence y ∧
    ∀ e ∈ tests, Demonstrated e Repair.main x ∨ Demonstrated e Repair.test y := by
  have starts : Links s (mask affirm) := by
    have yes : mask affirm 1 := by unfold mask; decide
    exact ⟨fun _ _ => yes,fun _ _ => yes,fun _ _ => same_witnesses.2.2.1,
      fun _ _ => same_witnesses.2.2.1⟩
  have two := triggers s (all_accepted _)
  refine ⟨all_accepted _,starts,works s (all_accepted _),same_witnesses.1,
    (keep_record _ _).mpr same_witnesses.1,?_⟩
  intro e m
  by_cases bad : e ∈ Contexts.inactive affirm
  · rw [Contexts.exceptions.1] at bad
    rcases List.mem_cons.mp bad with rfl|tail
    · exact .inr ⟨two.1,Contexts.special_live.1.1⟩
    · rw [List.mem_singleton.mp tail]
      exact .inr ⟨two.2.1,Contexts.special_live.2.1⟩
  · obtain ⟨mem,cond⟩ := List.mem_filter.mp m
    exact .inl ⟨Contexts.has_trigger mem bad cond,in_main m⟩

def changed (s : Reading) : List Nat :=
  (List.range 807).filter fun i =>
    match install s i with
    | none => false
    | some b => affirm.testBit i != b

theorem changes :
    changed basic = [0,1,2,697,698,705] ∧
    changed strict = [0,1,2,697,698,699,701,705,709,710] := by decide

theorem changes_iff (s : Reading) (i : Nat) (hi : i < 807) :
    i ∈ changed s ↔ mask affirm i ≠ revise s (mask affirm) i := by
  rw [changed,List.mem_filter,List.mem_range,and_iff_right hi]
  simp only [revise,mask]
  cases h : install s i with
  | none => simp
  | some b => cases b <;> cases affirm.testBit i <;> decide

end Logos.Counterfactual
