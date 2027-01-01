import Basis.ThreeAccounts

namespace Basis.Replies
open Samples (Status onPage spoke)
open Canon.Existence
set_option maxHeartbeats 9600000
set_option maxRecDepth 8700
noncomputable section
open Classical

def defaults (p : Status) : Pattern := Sum.elim (fun _ => False) p

theorem narrativePolicy (v : Venue) (use : Pattern → Prop) :
    (∀ w, full w → use (observe w) → reported w v) ↔
    ∀ p, use p → onPage (right p) v := by
  constructor
  · intro h p u
    obtain ⟨f,e,_⟩ := same p True (fun _ => trivial)
    exact (Samples.readingAt _ _).mp (h _ f (e.symm ▸ u))
  intro h w _ u
  exact story (x w) (named w) w.d v ((fromText _ _).mpr (h _ u))

theorem historyPolicy (v : Venue) (use : Pattern → Prop) :
    (∀ w, full w → use (observe w) → said w v) ↔
    ∀ p, use p → spoke (right p) v := by
  constructor
  · intro h p u
    obtain ⟨f,e,_⟩ := same p True (fun _ => trivial)
    exact (Samples.wordAt _ _).mp (h _ f (e.symm ▸ u))
  intro h w _ u
  exact speech (x w) (named w) w.d v ((fromSpeech _ _).mpr (h _ u))

theorem atLeastOnce (use : Pattern → Prop) :
    (∀ w, full w → use (observe w) → ∃ v, said w v) ↔
    ∀ p, use p → ∃ v, spoke (right p) v := by
  constructor
  · intro h p u
    obtain ⟨f,e,_⟩ := same p True (fun _ => trivial)
    obtain ⟨v,t⟩ := h _ f (e.symm ▸ u)
    exact ⟨v,(Samples.wordAt _ _).mp t⟩
  intro h w _ u
  obtain ⟨v,t⟩ := h _ u
  exact ⟨v,speech (x w) (named w) w.d v ((fromSpeech _ _).mpr t)⟩

theorem readCost (v xs) :
    Canon.Enough look (fun w => reported w v) xs ↔ reading v ⊆ xs := by
  constructor
  · intro h
    obtain ⟨_,e,_⟩ := same (defaults (fun i => i ∈ xs)) True (fun _ => trivial)
    have a := h _ (fun k m => Eq.mpr (congrFun e (.inr k)) m)
    exact (fromText (fun i => i ∈ xs) v).mpr ((Samples.readingAt _ _).mp a)
  exact fun g w s => story (x w) (named w) w.d v (fun _ m => s _ (g m))

theorem saidCost (v xs) :
    Canon.Enough look (fun w => said w v) xs ↔ history v ⊆ xs := by
  constructor
  · intro h
    obtain ⟨_,e,_⟩ := same (defaults (fun i => i ∈ xs)) True (fun _ => trivial)
    have a := h _ (fun k m => Eq.mpr (congrFun e (.inr k)) m)
    exact (fromSpeech (fun i => i ∈ xs) v).mpr ((Samples.wordAt _ _).mp a)
  exact fun g w s => speech (x w) (named w) w.d v (fun _ m => s _ (g m))

theorem personCost (xs) :
    Canon.Enough look named xs ↔ ∃ v, route v ⊆ xs := by
  constructor
  · intro h
    let p := defaults (fun i => i ∈ xs)
    obtain ⟨f,e,u⟩ := same p (sufficient p) id
    rcases u.mp (h _ (fun k m => Eq.mpr (congrFun e (.inr k)) m)) with a|a
    · exact False.elim (a .word)
    exact (either _).mp a
  rintro ⟨v,g⟩ w s
  exact result (x w) (named w) w.d v (fun _ m => s _ (g m))

def child := Bethlehem.direct.map (Sum.inl (β := Step))
def self (v) := (route v).map (Sum.inr (α := Bethlehem.Test))
def pool := child ++ page.map (Sum.inr (α := Bethlehem.Test))

theorem membership (p : Pattern) :
    sufficient p ↔ (∀ i ∈ child, p i) ∨ ∃ v, ∀ i ∈ self v, p i := by
  have a : direct p ↔ (∀ i ∈ child, p i) := by
    simp only [child,List.forall_mem_map]
    exact ⟨fun s k _ => s k,fun s k => s k (Bethlehem.shape.2.2.2.2 _)⟩
  simp only [sufficient,a,either,self,List.forall_mem_map]

theorem choice (xs : List Input) :
    Canon.Enough observe named xs ↔ child ⊆ xs ∨ ∃ v, self v ⊆ xs := by
  constructor
  · intro h
    let p := fun i => i ∈ xs
    obtain ⟨_,e,u⟩ := same p (sufficient p) id
    exact (membership p).mp (u.mp (h _ (fun k m => Eq.mpr (congrFun e k) m)))
  intro d w a
  apply positive w
  apply (membership _).mpr
  exact d.imp (fun l i h => a i (l h)) (fun ⟨v,g⟩ => ⟨v,fun i h => a i (g h)⟩)

theorem lengths (v) :
    child.length = 12 ∧ child.Nodup ∧ (self v).length = 11 ∧ (self v).Nodup ∧
    pool.length = 31 ∧ pool.Nodup := by cases v <;> decide

theorem minimumRaw (xs) (h : Canon.Enough observe named xs) :
    11 ≤ xs.length ∧ (xs.length ≤ 11 → ∃ v, xs.Perm (self v)) := by
  rcases (choice xs).mp h with s|⟨v,s⟩
  · have d := (Canon.compare (lengths .well).2.1 s).1
    rw [(lengths .well).1] at d
    constructor
    · omega
    intro n; omega
  have d := Canon.compare (lengths v).2.2.2.1 s
  rw [(lengths v).2.2.1] at d
  exact ⟨d.1,fun n => ⟨v,d.2 n⟩⟩

theorem count (v) :
    Canon.Enough (law observe) (actual named) (includeA0 (self v)) ∧
    (includeA0 (self v)).length = 12 ∧
    ∀ xs, Canon.Enough (law observe) (actual named) xs → 12 ≤ xs.length := by
  have a := minimum ((choice (self v)).mpr (.inr ⟨v,fun _ e => e⟩)) (fun xs h => by
    rw [(lengths v).2.2.1]; exact (minimumRaw xs h).1)
  rw [(lengths v).2.2.1] at a
  exact a

end
end Basis.Replies
