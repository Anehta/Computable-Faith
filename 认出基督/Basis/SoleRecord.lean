import Basis.Named

namespace Basis.Applied
open Threefold Pair
set_option maxHeartbeats 4800000

variable (r : Record)

abbrev cut : Record :=
  {r with empowered := fun x m => x = jesus r ∧ r.empowered x m}

theorem remains (i) : test (cut r) i ↔ test r i := by
  cases i with
  | power => exact ⟨And.right,fun k => ⟨rfl,k⟩⟩
  | _ => rfl

theorem keeps (h : found r) : found (cut r) := by
  obtain ⟨⟨m,p,k,b⟩,o,t⟩ := h
  exact ⟨⟨m,⟨rfl,p⟩,k,b⟩,o,t⟩

/-- Even if only one person has a supporting description, every
response vector has a model with a positive interpreted answer. -/
theorem positive (v : Entry → Prop) :
    ∃ w, see w = v ∧ answer w ∧ narrow w := by
  classical
  obtain ⟨b,h,g,_⟩ := PastKing.pair (fun i => decide (v (.role i)))
  have u : ∀ i, test (cut b) i ↔ v (.role i) :=
    fun i => (remains b i).trans ((h _).trans decide_eq_true_iff)
  refine ⟨assembled v (cut b) True,response _ _ _ u,
    (case_exact _ _ _ ⟨fun _ => .inr trivial,fun _ => keeps _ g⟩ (fun _ => trivial)).mpr trivial,?_⟩
  rintro x ⟨a,w,t⟩
  rcases w.1.2 with s|e
  · obtain ⟨_,p,_⟩ := t _ s
    exact p
  · exact False.elim (t _ e)

theorem populations (v : Entry → Prop) :
    (∃ a, see a = v ∧ answer a ∧ narrow a) ∧
    ∃ a, see a = v ∧ answer a ∧ alternative a :=
  ⟨positive v,peer v⟩

end Basis.Applied
