import Arche.Identification
import Arche.Network
import Arche.Choices

/-!
A complete realization of the two-list experiment. There are three
possible bearers. Exactly two can use the service in each of the two
test slots. One stable assignment works. If the assignment is allowed
to rotate, no life after death of the named candidate is required.
-/
namespace Arche.Lists
open Choices Choices.Three Transmission History Calendar Relay Relay.Station
open Identification
abbrev Site := Station Three
abbrev Trial := System Site Nat Bool

def who : Site → Three
  | actor i => i
  | terminal i => i
  | origin => a

def eligible : Roster Three
  | a, n => n = 3
  | b, _ => True
  | c, n => 4 ≤ n

def living : Life Three := fun i n => i ≠ b ∨ n = 0 ∨ 3 ≤ n
def gone : Life Three := fun i n => i ≠ b ∨ n = 0

def time (w : Nat) := 3+w
def output : Site → Nat → Stream Bool
  | actor a, _ | actor c, _ => fun _ => none
  | _, w => pulse (time w) true

def board : Trial :=
  ⟨wire b,fun _ _ => True,output,human,publicEnd⟩

theorem overlap : ∀ p, eligible p 3 → eligible p 4 → p = b := by
  intro p; cases p <;> simp [eligible]

theorem not_single :
    (eligible a 3 ∧ eligible b 3 ∧ a ≠ b) ∧
    (eligible b 4 ∧ eligible c 4 ∧ b ≠ c) :=
  ⟨⟨rfl,trivial,by decide⟩,⟨trivial,Nat.le_refl _,by decide⟩⟩

theorem past : PastCausal board := by
  intro t x dep i j agree
  cases x with
  | origin => exact False.elim (dep (src b).1)
  | actor p =>
    cases p with
    | b => exact agree origin (show (origin : Site) = origin from rfl)
    | _ => rfl
  | terminal _ => exact agree (actor b) (show actor b = actor b from rfl)

theorem laws : Transmission.Laws board := by
  refine ⟨graph b,fun _ _ _ _ _ => trivial,fun _ => ⟨origin,trivial⟩,
    causal past,⟨terminal a,a,rfl⟩,?_,?_,?_⟩
  · intro i j same
    have eq := congrFun (same (terminal a) ⟨_,rfl⟩) (time i)
    apply Classical.byContradiction
    intro ne; simp [board,output,pulse,time,ne] at eq
  · rintro _ ⟨i,rfl⟩ f
    exact f origin (show (origin : Site) = origin from rfl)
  · intro x h
    have eq := (Ground.unique_primitive (src b) _).mp h
    subst x; exact Bottleneck.from_gate (gate b)

theorem pin {x : Site} (h : board.human x) (i n : Nat)
    (v : board.state x i n ≠ none) : x = actor b ∧ n = time i := by
  obtain ⟨p,rfl⟩ := h
  cases p with
  | b =>
    refine ⟨rfl,?_⟩
    apply Classical.byContradiction
    intro ne; exact v (by simp [board,output,pulse,ne])
  | _ => exact False.elim (v rfl)

theorem access : Restricted board who eligible := by
  intro x h n i v
  obtain ⟨rfl,rfl⟩ := pin h i n v
  exact trivial

theorem personal : InPerson board who living := by
  intro x h n i v
  obtain ⟨rfl,rfl⟩ := pin h i n v
  exact Or.inr (Or.inr (by unfold time; omega))

theorem before : Death living b 1 ∧ ¬living b 2 := by
  refine ⟨⟨⟨0,by decide,Or.inr (Or.inl rfl)⟩,?_⟩,?_⟩ <;> simp [living]

theorem repeated : Sequence.Repeated board 1 := by
  intro n hn
  refine ⟨n-2,n-1,?_,terminal c,⟨c,rfl⟩,?_⟩
  · intro x
    apply (view_iff _ _).mpr
    intro k h
    have v : k ≠ time (n-2) := by unfold time; omega
    have w : k ≠ time (n-1) := by unfold time; omega
    cases x with
    | actor i => cases i <;> simp [board,output,pulse,v,w]
    | _ => simp [board,output,pulse,v,w]
  · intro eq
    have bad := (view_iff _ _).mp eq _ (Nat.le_refl _)
    have v : 1+n = time (n-2) := by unfold time; omega
    have w : 1+n ≠ time (n-1) := by unfold time; omega
    simp only [board,output,pulse,if_pos v,if_neg w] at bad
    cases bad

theorem realized :
    Unique (fun r => Original board r ∧ Unique (fun g => Channel board r g ∧ who g = b)) ∧
    Third living b 1 ∧ Returns living b ∧ living b 4 :=
  named_date (d := 1) (k := 3) laws past access personal
    (repeated 2 (by decide)) (repeated 3 (by decide)) overlap before.1 before.2

theorem continued : Sequence.Continues living b 1 ∧ Third living b 1 ∧ Returns living b :=
  named_series laws past access personal repeated overlap before.1 before.2

/-- The same output can be produced if another person can take over
the same desk. Both substitutes are eligible and alive at their turns. -/
def rotation (x : Site) (n : Nat) : Three :=
  if x = actor b then if n = 3 then a else c else who x

theorem relay :
    Death gone b 1 ∧ ¬Returns gone b ∧
    (∀ x, board.human x → ∀ i n, board.state x i n ≠ none →
      eligible (rotation x n) n ∧ gone (rotation x n) n) ∧
    rotation (actor b) 3 ≠ rotation (actor b) 4 := by
  refine ⟨⟨⟨0,by decide,Or.inr rfl⟩,by simp [gone]⟩,?_,?_,by decide⟩
  · rintro ⟨d,_,i,h,v⟩
    simp [gone] at v; omega
  · intro x m i n v
    obtain ⟨rfl,rfl⟩ := pin m i n v
    by_cases eq : time i = 3
    · simp [rotation,eq,eligible,gone]
    · have late : 4 ≤ time i := by unfold time at *; omega
      simp [rotation,eq,eligible,gone,late]

end Arche.Lists
