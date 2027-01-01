import Arche.Selection

/-!
Three small counterexamples, and a distinction between a common result
and each recipient's result. An active channel may be an agent or a
component, never a theological title by definition.
-/
namespace Arche.Choices
open Chain Selection
universe u v

inductive Three where
  | a | b | c
  deriving DecidableEq, Repr
open Three

def More (p : Group Three) := (p a ∧ p b) ∨ (p b ∧ p c) ∨ (p a ∧ p c)

theorem more_mono : Mono More := by
  rintro p q s (⟨i,j⟩|⟨i,j⟩|⟨i,j⟩)
  · exact Or.inl ⟨s _ i,s _ j⟩
  · exact Or.inr (Or.inl ⟨s _ i,s _ j⟩)
  · exact Or.inr (Or.inr ⟨s _ i,s _ j⟩)

theorem more_dual : Dual More := by
  intro p
  by_cases i : p a <;> by_cases j : p b <;> by_cases k : p c <;> simp [More,i,j,k]

def table : Three → Three → Prop
  | a,a | a,b | b,a | b,c => True
  | _,_ => False

theorem table_result : More (fun i => More (table i)) ∧
    ¬ More (fun j => More (fun i => table i j)) := by simp [More,table]

theorem without_exchange :
    Mono More ∧ Dual More ∧ ¬ Interchange More ∧ ¬ ∃ i, Carries More i := by
  have no : ¬ Interchange More := fun e => table_result.2 ((e table).mp table_result.1)
  refine ⟨more_mono,more_dual,no,?_⟩
  rintro ⟨i,h⟩
  have yes := (h (Only i)).mpr (show Only i i from rfl)
  cases i <;> simp [More,Only] at yes

def either (p : Group Bool) := ∃ i, p i

theorem without_dual :
    Mono either ∧ Interchange either ∧ ¬ Dual either ∧ ¬∃ i, Carries either i := by
  have no : ¬ Dual either := by
    intro h
    have n := (h (Only true)).mp ⟨false,Bool.false_ne_true⟩
    exact n ⟨true,rfl⟩
  refine ⟨?_,?_,no,?_⟩
  · rintro _ _ le ⟨i,h⟩
    exact ⟨i,le i h⟩
  · intro M
    constructor <;> rintro ⟨x,y,h⟩ <;> exact ⟨y,x,h⟩
  · rintro ⟨i,h⟩
    exact no ((as_point h).symm ▸ (point_laws i).dual)

def contrary (p : Group Bool) := ¬p true

theorem without_mono :
    Dual contrary ∧ Interchange contrary ∧ ¬ Mono contrary ∧ ¬∃ i, Carries contrary i := by
  have no : ¬Mono contrary :=
    fun h => h EmptyG FullG (fun _ _ => trivial) (fun n => n) trivial
  refine ⟨fun _ => Iff.rfl,fun _ => Iff.rfl,no,?_⟩
  rintro ⟨i,h⟩
  exact no ((as_point h).symm ▸ (point_laws i).mono)

variable {I : Type u} {B : Type v}

def Joint (restore : B → Rule I) : Rule I :=
  fun active => ∀ y, restore y active

/-- No one recipient is restored by two wholly disjoint teams. This is
a substantive causal hypothesis. It is not a benefit of monotonicity. -/
def NoBackup (restore : B → Rule I) :=
  ∀ y A C, restore y A → restore y C → ∃ i, A i ∧ C i

def Personal (restore : B → Rule I) (i : I) := ∀ y, Carries (restore y) i

theorem common {R : B → Rule I} (h : Laws (Joint R)) (needed : NoBackup R) :
    Unique (Personal R) := by
  obtain ⟨i,p,only⟩ := exactly_one h
  refine ⟨i,?_,?_⟩
  · intro y s
    constructor
    · intro yes
      have solo : R y (Only i) := (p (Only i)).mpr rfl y
      obtain ⟨j,js,(eq : j = i)⟩ := needed y s (Only i) yes solo
      exact eq ▸ js
    · exact fun hit => (p s).mpr hit y
  · intro j pass
    exact (p (Only j)).mp (fun y => (pass y _).mpr rfl) |>.symm

def mixed (y : Bool) : Rule Bool :=
  if y then either else Point false

theorem joint_can_hide_backups :
    Laws (Joint mixed) ∧ ¬ NoBackup mixed ∧ ¬∃ i, Personal mixed i := by
  have e : Joint mixed = Point false := by
    apply funext
    intro s
    apply propext
    refine ⟨fun all => all false,?_⟩
    intro yes y
    cases y
    · exact yes
    · exact ⟨false,yes⟩
  refine ⟨e.symm ▸ point_laws false,?_,?_⟩
  · intro h
    obtain ⟨i,h1,h2⟩ := h true (Only false) (Only true) ⟨false,rfl⟩ ⟨true,rfl⟩
    exact Bool.noConfusion ((show i = false from h1).symm.trans h2)
  · rintro ⟨i,h⟩
    exact without_dual.2.2.2 ⟨i,h true⟩

end Arche.Choices
