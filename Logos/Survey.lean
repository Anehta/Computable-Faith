import Logos.Directory

/-!
All joint truth profiles of the 265 labelled goals. The switches remove
premises, never goals. An answer map may be defined arbitrarily on names
outside Directory.entries. The proof does not enumerate 2^807 valuations.
-/
namespace Logos.Survey
open Logic Joint Directory

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 1024

abbrev Answers := String → Prop

def conclusion (b : Binding) (v : Meaning) :=
  b.argument.goal.holds (localMeaning b v)

def Named (w : Answers) (v : Meaning) :=
  ∀ e ∈ entries, conclusion e.binding v ↔ w e.code

def Safe (e : Entry) : Bool :=
  match e.slot with
  | none => valid (assumptions e.binding.argument.premises e.binding.argument.goal)
  | some k => asks e.binding k && (Directory.code k == e.code) && decide (k ∈ targets)

theorem verified_tail : Directory.tail.all Safe = true := by decide

def fixed := (Directory.tail.filter (fun e => e.slot.isNone)).map Entry.code
def inFixed (e : Entry) :=
  e.slot.isNone && !(e.code == "R06" || e.code == "R08" || e.code == "R10")
def flexible := entries.filter (fun e => !inFixed e)
def inFree (e : Entry) :=
  e.slot.isSome && (e.slot != some 0 && e.slot != some 3)
def free := (flexible.filter inFree).map Entry.code
def assigned := ["R06","R08","R10","T05","R09"]
def names := entries.map Entry.code

/-- Alternative to a quadratic string comparison inside the kernel.
The index need not be globally injective. A collision makes the test fail. -/
def mark (s : String) :=
  ((s.get ⟨0⟩).toNat - 65) * 32 +
  ((s.get ⟨1⟩).toNat - 48) * 10 + ((s.get ⟨2⟩).toNat - 48)

def unique : List String → Nat → Bool
  | [], _ => true
  | x :: xs, n => !n.testBit (mark x) && unique xs (n ||| 2 ^ mark x)

