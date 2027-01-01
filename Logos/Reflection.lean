import Logos.Perspectives
import Logos.Merging

/-!
A single scalar self-consistency test for anonymous attention.
P is a row matrix in common integer units d. We ask for (P^2)oo = Poo
at ONE observer, after dividing by d. We do not assume P^2 = P.
One positive off-diagonal entry eliminates the self-only solution.
-/
namespace Logos.Reflection
open Flow Finite Subject Perspectives

variable {I : Type} {r : Roster I} {w : Matrix I} {d : Nat}

def back (r : Roster I) (w : Matrix I) (i : I) :=
  total r.nodes (fun j => w i j * w j i)

def Returns (r : Roster I) (w : Matrix I) (d : Nat) (i : I) :=
  back r w i = d * w i i

def PureSelf (w : Matrix I) := ∀ i j, i ≠ j → w i j = 0
def Beyond (w : Matrix I) := ∃ i j, i ≠ j ∧ 0 < w i j
def Equal (w : Matrix I) := ∀ i j, w i i = w i j

theorem not_self : ¬ PureSelf w ↔ Beyond w := by
  constructor
  · intro no
    apply Classical.byContradiction
    intro notBeyond
    exact no (fun i j ne => Nat.eq_zero_of_not_pos (fun h => notBeyond ⟨i,j,ne,h⟩))
  · rintro ⟨i,j,ne,h⟩ pure
    exact (Nat.ne_of_gt h) (pure i j ne)

variable [DecidableEq I]

theorem diag_off (sym : Anonymous w) {p q : I} (pq : p ≠ q) (i j : I) :
    w i j = if i = j then w p p else w p q :=
  congrFun (congrFun ((classification w pq).mp sym) i) j

theorem diagonal (sym : Anonymous w) {p q : I} (pq : p ≠ q) (i : I) :
    w i i = w p p := by
  simpa using diag_off sym pq i i

theorem outside (sym : Anonymous w) {p q i j : I} (pq : p ≠ q) (ij : i ≠ j) :
    w i j = w p q := by simpa [ij] using diag_off sym pq i j

theorem excess (row : Row r w d) {p q : I} (ne : p ≠ q) (positive : 0 < w p q) :
    w p p < d := by
  have low : ∀ i ∈ r.nodes, hit p i * w p p ≤ w p i := by
    intro i _
    by_cases e : p = i
    · subst i; simp [hit]
    · simp [hit,e]
  have h := total_strict low (r.complete q) (by simp [hit,ne,positive])
  rw [total_mul,unique_hit (r.complete p) r.distinct,Nat.one_mul,row p] at h
  exact h

/-- If a is the individual weight and b the weight of any one other,
the two-step self weight has numerator a^2 + (d-a)b. -/
theorem formula (row : Row r w d) (sym : Anonymous w) {p q : I} (pq : p ≠ q) (i : I) :
    back r w i = w p p * w p p + (d - w p p) * w p q := by
  have h : ∀ j ∈ r.nodes, w i j * w j i + hit i j * (w p p * w p q) =
      hit i j * (w p p * w p p) + w i j * w p q := by
    intro j _
    by_cases ij : i = j
    · subst j; simp [hit,diagonal sym pq i]
    · simp [hit,ij,outside sym pq (Ne.symm ij)]
  have t := total_congr r.nodes h
  rw [total_add, total_add, total_mul,total_mul,total_mul,unique_hit (r.complete i) r.distinct,
    Nat.one_mul,Nat.one_mul,row i] at t
  have le : w p p ≤ d := by simpa [row p] using le_total (r.complete p) (w p)
  have split : d * w p q = (d-w p p) * w p q + w p p * w p q := by
    rw [← Nat.add_mul,Nat.sub_add_cancel le]
  unfold back
  omega

