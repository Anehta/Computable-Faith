import Logos.Adaptation
import Logos.Bits

/-!
Every pattern in this chapter is a pattern of NINE TESTS of a specified
formal interpretation, not a count of possible church traditions. We
include failed tests. Conflicting reports without an admissible valuation
are counted as a failure of Observed, never as positive evidence.
-/
namespace Logos.Combinations
open Articles Adaptation Requirements Creed Joint Bits

noncomputable def bit (p : Prop) : Bool := @decide p (Classical.propDecidable p)

theorem read_bit {p : Prop} {b : Bool} : bit p = b ↔ (p ↔ b = true) := by
  classical
  cases b <;> simp [bit]

theorem yes {p : Prop} : bit p = true ↔ p := by simp [read_bit]

noncomputable def answers (m : Interpretation) : Word :=
  [bit m.q.Observed,bit m.q.Credible,bit (Comparison m.ability),bit (FaithfulImage m.ability),
   bit (Tenure m.crown),bit (SharedTitle m),bit (ByEssence m.q m.honor.worship),
   bit (AtRest m.days),bit (ByVisit m.days)]

def ends : List Word := [[false,true],[true,true],[true,false]]
def patterns := fill ends 7

theorem timing (m : Interpretation) : AtRest m.days ∨ ByVisit m.days := by
  by_cases alive : m.q.lives m.q.jesus m.days.sabbath
  · right
    intro _
    exact ⟨m.days.sabbath,by rw [m.days.afterPreparation]; omega,
      by rw [m.days.firstDay]; omega,alive⟩
  · exact Or.inl alive

theorem ending (m : Interpretation) :
    [bit (AtRest m.days),bit (ByVisit m.days)] ∈ ends := by
  rcases timing m with rest|bound
  · rw [yes.mpr rest]
    cases bit (ByVisit m.days) <;> decide
  · rw [yes.mpr bound]
    cases bit (AtRest m.days) <;> decide

theorem classified (m : Interpretation) : answers m ∈ patterns := by
  apply (cut _ _ _).mpr
  exact ⟨Nat.le_add_right 7 2,ending m⟩

/-- Two conflicting reports. Each permitted explanation can invalidate
at most one. The two flags govern which error positions are allowed. -/
def network (fits blocks : Bool) : Witness.Record Bool Bool where
  path := Eq
  says b := b = true
  allowed bad := (bad false → fits = true) ∧ (bad true → blocks ≠ true) ∧
                   ¬ (bad false ∧ bad true)

theorem record_ok (fits blocks : Bool) :
    Witness.Fits (network fits blocks) True ↔ fits = true := by
  constructor
  · rintro ⟨bad,ok,hit⟩
    obtain ⟨s,eq,a⟩ := hit false (fun h => Bool.false_ne_true (h.mpr trivial))
    exact ok.1 ((show false = s from eq).symm ▸ a)
  · intro yes
    refine ⟨(· = false),⟨fun _ => yes,fun e => False.elim (Ne.symm Bool.false_ne_true e),
      fun p => Ne.symm Bool.false_ne_true p.2⟩,?_⟩
    intro i wrong
    cases i
    · exact ⟨false,rfl,rfl⟩
    · exact False.elim (wrong ⟨fun _ => trivial,fun _ => rfl⟩)

theorem protected_report (fits blocks : Bool) :
    (¬ Witness.Explains (network fits blocks) (network fits blocks).says) ↔ blocks = true := by
  constructor
  · intro no
    apply Classical.byContradiction
    intro notTrue
    apply no
    refine ⟨(· = true),⟨fun e => False.elim (Bool.false_ne_true e),fun _ => notTrue,
      fun p => Bool.false_ne_true p.1⟩,fun i yes => ⟨i,rfl,yes⟩⟩
  · rintro blocked ⟨bad,h,all⟩
    obtain ⟨s,e,a⟩ := all true rfl
    exact h.2.1 ((show true = s from e).symm ▸ a) blocked

noncomputable def scene (fits blocks : Bool) (n : Nat) : World :=
  {onDay n with reports := network fits blocks}

theorem observation (f b : Bool) (n : Nat) :
    (scene f b n).Observed ↔ f = true := by
  change (Support.Accepts Repair.test Support.allLaws (mask affirm) ∧
    Witness.Fits (network f b) (Risen (mask affirm))) ↔ f = true
  rw [propext (iff_true_intro same_witnesses.2.2.1),record_ok]
  exact ⟨And.right,fun yes => ⟨Support.all_accepted _,yes⟩⟩

noncomputable def room (f b : Bool) (n : Nat) : Room (scene f b n) where
  i := false
  j := true
  pair := Bool.false_ne_true
  w := false
  z := true
  distinguish := Bool.false_ne_true
  x := (1 : Nat)
  y := (2 : Nat)
  first := by change (1 : Nat) ≠ 0; decide
  second := by change (2 : Nat) ≠ 0; decide
  differ := by change (1 : Nat) ≠ 2; decide
  date := 5+n
  late := by change 4 ≤ 5+n; omega
  ongoing t h := Or.inr ⟨rfl,by omega,Or.inr (by omega)⟩

