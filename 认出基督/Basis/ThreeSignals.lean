import Basis.EvidenceWeight
namespace Basis.Weight
set_option maxHeartbeats 8400000
set_option maxRecDepth 7800
open Replies
open Outcomes.Pair (eight)
noncomputable section

/- The three columns are the two reported self-attributions taken
through the nine historical checks each, and the notification through
eight. Belief in their truth, or a link from an authority, is absent.
This table deliberately goes beyond the evidence of text alone. -/
def first (w : Inquiry) (v : Venue) := ∀ i ∈ history v, observe w (.inr i)
def notice (w : Inquiry) := ∀ i ∈ eight, observe w (.inl i)
def stage (w : Inquiry) := Independence.history w ∧
    (∀ v, ∀ i ∈ reading v, observe w (.inr i)) ∧
    (∀ i ∈ Bethlehem.wordAndName, observe w (.inl i)) ∧
    observe w (.inl .sense) ∧ ¬observe w (.inl .commission) ∧
    ¬observe w (.inl .knowledge) ∧ ¬observe w (.inr .discerning)

def content (w) (q) (a b c : Bool) := stage w ∧ (named w ↔ q) ∧
  (first w .well ↔ a = true) ∧ (first w .court ↔ b = true) ∧ (notice w ↔ c = true)
def answer (a b c : Bool) : Pattern
  | .inl .event => c = true
  | .inl i => i ∈ eight
  | .inr (.atPlace .well .event) => a = true
  | .inr (.atPlace .court .event) => b = true
  | .inr i => i ∈ history .well ∨ i ∈ history .court

def sample (q a b c) := construct (answer a b c) q

theorem recorded (q) (a b c) : content (sample q a b c) q a b c := by
  have n : ¬sufficient (answer a b c) := by
    rintro (g|⟨_,_,h⟩)
    · exact absurd (g .commission) (by decide : Bethlehem.Test.commission ∉ eight)
    exact absurd h (by decide : ¬(Step.discerning ∈ history .well ∨ Step.discerning ∈ history .court))
  obtain ⟨f,e,g⟩ := Independence.arbitrary _ q (fun h => (n h).elim)
  unfold content stage first notice sample
  refine ⟨⟨f,?_,?_,?_,?_,?_,?_⟩,g,?_,?_,?_⟩
  all_goals rw [e]
  · intro v; cases v <;> simp [reading,writing,answer,history]
  all_goals simp [history,reading,writing,later,eight,Bethlehem.wordAndName,Bethlehem.names,answer]

theorem reports (w) (h : first w .well) (k : first w .court) (l : notice w) :
    said w .well ∧ said w .court ∧ Outcomes.Pair.transmitted w := by
  refine ⟨speech _ _ _ _ h,speech _ _ _ _ k,?_⟩
  apply (Outcomes.Pair.voiced w .well _).2
  intro i m
  rcases List.mem_append.mp m with y|y
  · obtain ⟨j,z,rfl⟩ := List.mem_map.mp y
    exact l j z
  obtain ⟨j,z,rfl⟩ := List.mem_map.mp y
  exact h j z

def exhibits (q : Prop) (n a b c t : Nat) := ∃ (r s z : Column) (files : Nat → Inquiry),
  number r n = a ∧ number s n = b ∧ number z n = c ∧
  number (together [r,s,z]) n = t ∧
  ∀ i, i < n → content (files i) q (r i) (s i) (z i)

theorem witness (q n a b c t) :
    exhibits q n a b c t ↔ attainable n [a,b,c] t := by
  constructor
  · rintro ⟨p,r,s,_,rfl,rfl,rfl,u,_⟩
    exact ⟨[p,r,s],rfl,u⟩
  rintro ⟨l,h,t⟩
  rcases l with _|⟨r,_|⟨s,_|⟨u,_|⟨v,l⟩⟩⟩⟩ <;> simp [counts] at h
  exact ⟨r,s,u,fun i => sample q (r i) (s i) (u i),h.1,h.2.1,h.2.2,
    t,fun _ _ => recorded _ _ _ _⟩

theorem limits (q : Prop) {n a b c : Nat} (ha : a ≤ n) (hb : b ≤ n) (hc : c ≤ n) (t) :
    exhibits q n a b c t ↔ a + b + c - 2*n ≤ t ∧ t ≤ min a (min b c) := by
  have p : valid n [a,b,c] := by simp [valid,ha,hb,hc]
  rw [witness,sharp n _ p]
  simp only [least,most]
  omega

end
end Basis.Weight
