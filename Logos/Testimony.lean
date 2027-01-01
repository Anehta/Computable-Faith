import Logos.Structure

/-!
Facts about records, conditional trust, and facts about the reported event
are kept in distinct signatures. Neither reliability nor prior odds are fixed.
-/
namespace Logos.Testimony

variable {M O : Type}

def Determines (ok : M → Prop) (obs : M → O) (event : M → Prop) :=
  ∀ x y, ok x → ok y → obs x = obs y → (event x ↔ event y)

def Entails (ok : M → Prop) (obs : M → O) (record : O) (event : M → Prop) :=
  ∀ x, ok x → obs x = record → event x

theorem direct_under_reliability (ok : M → Prop) (obs : M → O) (report : O → Prop)
    (event : M → Prop) (r : O)
    (trust : ∀ m, ok m → report (obs m) → event m) (text : report r) :
    Entails ok obs r event := by
  intro m valid same
  apply trust m valid
  rw [same]; exact text

theorem exact_identification (ok : M → Prop) (obs : M → O) (event : M → Prop) :
    Determines ok obs event ↔ ∃ readout : O → Prop, ∀ m, ok m →
      (readout (obs m) ↔ event m) := by
  constructor
  · intro h
    refine ⟨fun o => ∃ m, ok m ∧ obs m = o ∧ event m, ?_⟩
    intro m hm
    constructor
    · rintro ⟨m',hm',same,ev⟩
      exact (h m' m hm' hm same).mp ev
    · intro ev
      exact ⟨m,hm,rfl,ev⟩
  · rintro ⟨readout,h⟩ x y hx hy same
    rw [← h x hx, ← h y hy, same]

theorem two_completions (ok : M → Prop) (obs : M → O) (event : M → Prop)
    (a b : M) (ha : ok a) (hb : ok b) (same : obs a = obs b)
    (yes : event a) (no : ¬ event b) :
    ¬ Determines ok obs event ∧ ¬ Entails ok obs (obs a) event ∧
      ¬ Entails ok obs (obs a) (fun m => ¬ event m) :=
  ⟨fun h => no ((h a b ha hb same).mp yes), fun h => no (h b hb same.symm),
     fun h => h a ha rfl yes⟩

/-- All the words, order of reports and literary dependencies may be shared.
The result concerns any background theory of THE RECORD ALONE. -/
theorem text_alone (ok : O → Prop) (r : O) (valid : ok r) :
    ¬ Determines (fun m : O × Bool => ok m.1) Prod.fst (fun m => m.2 = true) ∧
    ¬ Entails (fun m : O × Bool => ok m.1) Prod.fst r (fun m => m.2 = true) ∧
    ¬ Entails (fun m : O × Bool => ok m.1) Prod.fst r (fun m => ¬ m.2 = true) :=
  two_completions (fun m : O × Bool => ok m.1) Prod.fst (fun m => m.2 = true)
    (r,true) (r,false) valid valid rfl rfl (by change ¬ false = true; decide)

/-- A retelling, including arbitrarily many mechanically derived copies,
cannot restore identifiability already absent from the common source. -/
theorem repeated {B : Type} (ok : M → Prop) (obs : M → O) (event : M → Prop)
    (copy : O → B) (h : ¬ Determines ok obs event) :
    ¬ Determines ok (fun m => (obs m, copy (obs m))) event := by
  intro improved
  exact h (fun x y hx hy same => improved x y hx hy (by simp [same]))

/-- Odds use counts on a common scale for likelihood and false alarm.
A channel can increase support without making alternatives impossible. -/
def Favors (yes no hit falseAlarm : Nat) := yes * hit > no * falseAlarm

theorem evidence_increases_odds (yes no hit falseAlarm : Nat)
    (py : 0 < yes) (pn : 0 < no) (better : falseAlarm < hit) :
    yes * falseAlarm * no < yes * hit * no :=
  Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_left better py) pn

theorem finite_support_not_certainty (no falseAlarm : Nat)
    (pn : 0 < no) (pe : 0 < falseAlarm) : 0 < no * falseAlarm :=
  Nat.mul_pos pn pe

theorem priors_matter {hit falseAlarm : Nat} (positive : 0 < falseAlarm)
    (useful : falseAlarm < hit) :
    Favors 1 1 hit falseAlarm ∧ ¬ Favors 1 (hit+1) hit falseAlarm := by
  unfold Favors
  have h := Nat.mul_le_mul_left (hit+1) (show 1 ≤ falseAlarm from positive)
  rw [Nat.mul_one] at h
  omega

/-- A contradiction may entail any proposition, so we require model witnesses. -/
theorem inconsistency_trap (P Q : Prop) (h : P) (n : ¬ P) : Q := False.elim (n h)

end Logos.Testimony