theorem rest_in (f b : Bool) (n : Nat) :
    AtRest (dayBook (scene f b n)) ↔ 0 < n := by
  change (¬ (Model.Nature.humanity = Model.Nature.deity ∨
    (Communion.Profile.begotten = Communion.Profile.begotten ∧ 1 ≤ 3 ∧ (3 < 2 ∨ 3+n ≤ 3)))) ↔ 0 < n
  simp

theorem visit_in (f b : Bool) (n : Nat) :
    ByVisit (dayBook (scene f b n)) ↔ n ≤ 1 := by
  constructor
  · intro bound
    have first := (open_first n).2.2
    change Earliest (onDay n) (3+n) at first
    obtain ⟨t,late,le,a⟩ := bound same_witnesses.2.2.1
    have lt := first.2.2 t late a
    change t ≤ 4 at le
    omega
  · intro small _
    exact ⟨3+n,by change 2 < 3+n; omega,by change 3+n ≤ 4; omega,(open_first n).2.2.2.1⟩

theorem realize (f b a c t l h : Bool) (n : Nat) :
    let m := attach (room f b n) a c t l h
    answers m = [f,b,a,c,t,l,h,decide (0 < n),decide (n ≤ 1)] := by
  let r := room f b n
  have first : bit (scene f b n).Observed = f := read_bit.mpr (observation f b n)
  have second : bit (scene f b n).Credible = b := read_bit.mpr (protected_report f b)
  have third := read_bit.mpr (ability r a c)
  have fourth := read_bit.mpr (image r a c)
  have fifth := read_bit.mpr (throne r t)
  have sixth := read_bit.mpr (name_iff r a c t l h)
  have seventh := read_bit.mpr (honour (scene f b n) h)
  have lo : bit (AtRest (dayBook (scene f b n))) = decide (0 < n) := by
    rw [read_bit,rest_in]; simp
  have hi : bit (ByVisit (dayBook (scene f b n))) = decide (n ≤ 1) := by
    rw [read_bit,visit_in]; simp
  exact congrArg (fun w => w) (by
    change [bit (scene f b n).Observed,bit (scene f b n).Credible,
      bit (Comparison (faculties r a c)),bit (FaithfulImage (faculties r a c)),
      bit (Tenure (reign r t)),bit (SharedTitle (attach r a c t l h)),
      bit (ByEssence (scene f b n) (honoring (scene f b n) h).worship),
      bit (AtRest (dayBook (scene f b n))),bit (ByVisit (dayBook (scene f b n)))] = _
    rw [first,second,third,fourth,fifth,sixth,seventh,lo,hi])

theorem arbitrary_end (f b a c t l h : Bool) (s : Word) (good : s ∈ ends) :
    ∃ m, answers m = f::b::a::c::t::l::h::s := by
  simp [ends] at good
  rcases good with rfl | rfl | rfl
  · exact ⟨_,realize f b a c t l h 0⟩
  · exact ⟨_,realize f b a c t l h 1⟩
  · exact ⟨_,realize f b a c t l h 2⟩

theorem complete (w : Word) : w ∈ patterns ↔ ∃ m, answers m = w := by
  constructor
  · intro h
    obtain ⟨length,last⟩ := (cut w 7 ends).mp h
    cases w with
    | nil => contradiction
    | cons f w =>
      cases w with
      | nil => contradiction
      | cons b w =>
        cases w with
        | nil => contradiction
        | cons a w =>
          cases w with
          | nil => contradiction
          | cons c w =>
            cases w with
            | nil => contradiction
            | cons t w =>
              cases w with
              | nil => contradiction
              | cons l w =>
                cases w with
                | nil => contradiction
                | cons p w => exact arbitrary_end f b a c t l p w last
  · rintro ⟨m,rfl⟩
    exact classified m

theorem count :
    patterns.Nodup ∧ patterns.length = 384 ∧
    ∀ w, w ∈ patterns ↔ ∃ m, answers m = w := by
  refine ⟨no_repeat (by decide) _,?_,complete⟩
  rw [patterns,size]
  rfl

def passed : Word := [true,true,true,true,true,true,true,true,true]

theorem all_pass (m : Interpretation) :
    answers m = passed ↔ Target m := by
  simp only [answers,passed,List.cons.injEq,yes,true_iff, and_true]
  rw [criterion]
  constructor
  · rintro ⟨o,c,a,f,t,s,h,r,b⟩
    exact ⟨o,c,a,f,r,b,t,s,h⟩
  · intro h
    exact ⟨h.observed,h.credible,h.comp,h.image,h.tenure,h.title,h.honor,h.rest,h.deadline⟩

def missing (i : Nat) := passed.set i false

/-- A direct counterexample to dropping each check separately. This is
irredundancy of the fixed nine tests, not minimality over all languages. -/
theorem cannot_drop (i : Nat) (lt : i < 9) :
    ∃ m, answers m = missing i ∧ ¬ Target m := by
  have test : (List.range 9).all (fun j =>
      decide (7 ≤ (missing j).length ∧ (missing j).drop 7 ∈ ends ∧ missing j ≠ passed)) = true :=
    by decide
  have h := of_decide_eq_true (List.all_eq_true.mp test i (List.mem_range.mpr lt))
  obtain ⟨m,hits⟩ := (complete (missing i)).mp ((cut _ _ _).mpr ⟨h.1,h.2.1⟩)
  exact ⟨m,hits,fun ok => h.2.2 (hits.symm.trans ((all_pass m).mpr ok))⟩

end Logos.Combinations
