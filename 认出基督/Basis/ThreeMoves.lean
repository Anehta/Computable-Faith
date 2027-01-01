import Std
/-! Six royal questions. Every edge lies on a minimal sufficient
chain. Do not quietly charge a column of arrows as a single fact. -/
namespace Basis.SixCases
set_option maxHeartbeats 4500000
set_option maxRecDepth 5000

inductive Case where
  | first | aided | chair | both | finalOnly | finalBoth
  deriving DecidableEq, Repr
inductive Move where
  | throne | spirit | final
  deriving DecidableEq, Repr
inductive Edge where
  | d0 | d1 | s0 | s1 | s2 | f0 | f1
  deriving DecidableEq, Repr

def edges := [Edge.d0,.d1,.s0,.s1,.s2,.f0,.f1]
def moves := [Move.throne,.spirit,.final]
def line : Edge → Move
  | .d0 | .d1 => .throne
  | .s0 | .s1 | .s2 => .spirit
  | .f0 | .f1 => .final
def tail : Edge → Case
  | .d0 | .s0 => .first
  | .d1 => .aided
  | .s1 | .f0 => .chair
  | .s2 => .finalOnly
  | .f1 => .both
def head : Edge → Case
  | .d0 => .chair
  | .s0 => .aided
  | .d1 | .s1 => .both
  | .f0 => .finalOnly
  | .s2 | .f1 => .finalBoth

abbrev Answer := Case → Prop
def arrow (v : Answer) (i) := v (tail i) → v (head i)
def principle (v : Answer) (k) := ∀ i, line i = k → arrow v i
def accepts (v : Answer) (s : List Edge) := ∀ i ∈ s, arrow v i
def forces (s : List Edge) := ∀ v : Answer, v .first → accepts v s → v .finalBoth

theorem entries : edges.Nodup ∧ edges.length = 7 ∧ (∀ i, i ∈ edges) ∧
    moves.Nodup ∧ moves.length = 3 ∧ ∀ i, i ∈ moves :=
  ⟨by decide,rfl,by intro i;cases i <;> decide,by decide,rfl,by intro i; cases i <;> decide⟩

def earlier := [Edge.s0,.d1,.f1]
def middle := [Edge.d0,.s1,.f1]
def later := [Edge.d0,.f0,.s2]
def solution (s : List Edge) : Answer
  | .first => True
  | .aided => .s0 ∈ s
  | .chair => .d0 ∈ s
  | .both => (.s0 ∈ s ∧ .d1 ∈ s) ∨ (.d0 ∈ s ∧ .s1 ∈ s)
  | .finalOnly => .d0 ∈ s ∧ .f0 ∈ s
  | .finalBoth => ((.s0 ∈ s ∧ .d1 ∈ s) ∨ (.d0 ∈ s ∧ .s1 ∈ s)) ∧ .f1 ∈ s ∨
      (.d0 ∈ s ∧ .f0 ∈ s) ∧ .s2 ∈ s

theorem permits (s) : accepts (solution s) s := by
  intro i m n
  cases i with
  | s0 => exact m
  | s1 => exact .inr ⟨n,m⟩
  | s2 => exact .inr ⟨n,m⟩
  | d0 => exact m
  | d1 => exact .inl ⟨n,m⟩
  | f0 => exact ⟨n,m⟩
  | f1 => exact .inl ⟨n,m⟩

theorem allCases (s) (v) (h : v Case.first) (a : accepts v s) (i) :
    solution s i → v i := by
  intro p
  have x (m : Edge.s0 ∈ s) := a .s0 m h
  have d (m : Edge.d0 ∈ s) := a .d0 m h
  have y (g : solution s .both) : v .both := by
    rcases g with ⟨r,t⟩|⟨r,t⟩
    · exact a .d1 t (x r)
    · exact a .s1 t (d r)
  have z (g : solution s .finalOnly) : v .finalOnly := a .f0 g.2 (d g.1)
  cases i with
  | first => exact h
  | aided => exact x p
  | chair => exact d p
  | both => exact y p
  | finalOnly => exact z p
  | finalBoth =>
    rcases p with ⟨r,t⟩|⟨r,t⟩
    · exact a .f1 t (y r)
    · exact a .s2 t (z r)

theorem criterion (s) : forces s ↔ earlier ⊆ s ∨ middle ⊆ s ∨ later ⊆ s := by
  have g : forces s ↔ solution s .finalBoth :=
    ⟨fun h => h _ trivial (permits s),fun r v h a => allCases _ _ h a _ r⟩
  rw [g]
  simp [solution,earlier,middle,later,List.cons_subset,or_and_right,and_assoc,or_assoc]

theorem due (s) (c : s = earlier ∨ s = middle ∨ s = later) :
    forces s ∧ s.Nodup ∧ s.length = 3 ∧ ∀ i ∈ s, ¬forces (s.erase i) := by
  rcases c with rfl|rfl|rfl <;>
    refine ⟨(criterion _).mpr ?_,by decide,rfl,?_⟩
  all_goals simp [earlier,middle,later,List.cons_subset,criterion]

theorem used (i : Edge) :
    ∃ s : List Edge, i ∈ s ∧ s.length = 3 ∧ forces s ∧ ¬forces (s.erase i) := by
  have p : i ∈ earlier ∨ i ∈ middle ∨ i ∈ later := by cases i <;> decide
  obtain ⟨s,m,g⟩ : ∃ s, i ∈ s ∧ (s = earlier ∨ s = middle ∨ s = later) := by
    rcases p with t|t|t
    · exact ⟨_,t,.inl rfl⟩
    · exact ⟨_,t,.inr (.inl rfl)⟩
    · exact ⟨_,t,.inr (.inr rfl)⟩
  have h := due _ g
  exact ⟨s,m,h.2.2.1,h.1,h.2.2.2 _ m⟩

end Basis.SixCases