/-- Equality of the two return weights is a product test. The necessary
strictly positive factor is the mass leaving the point. -/
theorem product_test (row : Row r w d) (sym : Anonymous w) {p q : I}
    (pq : p ≠ q) (i : I) :
    Returns r w d i ↔ (d - w p p) * w p q = (d - w p p) * w p p := by
  have le : w p p ≤ d := by simpa [row p] using le_total (r.complete p) (w p)
  have split : d * w p p = (d - w p p) * w p p + w p p * w p p := by
    rw [← Nat.add_mul,Nat.sub_add_cancel le]
  rw [Returns,formula row sym pq i,diagonal sym pq i,split]
  omega

theorem forces_equality (row : Row r w d) (sym : Anonymous w) (i : I)
    (selfCheck : Returns r w d i) (some : Beyond w) : Equal w := by
  obtain ⟨p,q,ne,h⟩ := some
  have positive : 0 < d - w p p := Nat.sub_pos_of_lt (excess row ne h)
  have eq : w p q = w p p := Nat.eq_of_mul_eq_mul_left positive
    ((product_test row sym ne i).mp selfCheck)
  intro a b
  rw [diagonal sym ne a, diag_off sym ne a b,eq]
  split <;> rfl

omit [DecidableEq I] in
theorem both_pass (row : Row r w d) (ok : PureSelf w ∨ Equal w) (i : I) :
    Returns r w d i := by
  have rule : ∀ j ∈ r.nodes, w i j * w j i = w i j * w i i := by
    intro j _
    by_cases h : i = j
    · subst j; rfl
    rcases ok with pure|eq
    · simp [pure i j h]
    · have e : w j j = w i i := by
        have a := (total_congr r.nodes (f := fun _ => w i i) (g := w i) (fun k _ => eq i k))
        have b := (total_congr r.nodes (f := fun _ => w j j) (g := w j) (fun k _ => eq j k))
        rw [total_const,row i] at a
        rw [total_const,row j] at b
        have pos : 0 < r.nodes.length := List.length_pos_of_mem (r.complete i)
        exact Nat.eq_of_mul_eq_mul_left pos (b.trans a.symm)
      rw [← eq j i, e]
  unfold Returns back
  rw [total_congr r.nodes rule,total_mul,row]

theorem dichotomy (row : Row r w d) (sym : Anonymous w) (i : I) :
    Returns r w d i ↔ PureSelf w ∨ Equal w := by
  constructor
  · intro passes
    by_cases self : PureSelf w
    · exact Or.inl self
    · exact Or.inr (forces_equality row sym i passes (not_self.mp self))
  · exact fun either => both_pass row either i

theorem exact_equal (row : Row r w d) (sym : Anonymous w) (i : I)
    (openToOthers : Beyond w) : Returns r w d i ↔ Equal w :=
  ⟨fun h => forces_equality row sym i h openToOthers,
   fun h => both_pass row (Or.inr h) i⟩

/-- All three extra conditions matter. None of the witnesses uses zero mass. -/
theorem no_transfer :
    Row pair isolated 3 ∧ Anonymous isolated ∧
    (∀ i, Returns pair isolated 3 i) ∧ ¬ Equal isolated := by
  refine ⟨without_connection.1,levels_anonymous (X := Bool) 3 0,?_,?_⟩
  · exact both_pass without_connection.1 (.inl fun i j ne => if_neg ne)
  · exact fun e => without_connection.2.2.2 (e _ _)

theorem no_uniform_symmetry :
    Row pair biased 3 ∧ Beyond biased ∧ (∀ i, Returns pair biased 3 i) ∧ ¬ Equal biased := by
  refine ⟨without_balance.1,⟨false,true,by decide,by decide⟩,?_,?_⟩
  · intro i
    cases i <;> unfold Returns back pair total biased <;> decide
  · exact fun e => without_balance.2.2.2 (e _ _)

theorem no_self_check :
    Row pair alternating 3 ∧ Anonymous alternating ∧ Beyond alternating ∧
    ¬ Equal alternating := by
  exact ⟨without_stability.1,levels_anonymous (X := Bool) 0 3,⟨false,true,by decide,by decide⟩,
    fun e => without_stability.2.2.2 (e _ _)⟩

end Logos.Reflection
