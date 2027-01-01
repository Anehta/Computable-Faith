import Logos.ArchiveProof
import Logos.Theory

/-!
The reports may have dependencies and arbitrary Boolean content. A
background can constrain both the world and which portions of a record
are in error. It must be closed on the space of binary streams. Then a
finite list of assertions, if robustly entailed, admits a single finite
support uniform over every possible state and admissible error pattern.
-/
namespace Logos.FiniteEvidence
open Compact Logic

universe u v
variable {I : Type u} {J : Type v}

def every (p : I → Stream → Prop) (x : Stream) := ∀ i, p i x
def someOf (p : I → Stream → Prop) (xs : List I) (x : Stream) := ∀ i ∈ xs, p i x

def uniform (background : Stream → Prop) (p : I → Stream → Prop) (goal : Stream → Prop) :=
  ∃ xs : List I, ∀ x, background x → someOf p xs x → goal x

theorem intersect {a b : Stream → Prop} (ha : Closed a) (hb : Closed b) :
    Closed (fun x => a x ∧ b x) := by
  intro x no
  by_cases h : a x
  · obtain ⟨n,g⟩ := hb x (fun b => no ⟨h,b⟩)
    exact ⟨n,fun y eq ok => g y eq ok.2⟩
  · obtain ⟨n,g⟩ := ha x h
    exact ⟨n,fun y eq ok => g y eq ok.1⟩

def conditions (base : Stream → Prop) (p : I → Stream → Prop) : Option I → Stream → Prop
  | none => base
  | some i => p i

theorem relative (background : Stream → Prop) (p : I → Stream → Prop)
    (g : Stream → Prop) (base : Closed background) (reports : ∀ i, Closed (p i))
    (falsity : Closed (fun x => ¬ g x)) :
    (∀ x, background x → every p x → g x) ↔ uniform background p g := by
  constructor
  · intro forces
    apply Classical.byContradiction
    intro failure
    let family := conditions (fun x => background x ∧ ¬ g x) p
    have cls : ∀ i, Closed (family i)
      | none => intersect base falsity
      | some i => reports i
    have finite : FiniteMeets family := by
      intro xs
      apply Classical.byContradiction
      intro no
      apply failure
      refine ⟨xs.filterMap id,?_⟩
      intro x b sat
      apply Classical.byContradiction
      intro missing
      apply no
      refine ⟨x,?_⟩
      rintro (_|i) mem
      · exact ⟨b,missing⟩
      · exact sat i (List.mem_filterMap.mpr ⟨_,mem,rfl⟩)
    obtain ⟨y,h⟩ := compact cls finite
    have both : background y ∧ ¬ g y := h none
    exact both.2 (forces y both.1 (fun i => h (some i)))
  · rintro ⟨_,ok⟩ x b all
    exact ok _ b (fun i _ => all i)

structure Report where
  invalidated : Expr
  content : Expr

/-- The formulas may use the same fault variable in different reports. -/
def honors (r : Report) (x : Stream) :=
  r.invalidated.holds (interpret x) ∨ r.content.holds (interpret x)

def Keeps (goals : List Expr) (x : Stream) := Satisfies (interpret x) goals

def dossier (p : I → Report) : I → Stream → Prop := fun i => honors (p i)

theorem honors_closed (r : Report) : Closed (honors r) :=
  Theory.closed_formula (.either r.invalidated r.content)

theorem joint_witness (b : Stream → Prop) (p : I → Report)
    (goals : List Expr) (cl : Closed b) :
    (∀ x, b x → every (dossier p) x → Keeps goals x) ↔
      uniform b (dossier p) (Keeps goals) := by
  constructor
  · induction goals with
    | nil => exact fun _ => ⟨[],fun _ _ _ _ mem => by cases mem⟩
    | cons g gs ih =>
      intro h
      obtain ⟨tail,tr⟩ := ih (fun x hb all i m => h x hb all i (.tail _ m))
      have h1 : ∀ x, b x → every (dossier p) x → g.holds (interpret x) :=
        fun x hb all => h x hb all g (.head _)
      have opp : Closed (fun x => ¬ g.holds (interpret x)) := Theory.closed_formula (.neg g)
      obtain ⟨head,hd⟩ := (relative _ _ _ cl (fun i => honors_closed (p i)) opp).mp h1
      refine ⟨head ++ tail,?_⟩
      intro x hb someOfBoth i m
      rcases List.mem_cons.mp m with rfl|later
      · exact hd x hb (fun j k => someOfBoth _ (List.mem_append_left _ k))
      · exact tr x hb (fun j k => someOfBoth _ (List.mem_append_right _ k)) i later
  · rintro ⟨_,all⟩ x hb everyOne
    exact all _ hb (fun i _ => everyOne i)

/-- Even if faults are described by other expressions, the finite
certificate above is a direct propositional truth table if the background
condition is also a formula. -/
def guarded (p : I → Report) (i : I) := Expr.either (p i).invalidated (p i).content

