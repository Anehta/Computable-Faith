import Eidos.Identify

namespace Eidos.Recognition
open Pairing Trace Again Restoration Size Window Evidence Wheel Diverge Common Identify

abbrev Team := Option Bool
def Sufficient (k m n : Nat) :=
  ∀ {S : Type} (T : Study Team S), Together T none n →
    One (Candidate none (Target T k)) → One (Candidate none (Pass T k m))

variable {k m n : Nat} {S : Type} {x y : S} {f : S → S} {L : S → Prop}

def team (f : S → S) (x y : S) (L : S → Prop) : Study Team S :=
  ⟨f,fun t => if t = some false then x else y,L⟩

theorem fits (b : Joint f x y n) : Together (team f x y L) none n := by
  obtain ⟨l,le,cov⟩ := b
  have all (t : Team) i : Step.it f ((team f x y L).initial t) i ∈ l := by
    simp only [team]
    split
    · exact (cov _).1
    · exact (cov _).2
  exact fun _ _ _ _ => ⟨l,le,fun _ => ⟨all _ _,all _ _⟩⟩

theorem distinguishes (h : Fork f x y L k m) :
    One (Candidate none (Target (team f x y L) k)) ∧
    ¬ One (Candidate none (Pass (team f x y L) k m)) := by
  constructor
  · refine ⟨some false,⟨by decide,h.1⟩,?_⟩
    rintro (_|(_|_)) ⟨d,t⟩
    · exact False.elim (d rfl)
    · rfl
    · exact False.elim (h.2.2 t)
  · rintro ⟨z,_,only⟩
    have a := only (some false) ⟨by decide,sample_of_pattern h.1⟩
    have b := only (some true) ⟨by decide,h.2.1⟩
    exact Bool.false_ne_true (Option.some.inj (a.trans b.symm))

theorem sharp (kp : 0 < k) (m n : Nat) :
    Sufficient k m n ↔ n < (if m = 0 then k+4 else 2*k+m+2) := by
  constructor
  · intro s
    apply Nat.lt_of_not_ge
    intro le
    obtain ⟨S,f,x,y,L,b,h⟩ := (Before.all_lengths kp m).mpr le
    exact (distinguishes h).2 (s _ (fits b) (distinguishes h).1)
  · intro le S T b one
    by_cases z : m = 0
    · subst m; rw [if_pos rfl] at le
      exact zero_known kp b le one
    · rw [if_neg z] at le
      exact known_source kp (by omega) b le one

/-- Concrete non-vacuous detection without assuming that someone matches
the infinite pattern. Only the sample test and four-state cap are used. -/
def demo := team (hold 2) 0 3 (Template 2)

theorem demo_small : Small demo 4 := by
  intro y
  have s : demo.initial y = 0 ∨ demo.initial y = 3 := by
    unfold demo team
    simp
    exact Classical.em _
  rcases s with e|e
  · rw [e]; exact hold_size 2
  · rw [e]; exact grow (autonomous_cover (f := hold 2) (x := 3) (i := 0) (j := 1) (by decide) rfl) (by decide)

theorem demo_sample : One (Candidate none (Pass demo 2 3)) := by
  refine ⟨some false,⟨by decide,sample_of_pattern (lasts 2)⟩,?_⟩
  rintro (_|(_|_)) ⟨d,h⟩
  · exact False.elim (d rfl)
  · rfl
  · exact False.elim (h.1.2 1 (by decide) (by decide) (Or.inr (by decide : 2 < 3)))

theorem demo_identifies {Y : Type} (t : Three Y) {a b : Y} (d : a ≠ b) :
    One (Match none a b (Target demo 2)) :=
  (detect Cardinal.few_names t d (m := 3) (by decide) demo_small (by decide) none).mp demo_sample

end Eidos.Recognition
