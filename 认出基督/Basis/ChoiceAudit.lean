import Basis.ChoiceTotal

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

open Canon.Free Previous Logos
open Screen.ByQuestion (keysFor route)

variable (v : Venue)
def inputs := route .t07
theorem identifies (i) :
    withTitle v (lines v) [i] inputs ↔ i = .t03 ∨ i = .t07 := by
  rw [inputs,joint _ _ _ _ (Screen.ByQuestion.range .t07).2, and_iff_right (show lines v ⊆ lines v from fun _ m => m)]
  cases i <;> decide

theorem unchanged (w : Inquiry) (f : Voice w) (m : Jordan.C w → Prop) :
    Screen.accept (reg (Jordan.retitle w m)) inputs = Screen.accept (reg w) inputs ∧
    (holding (Jordan.retitle w m) v ↔ holding w v) ∧
    ∀ k, k ≠ Rule.concern → (dispute (Jordan.retitle w m) v f k ↔ dispute w v f k) := by
  refine ⟨rfl,?_,fun k => independent _ _ _ _ _⟩
  exact ⟨fun h i a => (Seal.blind w v m i a).mp (h i a),
    fun h i a => (Seal.blind w v m i a).mpr (h i a)⟩

/- Attach a complete successful route to a world where even the
identity with the Word, the Incarnation and the judgment goals fail.
This is a test of entailment, not an interpretation of a text. -/
theorem apart :
    ∃ w f, Screen.accept (reg w) inputs ∧
      rulesHold v (read (lines v)) (applyTo (lines v)) w f ∧ named w ∧
      ∀ t ∈ Screen.ByQuestion.masked, ¬(reg w).a.goal t := by
  let a := Screen.ByQuestion.split .onlySon
  refine ⟨Replies.model a,honestForm a false,?_,safe _ _ _ _,trivial,
    Screen.ByQuestion.fails .onlySon⟩
  intro k m
  have h := Screen.ByQuestion.splitPass .onlySon (by decide)
  exact h k ((Screen.ByQuestion.range _).2 m) (fun e =>
    absurd (e ▸ m) (by decide : Key.onlySon ∉ inputs))

theorem isolated (P : (w : Inquiry) → Voice w → Prop)
    (n : ∀ w f m, P (Jordan.retitle w m) f ↔ P w f) (w f) (a : P w f)
    (u : Screen.accept (reg w) inputs) (c : holding w v)
    (g : ∀ k, k ≠ Rule.concern → dispute w v f k) :
    ∃ t y, P t y ∧ Screen.accept (reg t) inputs ∧ holding t v ∧
      (∀ k, k ≠ Rule.concern → dispute t v y k) ∧ ¬named t := by
  let m : Jordan.C w → Prop := fun _ => False
  have e := unchanged v w f m
  exact ⟨Jordan.retitle w m,f,(n _ _ _).mpr a,u,e.2.1.mpr c,
    fun k i => (e.2.2 k i).mpr (g k i),id⟩

end Basis.Correction