theorem checkable (base : Expr) (p : I → Report) (goals : List Expr) :
    (∀ x, base.holds (interpret x) → every (dossier p) x → Keeps goals x) ↔
    ∃ xs : List I, goals.all (fun g =>
      valid (assumptions (base :: xs.map (guarded p)) g)) = true := by
  rw [joint_witness _ _ _ (Theory.closed_formula base)]
  apply exists_congr
  intro xs
  constructor
  · intro h
    apply List.all_eq_true.mpr
    intro g hg
    apply (valid_exact _).mpr
    intro v
    obtain ⟨x,rfl⟩ := Theory.representable v
    apply (assumptions_exact _ _ _).mpr
    intro sat
    apply h x (sat _ (.head _)) _ g hg
    exact fun i hi => sat (guarded p i) (.tail _ (List.mem_map.mpr ⟨i,hi,rfl⟩))
  · intro h x rule evidence g hg
    have k := List.all_eq_true.mp h g hg
    apply (assumptions_exact _ _ _).mp ((valid_exact _).mp k (interpret x))
    intro expr mem
    rcases List.mem_cons.mp mem with rfl|later
    · exact rule
    obtain ⟨i,m,rfl⟩ := List.mem_map.mp later
    exact evidence i m

/-- One cannot drop the closed-background hypothesis. Here the
background asserts that *some* positive bit occurs. The total reports
exclude every positive index except zero, but no finite sample suffices. -/
def occurs (x : Stream) := ∃ i, x i = true
def excludes (i : Nat) (x : Stream) := x (i+1) = false
def first (x : Stream) := x 0 = true

theorem not_closed :
    (∃ x, occurs x ∧ every excludes x) ∧
    (∀ x, occurs x → every excludes x → first x) ∧
    ¬ uniform occurs excludes first := by
  refine ⟨⟨fun i => decide (i = 0),⟨0,rfl⟩,fun i => by simp [excludes]⟩,?_,?_⟩
  · rintro x ⟨(_|i),up⟩ all
    · exact up
    · exact (Bool.false_ne_true ((all i).symm.trans up)).elim
  · rintro ⟨xs,h⟩
    obtain ⟨m,top⟩ := finite_upper xs
    let x := fun i => decide (i = m+2)
    have sat : someOf excludes xs x := by
      intro i mem
      have le := top _ mem
      exact decide_eq_false (by omega : i+1 ≠ m+2)
    have bad := h x ⟨m+2,by simp [x]⟩ sat
    simp [first,x] at bad

/-- An infinite list of conclusions may require infinitely many
independent positive observations. Each finite sublist still has support. -/
theorem infinite_targets :
    let data := fun (i : Nat) (x : Stream) => x i = true
    (∀ x, every data x → ∀ i, x i = true) ∧
    ¬ uniform (fun _ => True) data (fun x => ∀ i, x i = true) := by
  refine ⟨fun _ h => h,?_⟩
  rintro ⟨xs,h⟩
  obtain ⟨m,top⟩ := finite_upper xs
  have bad := h (fun i => decide (i ≤ m)) trivial
    (fun i mem => decide_eq_true (top i mem)) (m+1)
  simp at bad
  omega

/-- A uniform *non-vacuous* audit also has to pass a consistency
test. Each finite satisfiability test below is itself a Boolean test. -/
def absurdity := Expr.both (.atom 0) (.neg (.atom 0))

def Audited (base : Expr) (p : I → Report) (goals : List Expr) :=
  (∃ x, base.holds (interpret x) ∧ every (dossier p) x) ∧
  ∀ x, base.holds (interpret x) → every (dossier p) x → Keeps goals x

def tests (base : Expr) (p : I → Report) (xs : List I) (g : Expr) :=
  valid (assumptions (base :: xs.map (guarded p)) g)

theorem audit (base : Expr) (p : I → Report) (goals : List Expr) :
    Audited base p goals ↔
    (∀ xs, tests base p xs absurdity = false) ∧
    ∃ xs, goals.all (tests base p xs) = true := by
  unfold Audited
  rw [checkable]
  refine and_congr_left (fun _ => ?_)
  have check := checkable base p [absurdity]
  simp only [List.all_cons,List.all_nil,Bool.and_true] at check
  constructor
  · rintro ⟨x,h,k⟩ xs
    cases e : tests base p xs absurdity with
    | false => rfl
    | true =>
      have fail : interpret x 0 ∧ ¬ interpret x 0 :=
        check.mpr ⟨xs,e⟩ x h k _ (.head _)
      exact (fail.2 fail.1).elim
  · intro pass
    apply Classical.byContradiction
    intro missing
    obtain ⟨xs,bad⟩ := check.mp (fun x a b => (missing ⟨x,a,b⟩).elim)
    exact Bool.false_ne_true ((pass xs).symm.trans bad)

end Logos.FiniteEvidence
