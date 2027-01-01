import Basis.Reversal

/-!
An alternative vocabulary for the 22 questions alone. No demand on
a creator's relation to each product, on the first appearance, or on a
specific interval between death and exaltation. Keep the creed's old terms.
-/
namespace Basis.Short
open Plain Previous Canon.Free Focus
set_option maxHeartbeats 5500000
set_option maxRecDepth 4096

variable (v : Setting)

def worthy := ∀ p, v.a.Common (v.a.essence p) → v.a.worship p
def breath := v.a.ascends v.a.jesus v.a.ascent → v.a.lives v.a.jesus v.a.ascent
def undying := ∀ t, v.a.ascent ≤ t → v.a.lives v.a.jesus t → v.a.lives v.a.jesus (t+1)

def useAt (k : Key) : Prop :=
  if k = .revere then worthy v else
  if k = .report then breath v else
  if k = .permanent then undying v else Plain.use v k
def allows (ks : List Key) := ∀ k ∈ ks, useAt v k
def out := [Key.via,Key.selfBan,Key.bodily,Key.afterThird]
def menu := budget.filter (fun k => decide (k ∉ out))

theorem size : menu.length = 90 ∧ menu.Nodup := ⟨rfl,Previous.count.2.2.1.filter _⟩
theorem mem (k) : k ∈ menu ↔ k ∈ budget ∧ k ∉ out := by simp [menu]
theorem member (k) :
    k ∈ menu ↔ active k = true ∧ k ∉ delta ∧ k ∉ out := by rw [mem,entry,and_assoc]

theorem worship (c : v.a.goal .t01) (h : worthy v) (p) : v.a.worship p := by
  obtain ⟨e,a,_⟩ := c
  exact h p ((a.2.2.2 p).symm ▸ a)

theorem three (c : v.a.goal .t01) (h : worthy v)
    (g : asks v .praise) : v.a.goal .t25 := by
  have both (p) := And.intro (worship v c h p) (g p (worship v c h p))
  exact ⟨both _,both _,both _⟩

theorem alive (a : v.a.goal .t19) (b : breath v) (u : undying v) :
    ∀ t, v.a.ascent ≤ t → v.a.lives v.a.jesus t := by
  intro t g
  induction g with
  | refl => exact b a.1
  | step before ih => exact u _ before ih

theorem reign (a : v.a.goal .t19) (b : breath v) (u : undying v)
    (s : asks v .succession) : v.a.goal .t21 := by
  intro t g
  induction g with
  | refl => exact a.2.2.1
  | step before ih => exact s _ _ ih (alive v a b u _ (Nat.le.step before))

def unaffected (t : Item) := t ∈ old ∧ t ∉ [.t20,.t21,.t25]

theorem check (t) (g : unaffected t) :
    ∀ k ∈ route t, k ∉ [Key.via,Key.selfBan,Key.bodily,Key.afterThird,
        Key.revere,Key.report,Key.permanent] := by
  cases t <;> first
    | exact (absurd g (by unfold unaffected; decide))
    | simp only [route,List.forall_mem_cons,List.forall_mem_nil] <;> try decide
  simp

theorem normal (s : allows v menu) (t) (g : unaffected t) : v.a.goal t := by
  apply succeeds t v
  intro k m
  have a := check t g k m
  simp only [List.mem_cons,List.not_mem_nil,or_false,not_or] at a
  obtain ⟨a1,a2,a3,a4,a5,a6,a7⟩ := a
  have r := s k ((member k).mpr ⟨(valid t).2 k m,outsideDelta t (.inl g.1) k m,
    by simp [out,a1,a2,a3,a4]⟩)
  simpa only [useAt,a5,a6,a7,↓reduceIte] using r

theorem enough (s : allows v menu) : fragment v := by
  have u := normal v s .t19 (by unfold unaffected; decide)
  have t21 := reign v u (s .report (by decide)) (s .permanent (by decide))
    (s .succession (by decide))
  have t20 := Saving.judge (v := v) (normal v s .t27 (by unfold unaffected; decide))
    t21 (normal v s .t30 (by unfold unaffected; decide)) (s .living (by decide))
    (s .everyone (by decide)) (s .arrive (by decide)) (s .jurisdiction (by decide))
  have t25 := three v (normal v s .t01 (by unfold unaffected; decide))
    (s .revere (by decide)) (s .praise (by decide))
  intro i m
  cases i with
  | t20 => exact t20
  | t21 => exact t21
  | t25 => exact t25
  | _ => exact normal v s _ ⟨m,by decide⟩

/-- The order of death and ascent is now a conclusion, not an input. -/
theorem afterward (s : allows v menu) :
    v.a.died < v.a.ascent ∧ ∃ t, v.a.died < t ∧ v.a.lives v.a.jesus t := by
  have o := enough _ s
  have death := (o .t15 (by decide)).2.2.2.2.2
  have life := alive _ (o .t19 (by decide)) (s .report (by decide)) (s .permanent (by decide))
  have a : v.a.died < v.a.ascent := by
    apply Nat.lt_of_not_le
    intro le
    exact death ((fifth o).1 ▸ life _ le)
  exact ⟨a,_,a,life _ (Nat.le_refl _)⟩

end Basis.Short
