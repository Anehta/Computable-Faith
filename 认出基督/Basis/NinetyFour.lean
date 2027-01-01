import Basis.Previous
import Basis.Optimum

/-! The 22-question family does not have to pay for all 31.
The lower bound is against the entire 118-key menu. The single-goal
classification is used for the six remaining failures. -/
namespace Basis.Previous
open Plain Focus Canon.Free
set_option maxHeartbeats 6500000
set_option maxRecDepth 4096

def delta := [Key.seen,Key.unseen,Key.notBorn,Key.notOwnSource,Key.notOwnSender,Key.relations,Key.restDay,Key.resurrection,Key.alreadyBorn,Key.divineLife,Key.lordName,Key.guest,Key.renew]
def budget := plan.filter (fun k => decide (k ∉ delta))

theorem count : budget.length = 94 ∧ delta.length = 13 ∧ budget.Nodup ∧ delta.Nodup :=
  ⟨rfl,rfl,Plain.once.filter _,by decide⟩

theorem entry (i : Key) : i ∈ budget ↔ active i = true ∧ i ∉ delta := by
  simp [budget,Plain.mem]

theorem fromPlan : budget ⊆ plan := fun i m => (Plain.mem i).mpr ((entry _).mp m).1

theorem recover (v) (o : fragment v) (j : accepts v joint) (d : accepts v delta) :
    v.a.Full := by
  have h01 := o .t01 (by decide)
  have h11 := o .t11 (by decide)
  have h13 := o .t13 (by decide)
  have h15 := o .t15 (by decide)
  have h24 := o .t24 (by decide)
  have h25 := o .t25 (by decide)
  have h05 := fifth o
  have h04 := Derive.p04 v h01 h05 (j .via (by decide)) (j .selfBan (by decide)) (d .seen (by decide)) (d .unseen (by decide))
  have h08 := Derive.p08 v h01 h05 h24 (d .notBorn (by decide)) (d .notOwnSource (by decide)) (d .notOwnSender (by decide)) (d .relations (by decide)) (j .justOne (by decide))
  have h09 := Derive.p09 v h04 h05 h01
  have h10 := Derive.p10 v h05 (j .via (by decide))
  have h17 := Derive.p17 v (j .report (by decide)) (j .bodily (by decide)) (d .restDay (by decide)) (d .resurrection (by decide))
  have h18 := Derive.p18 v h05 h13 h15 h17 (d .alreadyBorn (by decide)) (d .divineLife (by decide)) (j .permanent (by decide))
  have h22 := Derive.p22 v h08 h24 h25 (d .lordName (by decide))
  have h23 := Derive.p23 v h11 h17 (d .guest (by decide)) (d .renew (by decide))
  intro t
  cases t with
  | t04 => exact h04
  | t05 => exact h05
  | t08 => exact h08
  | t09 => exact h09
  | t10 => exact h10
  | t17 => exact h17
  | t18 => exact h18
  | t22 => exact h22
  | t23 => exact h23
  | _ => exact o _ (by decide)

theorem lower (xs) (h : enoughFor xs) : budget ⊆ xs := by
  have all : enough (xs ++ delta) := by
    intro v k
    have a : accepts v xs := fun _ m => k _ (List.mem_append.mpr (.inl m))
    exact recover v (h v a) (fun _ m => a _ (six _ h m))
      (fun _ m => k _ (List.mem_append.mpr (.inr m)))
  intro i m
  exact (List.mem_append.mp ((Plain.exact _).mp all (fromPlan m))).resolve_right ((entry _).mp m).2

def bonus : List Item := [.t05,.t09,.t10]

theorem outsideDelta (t) (ok : t ∈ old ∨ t ∈ bonus) :
    ∀ k ∈ route t, k ∉ delta := by
  simp only [old,bonus,or_assoc,List.mem_cons,List.not_mem_nil,or_false] at ok
  rcases ok with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp only [route,List.forall_mem_cons,List.forall_mem_nil] <;> try decide
  simp [delta]

theorem coverage (t) : deduces t budget ↔ t ∈ old ∨ t ∈ bonus := by
  constructor
  · intro h
    have k := (Focus.test _ _ fromPlan).mp h
    apply Classical.byContradiction
    intro no
    have bad : ¬route t ⊆ budget := by
      intro inc
      cases t with
      | t04 => exact ((entry _).mp (inc (by decide : Key.seen ∈ route .t04))).2 (by decide)
      | t08 => exact ((entry _).mp (inc (by decide : Key.notBorn ∈ route .t08))).2 (by decide)
      | t17 => exact ((entry _).mp (inc (by decide : Key.restDay ∈ route .t17))).2 (by decide)
      | t18 => exact ((entry _).mp (inc (by decide : Key.alreadyBorn ∈ route .t18))).2 (by decide)
      | t22 => exact ((entry _).mp (inc (by decide : Key.notOwnSender ∈ route .t22))).2 (by decide)
      | t23 => exact ((entry _).mp (inc (by decide : Key.resurrection ∈ route .t23))).2 (by decide)
      | _ => exact no (by decide)
    rcases k with e | ⟨rfl,_⟩ | ⟨rfl,_⟩
    · exact bad e
    · exact no (by decide)
    · exact no (by decide)
  · intro yes
    apply larger t (succeeds t)
    exact fun i m => (entry _).mpr ⟨(valid t).2 i m,outsideDelta t yes i m⟩

theorem exact (xs) : enoughFor xs ↔ budget ⊆ xs :=
  ⟨lower _,fun sub v h i m => (coverage i).mpr (.inl m) v (fun _ g => h _ (sub g))⟩

theorem optimum : enoughFor budget ∧
    (∀ xs, enoughFor xs → 94 ≤ xs.length ∧ (xs.length ≤ 94 → xs.Perm budget)) := by
  refine ⟨(exact _).mpr (fun _ m => m),?_⟩
  intro xs h
  rw [← count.1]
  exact Canon.compare count.2.2.1 (lower _ h)

end Basis.Previous
