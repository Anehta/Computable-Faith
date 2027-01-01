import Canon.Word
import Canon.Independence

/-! Nine concrete failures. There are four possible essences and three
positions in these countermodels. They are not assumptions on Data. -/
namespace Canon.Word
open Free Construct
namespace Loss

abbrev Ground := Bool × Bool
abbrev root : Ground := (false,false)
abbrev left : Ground := (false,true)
abbrev fourth : Ground := (true,true)
abbrev swapped (i : Term) := i = .word ∨ i = .jesus ∨ i = .only
abbrev w (i : Term) : Pos := if swapped i then some true else J
abbrev base (i : Term) (p : Pos) : Ground :=
  if p = F then root else if i = .other then fourth
  else if p = J ∧ (swapped i ∨ i = .via ∨ i = .noSelf) then left else root

noncomputable abbrev bad (i : Term) : Data :=
  { sample (fun _ => True) with
    E := Ground
    word := w i
    essence := base i
    before := fun x _ => i ≠ .order ∧ x = base i (w i)
    real := fun _ _ => True
    positive := fun _ => True
    see := fun _ b => b
    offer := fun _ _ _ => True
    made := fun x => x ≠ root ∧ (i = .other → x ≠ fourth)
    visible := fun x => i = .invisible ∨ (x = left ∧ i ≠ .visible)
    through := fun p _ => p = w i ∧ i ≠ .via
    begotten := fun p => (p = w i ∧ i ≠ .word) ∨ (p = J ∧ i ≠ .jesus) }

local instance allPos (p : Pos → Prop) [∀ x, Decidable (p x)] : Decidable (∀ x, p x) :=
  decidable_of_iff' _ Option.forall
local instance allE (p : Ground → Prop) [∀ x, Decidable (p x)] : Decidable (∀ x, p x) :=
  decidable_of_iff' _ Prod.forall
local instance someE (p : Ground → Prop) [∀ x, Decidable (p x)] : Decidable (∃ x, p x) :=
  decidable_of_iff' _ Prod.exists

set_option maxHeartbeats 4000000 in
theorem laws (i j : Term) : law (bad i) j ↔ j ≠ i := by
  cases j <;> unfold law <;> cases i <;> decide

set_option maxHeartbeats 4000000 in
set_option synthInstance.maxSize 2048 in
theorem prevents (k : Aim) (i : Term) : i ∈ need k → ¬ target k (bad i) := by
  cases k <;> cases i <;> simp only [target,Data.goal,Sole,Data.root,Prod.forall,Prod.exists,Option.forall,Option.exists] <;> decide

end Loss

theorem criterion (k : Aim) (xs : List Term) : Enough law (target k) xs ↔ need k ⊆ xs := by
  apply forced_list _ _ _ (sufficient k)
  exact fun i hi => ⟨Loss.bad i,Loss.prevents k i hi,fun j => (Loss.laws i j).mpr⟩

def cost : Aim → Nat
  | .unmade => 2
  | .sole | .son => 3
  | .through => 4
  | .divine => 5
  | .creation | .group => 9

theorem minimum (k : Aim) :
    Enough law (target k) (need k) ∧ (need k).length = cost k ∧
    ∀ xs, Enough law (target k) xs →
      cost k ≤ xs.length ∧ (xs.length = cost k → xs.Perm (need k)) := by
  have n : (need k).length = cost k := by cases k <;> rfl
  refine ⟨sufficient k,n,fun xs ok => ?_⟩
  have h := Canon.compare (by cases k <;> decide : (need k).Nodup) ((criterion k xs).mp ok)
  rw [n] at h
  exact ⟨h.1,fun e => h.2 (Nat.le_of_eq e)⟩

end Canon.Word