theorem unique_sound (xs : List String) (n : Nat) (ok : unique xs n = true) :
    xs.Nodup ∧ ∀ x ∈ xs, n.testBit (mark x) = false := by
  induction xs generalizing n with
  | nil => simp
  | cons x xs ih =>
    simp only [unique,Bool.and_eq_true,Bool.not_eq_true'] at ok
    have h := ih _ ok.2
    constructor
    · refine List.nodup_cons.mpr ⟨fun mem => ?_,h.1⟩
      have clash := h.2 _ mem
      simp [Nat.testBit_or,Nat.testBit_two_pow] at clash
    · intro y mem
      rcases List.mem_cons.mp mem with rfl|m
      · exact ok.1
      · have hh := h.2 _ m
        simp only [Nat.testBit_or,Bool.or_eq_false_iff] at hh
        exact hh.1

theorem permutation : (fixed ++ free ++ assigned).Perm names := by
  have rest := List.filter_append_perm inFree flexible
  have all := (List.Perm.append_left (entries.filter inFixed) rest).trans
    (List.filter_append_perm inFixed entries)
  have m := all.map Entry.code
  rw [List.map_append,List.map_append,← List.append_assoc] at m
  exact m

theorem inventory :
    names.length = 265 ∧ fixed.length = 228 ∧ free.length = 32 ∧
    names.Nodup ∧ (fixed ++ free ++ assigned).Nodup := by
  have nd := (unique_sound names 0 (by decide)).1
  exact ⟨rfl,rfl,rfl,nd,permutation.nodup_iff.mpr nd⟩

def Constraints (s : Switches) (w : Answers) :=
  (∀ k ∈ fixed, w k) ∧ ¬ w "T05" ∧
  (enabledSome s → w "R09") ∧ (w "R06" ↔ w "R09") ∧
  (w "R10" ↔ w "R09") ∧ (w "R09" → w "R08")

theorem in_regular {e : Entry} (mem : e ∈ Directory.tail) : e.binding ∈ regular := by
  rw [← aligned.2.1]
  exact List.mem_map.mpr ⟨e,mem,rfl⟩

theorem fixed_goal {s : Switches} {v : Meaning} (ok : Compatible s v)
    {e : Entry} (mem : e ∈ Directory.tail) (closed : e.slot = none) :
    conclusion e.binding v := by
  have check := List.all_eq_true.mp verified_tail e mem
  simp only [Safe,closed] at check
  have ent := (assumptions_exact _ _ _).mp ((valid_exact _).mp check (localMeaning e.binding v))
  exact ent (ok _ (List.mem_append_right _ (in_regular mem)))

def requested (w : Answers) (i : Nat) := w (Directory.code i)

theorem ordinary_answers {s : Switches} {v : Meaning} {w : Answers}
    (ok : Compatible s v) (yes : ∀ k ∈ fixed, w k) (ag : Agrees v (requested w)) :
    ∀ e ∈ Directory.tail, conclusion e.binding v ↔ w e.code := by
  intro e mem
  cases hx : e.slot with
  | none =>
    have h : e.code ∈ fixed :=
      List.mem_map.mpr ⟨e, List.mem_filter.mpr ⟨mem,by simp [hx]⟩,rfl⟩
    exact iff_of_true (fixed_goal ok mem hx) (yes _ h)
  | some k =>
    have check := List.all_eq_true.mp verified_tail e mem
    simp only [Safe,hx,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at check
    have a := (agrees_iff _ _).mp ag k check.2
    unfold requested at a
    rw [check.1.2] at a
    exact (asks_sound v check.1.1).trans a

theorem fruit {s : Switches} {v : Meaning} (ok : Compatible s v) :
    Risen v → conclusion bR08 v := by
  have sat := ok (useAt bR08 0 s.firstfruits)
    (List.mem_append_left _ (.tail _ (.tail _ (.head _))))
  have bridge : v 700 ∧ v 0 → v 701 := by
    cases h : s.firstfruits <;> rw [h] at sat
    · exact sat (.arrow (.both (.atom 0) (.atom 1)) (.atom 2)) (.head _)
    · exact sat (.arrow (.both (.atom 0) (.atom 1)) (.atom 2)) (.tail _ (.head _))
  exact fun risen mine => bridge ⟨mine,risen⟩

theorem necessary {s : Switches} {v : Meaning} {w : Answers}
    (ok : Compatible s v) (nm : Named w v) : Constraints s w := by
  have t : v 3 ↔ w "T05" := nm entries[57] (List.getElem_mem _)
  have r : Risen v ↔ w "R09" := nm entries[96] (List.getElem_mem _)
  have a : Risen v ↔ w "R06" := nm entries[0] (List.getElem_mem _)
  have b : Risen v ↔ w "R10" := nm entries[3] (List.getElem_mem _)
  have c : conclusion bR08 v ↔ w "R08" := nm entries[2] (List.getElem_mem _)
  refine ⟨?_,fun h => word_not_created ok (t.mpr h),fun g => r.mp (four_routes ok g),
    a.symm.trans r,b.symm.trans r,fun h => c.mp (fruit ok (r.mpr h))⟩
  intro k mem
  obtain ⟨e,em,rfl⟩ := List.mem_map.mp mem
  obtain ⟨me,sl⟩ := List.mem_filter.mp em
  exact (nm e (List.mem_append_right _ me)).mp
    (fixed_goal ok me (Option.isNone_iff_eq_none.mp sl))

/-- A third base model. Christ's resurrection is false in this assignment,
yet the selected conditional R08 is true. These are logical valuations. -/
def extra (i : Nat) := if i = 701 then true else alternate.testBit i

theorem extra_ok : Compatible withheld (interpret extra) :=
  Event.verified (bs := census withheld) (a := extra) (by decide)

def Base (v : Meaning) :=
  v = mask affirm ∨ v = mask alternate ∨ v = interpret extra

theorem choice_of_base {s : Switches} {w : Answers} (h : Constraints s w) :
    ∃ v, Base v ∧ Compatible s v ∧ (v 0 ↔ w "R09") ∧ (conclusion bR08 v ↔ w "R08") := by
  obtain ⟨_,_,on,_,_,rel⟩ := h
  by_cases risen : w "R09"
  · exact ⟨mask affirm, Or.inl rfl, all_switches_satisfiable s,
      iff_of_true same_witnesses.2.2.1 risen,
      iff_of_true (fruit (all_switches_satisfiable s) same_witnesses.2.2.1) (rel risen)⟩
  rw [silent_eq (s := s) (fun g => risen (on g))]
  by_cases f : w "R08"
  · have no : ¬ interpret extra 0 := by unfold interpret extra; decide
    have yes : interpret extra 700 → interpret extra 701 := by unfold interpret extra; decide
    exact ⟨_,Or.inr (Or.inr rfl),extra_ok,iff_of_false no risen,iff_of_true yes f⟩
  · have no : ¬ (mask alternate 700 → mask alternate 701) := by unfold mask; decide
    exact ⟨_,Or.inr (Or.inl rfl),alternate_model,iff_of_false same_witnesses.2.2.2 risen,iff_of_false no f⟩

theorem construct {s : Switches} {w : Answers} (h : Constraints s w) :
    ∃ v, Compatible s v ∧ Named w v ∧ ∃ m, Base m ∧ v = adjust m (requested w) := by
  obtain ⟨v,base,ok,r,f⟩ := choice_of_base h
  obtain ⟨yes,no,_,a,b,_⟩ := h
  let u := adjust v (requested w)
  have good : Compatible s u := still_compatible ok _
  have ag : Agrees u (requested w) :=
    realizes_answers (v := v) (wish := requested w) r (iff_of_false (word_not_created ok) no)
  have event : u 0 ↔ w "R09" := (agrees_iff _ _).mp ag 0 question_addresses.2.2.1
  refine ⟨u,good,?_,v,base,rfl⟩
  intro e mem
  rcases List.mem_append.mp mem with head|rest
  · simp only [front,List.mem_cons,List.not_mem_nil,or_false] at head
    rcases head with rfl|rfl|rfl|rfl
    · exact event.trans a.symm
    · exact (agrees_iff _ _).mp ag 699 (by decide)
    · have p : u 700 = v 700 := if_neg (by decide)
      have q : u 701 = v 701 := if_neg (by decide)
      change (u 700 → u 701) ↔ w "R08"
      rw [p,q]
      exact f
    · exact event.trans b.symm
  · exact ordinary_answers good yes ag _ rest

/-- No other dependencies among the answers are imposed by this joint
interpretation. R06 and R10 follow R09. R09 forces R08. A live route
forces R09. T05 is always false. The 228 fixed answers are true. -/
theorem all_265 (s : Switches) (w : Answers) :
    (∃ v, Compatible s v ∧ Named w v) ↔ Constraints s w :=
  ⟨fun ⟨_,ok,nm⟩ => necessary ok nm,fun h => by
    obtain ⟨v,ok,nm,_⟩ := construct h
    exact ⟨v,ok,nm⟩⟩

end Logos.Survey
