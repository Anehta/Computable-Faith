import Basis.ReplyGaps

namespace Basis.Replies
open Samples (Status)
set_option maxHeartbeats 8800000
set_option maxRecDepth 7600

variable (w : Inquiry)

def elsewhere := ∀ k, k ≠ Topic.messiah → w.d.convinced k → w.d.fact k

theorem lastStep (h : ∃ v, said w v) (s : sincere (x w) w.d) :
    discerns (named w) w.d ↔ named w ∧ elsewhere w := by
  obtain ⟨v,p⟩ := h
  constructor
  · intro z
    refine ⟨bySpeaker (x w) _ w.d v p s z,?_⟩
    intro k n a
    cases k with
    | messiah => exact (n rfl).elim
    | _ => exact z _ a
  rintro ⟨n,t⟩ k b
  cases k with
  | messiah => exact n
  | _ => exact t _ (by decide) b

theorem alias (h : ∃ v, said w v) (s : sincere (x w) w.d) (g : elsewhere w) :
    discerns (named w) w.d ↔ named w :=
  (lastStep w h s).trans ⟨And.left,fun t => ⟨t,g⟩⟩

def others (v : Venue) :=
  ∀ i, i ≠ Step.discerning → i ∈ route v → look w i

def limited (k : Step) := ∀ i, i ≠ k → i ∈ page → look w i

theorem trustworthy (v) (h : others w v) :
    look w .discerning ↔ named w ∧ elsewhere w := by
  have e : said w v := speech (x w) (named w) w.d v (by
    intro i m
    exact h i (by rintro rfl; cases v <;> revert m <;> decide)
      (List.mem_append_left _ m))
  exact lastStep w ⟨v,e⟩ (h .honest (by decide) (by cases v <;> decide))

theorem breakdown (k : Step) (g : k = .honest ∨ k = .discerning) (value : Prop) :
    ∃ b : Inquiry, full b ∧ (∀ v, reported b v ∧ said b v) ∧
      (named b ↔ value) ∧ limited b k ∧ ¬ look b k := by
  let p := defaults (fun i => i ≠ k)
  have no : ¬ sufficient p := by
    rintro (a|⟨_,l,r⟩)
    · exact a .word
    exact g.elim (fun t => l t.symm) (fun t => r t.symm)
  obtain ⟨u,e,s⟩ := same p value (fun d => (no d).elim)
  let b := construct p value
  have t (i : Step) : look b i ↔ i ≠ k := Iff.of_eq (congrFun e (.inr i))
  refine ⟨_,u,?_,s,fun i a _ => (t i).mpr a,fun y => (t k).mp y rfl⟩
  intro v
  have a : receives (x b) (named b) b.d (history v) := by
    intro i m
    apply (t i).mpr
    rintro rfl
    rcases g with rfl|rfl <;> cases v <;> revert m <;> decide
  exact ⟨story _ _ _ v (fun i m => a i (List.mem_append_left _ m)),speech _ _ _ v a⟩

theorem oneMistake (h : ∀ i j, ¬observe w i → ¬observe w j → i = j) :
    named w := positive w (fewer _ h)

theorem noThree : ∃ b, full b ∧ ¬named b ∧
    (∀ i, observe b i ↔ i ≠ .inl .sense ∧ i ≠ .inr (.atPlace .well .sense) ∧
      i ≠ .inr (.atPlace .court .sense)) := by
  obtain ⟨u,a,h,n⟩ := correlated .sense .sense .sense
  exact ⟨u,a,n,h⟩

theorem commonLoss (i k) (s : k ∈ shared) :
    ∃ b, full b ∧ observe b = loses i k ∧ ¬named b := by
  have n : ¬twoLaws i k := fun a => ((two i k).mp a) s
  apply Classical.byContradiction
  intro h
  exact n (fun b f t => Classical.byContradiction fun d => h ⟨b,f,t,d⟩)

end Basis.Replies
