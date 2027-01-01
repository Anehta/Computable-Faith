import Basis.ReportParts

/-!
Prescribe both the true AND the false answers, even on the finer list.
Change of reference can always use a fresh alternative. A broken content
link never spontaneously changes an ordinary message back into a title.
All of this is used only to build test cases, never as a law of language.
-/
namespace Basis.Bethlehem.Prescribe
open Appointment (son past peer out)
open Components (Part)
set_option maxHeartbeats 6900000
set_option maxRecDepth 7000
noncomputable section
open Classical

def next (b : Prop) (y : X) : X := if b then y else if y = past then peer else past
def revise (b : Prop) (k : Kind) := if b then k else if k = .office then .birth else .office

theorem retained (b y) : next b y = y ↔ b := by
  unfold next
  split
  · simp_all
  split
  · subst y; exact iff_of_false (by decide) ‹¬b›
  exact iff_of_false (Ne.symm ‹y ≠ past›) ‹¬b›

theorem target (b y) : next b y = son ↔ b ∧ y = son := by
  by_cases h : b
  · simp [next,h]
  simp [next,h]
  split <;> decide

theorem fresh (b y) (e : y ≠ out) : next b y ≠ out := by
  unfold next
  split
  · exact e
  split <;> decide

theorem retainedKind (b k) : revise b k = k ↔ b := by
  by_cases a : b <;> cases k <;> simp [revise,a]

theorem final (b k) : revise b k = .finalKing ↔ b ∧ k = .finalKing := by
  by_cases a : b <;> cases k <;> simp [revise,a]

abbrev Answers := Part → Prop
variable (p : Answers)

def eighth := next (p .naming) son
def found := next (p .child) (eighth p)
def retold := next (p .pointing) (found p)
def first := next (p .retold) (retold p)
def label := if p .word then "基督" else "君王"
def meaning (s : String) := if s = "基督" ∧ p .sense then Kind.finalKing else .office
def kind := meaning p (label p)
def recording : Claim X := (kind p,first p)
def hearing : Claim X := (revise (p .copyWhat) (kind p),next (p .copyWho) (first p))
def origin : Claim X := (revise (p .gaveWhat) (hearing p).1,next (p .gaveWho) (hearing p).2)

def all := ∀ k, p k
def holds (q : Prop) := fun y : X => y ≠ son ∨ q
def fact (q : Prop) (c : Claim X) := match c.1 with
  | .finalKing => holds q c.2
  | .office | .birth => c.2 ≠ out

theorem sameFirst :
    first p = son ↔ p .retold ∧ p .pointing ∧ p .child ∧ p .naming := by
  simp only [first,retold,found,eighth,target,and_true]

theorem word : label p = "基督" ↔ p .word := by
  by_cases h : p .word <;> simp [label,h]

theorem sense : meaning p "基督" = .finalKing ↔ p .sense := by
  by_cases h : p .sense <;> simp [meaning,h]

theorem says : kind p = .finalKing ↔ p .word ∧ p .sense := by
  simp [kind,meaning,word]

theorem sameWho : (origin p).2 = son ↔ p .gaveWho ∧ p .copyWho ∧
    p .retold ∧ p .pointing ∧ p .child ∧ p .naming := by
  simp only [origin,hearing,target,sameFirst]

theorem sameWhat : (origin p).1 = .finalKing ↔ p .gaveWhat ∧ p .copyWhat ∧ p .word ∧ p .sense := by
  simp only [origin,hearing,final,says]

theorem refers : (origin p).2 ≠ out := by
  unfold origin hearing first retold found eighth
  exact fresh _ _ (fresh _ _ (fresh _ _ (fresh _ _ (fresh _ _ (fresh _ _ (by decide))))))

theorem weakest (h : p .honest) (k : p .knowledge) (a : p .event) (u : p .commission) :
    fact (all p) (origin p) := by
  unfold fact
  split
  · rename_i g
    by_cases e : (origin p).2 = son
    · obtain ⟨i,j,w,s⟩ := (sameWhat p).mp g
      obtain ⟨b,c,d,f,m,n⟩ := (sameWho p).mp e
      right
      intro y
      cases y <;> assumption
    exact .inl e
  all_goals exact refers p

end
end Basis.Bethlehem.Prescribe
