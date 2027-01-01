import Basis.Minimum15
import Basis.BreakLoop

/-!
Run with just the 15 essential rules. The ring test removes direct
declarations of the answer too. The separate 'swap' test detects when
another statement is equivalent to a target after fixing a background.
-/
namespace Basis.Evidence.Min
open Run
set_option maxHeartbeats 5500000

def close (xs : Table) := run xs xs.length []
theorem contains (xs) : saturated xs (close xs) := stops _ _ _ (bounded _ _)

def valid (xs : Table) (r : Row) := ∀ c ∈ xs, respects r c
theorem least (xs) (r) (h : valid xs r) (f) (m : f ∈ close xs) : r f := by
  have ok (n : Nat) (s : ListOf) (p : ∀ i ∈ s, r i) : ∀ i ∈ run xs n s, r i := by
    induction n generalizing s with
    | zero => exact p
    | succ n ih =>
      apply ih
      intro i e
      rcases (Run.mem _ _ _).mp e with a|⟨c,k,b,rfl⟩
      · exact p _ a
      · exact h c k (fun _ u => p _ (b u))
  exact ok _ [] (by simp) f m

def result (xs : Table) := close (core ++ xs)
theorem model (xs) :
    ∃ t, admits (rulesOf xs) t ∧ ∀ f, meaning t f ↔ f ∈ result xs := by
  have a : possible (holds (result xs)) :=
    (equivalent _).mpr (fun c m => contains _ c (List.mem_append.mpr (.inl m)))
  obtain ⟨t,e⟩ := a
  refine ⟨t,?_,e⟩
  intro c h g
  exact (e _).mpr (contains _ c (List.mem_append.mpr (.inr h))
    (fun i u => (e _).mp (g i u)))

theorem accurate (xs) (f) :
    (∀ t, admits (rulesOf xs) t → meaning t f) ↔ f ∈ result xs := by
  obtain ⟨t,a,e⟩ := model xs
  refine ⟨fun h => (e f).mp (h t a),fun q w b => least _ _ ?_ _ q⟩
  have g : fits (meaning w) := (equivalent _).mp ⟨w,fun _ => Iff.rfl⟩
  exact fun c m => (List.mem_append.mp m).elim (g c) (b c)

theorem unchanged (xs) (f) : f ∈ result xs ↔ f ∈ output xs :=
  (accurate _ _).symm.trans (Run.exact _ _)

def clean (xs : Table) (f : Fact) := xs.filter (fun c => decide (c ≠ ([],f)))
def avoid (xs : Table) (f : Fact) :=
  xs.filter (fun c => decide (c.2 ≠ f ∧ f ∉ c.1))

theorem outside (xs f) : f ∉ close (avoid xs f) := by
  intro u
  have p : valid (avoid xs f) (fun i => i ≠ f) :=
    fun c m _ => (of_decide_eq_true (List.mem_filter.mp m).2).1
  exact least _ _ p _ u rfl

/-- The first time the result is reached, all reasons precede it. -/
theorem gate (xs f) :
    f ∈ close xs ↔ ∃ c ∈ xs, c.2 = f ∧ c.1 ⊆ close (avoid xs f) := by
  constructor
  · intro m
    apply Classical.byContradiction
    intro no
    have v : valid xs (holds (close (avoid xs f))) := by
      intro c k g
      have h : c.2 ≠ f := fun eq => no ⟨c,k,eq,g⟩
      have b : f ∉ c.1 := fun a => outside _ _ (g _ a)
      exact contains _ c (List.mem_filter.mpr ⟨k,decide_eq_true ⟨h,b⟩⟩) g
    exact outside xs f (least _ _ v _ m)
  · rintro ⟨c,k,rfl,p⟩
    have h : valid (avoid xs c.2) (holds (close xs)) :=
      fun j q => contains _ _ (List.mem_filter.mp q).1
    exact contains _ _ k (fun _ m => least _ _ h _ (p m))

theorem tested (xs f) :
    (∀ t, admits (rulesOf (clean xs f)) t → meaning t f) ↔
    ∃ c ∈ core ++ clean xs f, c.2 = f ∧ c.1 ≠ [] ∧
      c.1 ⊆ close (avoid (core ++ clean xs f) f) := by
  rw [accurate,result,gate]
  constructor
  · rintro ⟨⟨a,head⟩,h,rfl,g⟩
    refine ⟨_,h,rfl,?_,g⟩
    intro empty
    change a = [] at empty
    subst a
    rcases List.mem_append.mp h with m|m
    · have nonempty : ∀ c ∈ core, c.1 ≠ [] := by decide
      exact nonempty _ m rfl
    · exact (of_decide_eq_true (List.mem_filter.mp m).2) rfl
  · rintro ⟨c,h,e,_,g⟩
    exact ⟨c,h,e,g⟩

def assumeOne (xs : Table) (f : Fact) := ([],f) :: xs
theorem add (xs f t) :
    admits (rulesOf (assumeOne xs f)) t ↔ meaning t f ∧ admits (rulesOf xs) t := by
  constructor
  · intro h
    exact ⟨h ([],f) (List.mem_cons_self _ _) (by simp),
      fun _ u => h _ (List.mem_cons_of_mem _ u)⟩
  · rintro ⟨u,p⟩ c k
    rcases List.mem_cons.mp k with rfl|m
    · exact fun _ => u
    · exact p c m

theorem swap (xs f g) :
    (∀ t, admits (rulesOf xs) t → (meaning t f ↔ meaning t g)) ↔
    g ∈ result (assumeOne xs f) ∧ f ∈ result (assumeOne xs g) := by
  rw [← accurate,← accurate]
  constructor
  · exact fun u => ⟨fun t h => (u t ((add _ _ _).mp h).2).mp ((add _ _ _).mp h).1,
      fun t h => (u t ((add _ _ _).mp h).2).mpr ((add _ _ _).mp h).1⟩
  · exact fun h t p => ⟨fun a => h.1 _ ((add _ _ _).mpr ⟨a,p⟩),
      fun a => h.2 _ ((add _ _ _).mpr ⟨a,p⟩)⟩

end Basis.Evidence.Min
