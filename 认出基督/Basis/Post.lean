import Basis.Price113
import Basis.Reverse

/-!
An audit after restoring all 31 questions. The two types of uniqueness are
different: an office has at most one permanent incumbent, yet a person
could have more than one office. Do not add the converse silently.
-/
namespace Basis.Post
open Fusion Chain Thrones

variable (b : Bundle)

def background := Plain.assumeAll b.v ∧ Join.reign (test b)
abbrev name := b.person b.v.a.jesus
def thesis := finalHolder (roll b) (b.m .anointed) (name b)

theorem crown (h : background b) :
    finalHolder (roll b) (b.m .exalted) (name b) := by
  have f := Plain.ready b.v h.1
  exact ⟨b.v.a.ascent,fun t m => by simp [roll,name,f .t21 _ m]⟩

theorem reduce (h : background b) : goal b ↔ thesis b := by
  have f := Plain.ready b.v h.1
  have lord := h.1 .lordName (by decide) _ (f .t25).2.1.1
  exact ⟨fun a => a.2.1.1,fun a =>
    ⟨f,⟨a,lord⟩,fun i _ => h.2 _ _ (f .t21 _ (h.1 .arrive (by decide))) ((f .t20).1 i)⟩⟩

abbrev vary (f : b.R → Nat → Option b.X) : Bundle := {b with other := f}

theorem fixed (h : background b) :
    (∀ f, goal (vary b f)) ↔ b.m .anointed = b.m .exalted := by
  constructor
  · intro all
    have t := (reduce (vary b (fun _ _ => none)) h).mp (all _)
    obtain ⟨n,e⟩ := t
    have eq := e n (Nat.le_refl _)
    apply Classical.byContradiction
    intro no
    simp [vary,roll,no] at eq
  · intro e f
    apply (reduce (vary b f) h).mpr
    change finalHolder (roll (vary b f)) (b.m .anointed) (name b)
    rw [e]
    exact crown (vary b f) h

/-- Same 31 answers, all other registers free. No lower bound on the
size of the population is needed, even one person can hold two offices. -/
theorem freedom (h : background b) (ne : b.m .anointed ≠ b.m .exalted)
    (a : Prop) : ∃ f, background (vary b f) ∧ (goal (vary b f) ↔ a) := by
  classical
  let f : b.R → Nat → Option b.X := fun _ _ => if a then some (name b) else none
  refine ⟨f,h,(reduce (vary b f) h).trans ?_⟩
  constructor
  · rintro ⟨n,e⟩
    have eq := e n (Nat.le_refl _)
    apply Classical.byContradiction
    intro no
    simp [roll,vary,ne,f,no] at eq
  · intro ok
    exact ⟨0,fun _ _ => by simp [roll,vary,ne,f,ok,name]⟩

abbrev oldH3 := Canon.Sovereignty.read (Join.old_case (test b)) (.duty .anointed)
abbrev oldH4 := Canon.Sovereignty.read (Join.old_case (test b)) (.duty .sole)

theorem was_equal (h : background b) (one : oldH4 b) : oldH3 b ↔ goal b := by
  rw [reduce _ h]
  refine Canon.Court.howMuch (i := b.v.a.first) ?_ one
  exact fun i _ => (Plain.ready b.v h.1 .t20).1 i

def noSecond := ∀ r s x, finalHolder (roll b) r x → finalHolder (roll b) s x → r = s

theorem new_risk (h : background b) (one : noSecond b) :
    goal b ↔ b.m .anointed = b.m .exalted :=
  ⟨fun ok => one _ _ _ ((reduce _ h).mp ok) (crown b h),
    fun e => (fixed _ h).mpr e b.other⟩

theorem last_link (h : background b) (one : noSecond b) (k : Link)
    (other : ∀ i, i ≠ k → read b.m i) : read b.m k ↔ goal b := by
  rw [new_risk _ h one]
  constructor
  · intro paid
    apply names
    intro j _
    by_cases e : j = k
    · exact e.symm ▸ paid
    · exact other j e
  · intro e
    cases k with
    | king =>
      exact e.trans (Eq.trans (other .office (by decide))
        (Eq.trans (other .speaker (by decide)) (other .seat (by decide)))).symm
    | office =>
      exact Eq.trans (Eq.symm (other .king (by decide)))
        (e.trans (Eq.trans (other .speaker (by decide)) (other .seat (by decide))).symm)
    | speaker =>
      exact Eq.trans (Eq.trans (other .king (by decide)) (other .office (by decide))).symm
        (e.trans (Eq.symm (other .seat (by decide))))
    | seat =>
      exact (Eq.trans (other .king (by decide))
        (Eq.trans (other .office (by decide)) (other .speaker (by decide)))).symm.trans e

end Basis.Post
