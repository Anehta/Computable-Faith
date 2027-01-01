import Basis.Fifteen
import Canon.Minimum

/-!
Omission is not historical falsity. Turn every unattested feature into
a free truth value, and allow new positive information about the subject.
This is deliberately a worst-case test, not an account of historical fact.
-/
namespace Basis.Grouping
open Pair Criteria
set_option maxHeartbeats 6000000

def absent := changeP ++ [Mark.dynasty,.staff]

theorem seven : absent.Nodup ∧ absent.length = 7 ∧ ∀ i, i ∈ absent ↔ ¬later i := by
  refine ⟨by decide,rfl,?_⟩
  intro k
  cases k <;> unfold absent changeP later <;> decide

def covers (i : UnitOfReading) (p : Profile Mark) := ∀ k, scheme k = i → p k

theorem one_source (i) : covers i psalms ∨ covers i qumran := by
  cases i with
  | succession =>
    right
    intro k h
    cases k <;> first | contradiction | unfold qumran; decide
  | _ =>
    left
    intro k h
    cases k <;> first | contradiction | unfold psalms; decide

theorem full_set {p q x : Profile Mark} (a : below psalms p) (b : below qumran q) (h : ∀ i, x i) :
    Blocks.forces scheme p q x := by
  apply (Blocks.exact _ _ _ _).mpr
  intro g
  rcases one_source g with l|r
  · exact .inl (fun i m => ⟨fun _ => a i (l _ m),fun _ => h _⟩)
  · exact .inr (fun i m => ⟨fun _ => b i (r _ m),fun _ => h _⟩)

def secure (extra : List Mark) :=
  ∀ p q x, below psalms p → below qumran q → below later x →
    (∀ i ∈ extra, x i) → Blocks.forces scheme p q x

theorem unknowns (s : List Mark) : secure s ↔ absent ⊆ s := by
  constructor
  · intro u i m
    let t : Profile Mark := fun k => later k ∨ k ∈ s
    have g := u (fun _ => True) (fun _ => True) t (fun _ _ => trivial) (fun _ _ => trivial)
      (fun _ h => .inl h) (fun _ h => .inr h)
    have a : t i := Blocks.agrees _ _ _ _ ((Blocks.exact _ _ _ _).mp g) trivial trivial
    exact a.resolve_left ((seven.2.2 _).mp m)
  · intro incl p q x a b c d
    apply full_set a b
    intro k
    by_cases n : later k
    · exact c k n
    · exact d _ (incl ((seven.2.2 _).mpr n))

theorem minimum : secure absent ∧ (∀ s, secure s → 7 ≤ s.length ∧
    (s.length ≤ 7 → s.Perm absent)) := by
  refine ⟨(unknowns _).mpr (fun _ h => h),?_⟩
  intro s h
  rw [← seven.2.1]
  exact Canon.compare seven.1 ((unknowns s).mp h)

theorem no_repair_from_sources :
    ∀ (p q : Profile Mark), below psalms p → below qumran q →
    ∃ x, below later x ∧ ¬Blocks.forces scheme p q x := by
  intro p q a _
  by_cases f : Blocks.forces scheme p q later
  · have g := (Blocks.exact _ _ _ _).mp f .deeds
    have l : ¬Blocks.copy scheme .deeds later p := by
      intro c
      exact (by unfold later; decide : ¬later .divide)
        ((c .divide rfl).mpr (a _ (by unfold psalms; decide)))
    have e := g.resolve_left l
    let x : Profile Mark := fun k => later k ∨ k = .divide
    refine ⟨x,fun _ h => .inl h,?_⟩
    intro t
    rcases (Blocks.exact _ _ _ _).mp t .deeds with j|j
    · have n : x .gather := (j .gather rfl).mpr (a _ (by unfold psalms; decide))
      exact n.elim (by unfold later; decide) (by decide)
    · have m : later .divide := (e .divide rfl).mpr ((j .divide rfl).mp (.inr rfl))
      exact (by unfold later; decide : ¬later .divide) m
  · exact ⟨later,fun _ h => h,f⟩

end Basis.Grouping
