import Basis.UnseenTest
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400
namespace Pair

def fragmentOnly : Pattern := Sum.elim (fun i => i ∈ eight)
    (fun j => j ∈ history .well ∨ j ∈ history .court)
def stable (w : Inquiry) := (∀ k, Rooted.check (reg w) k) ∧ (∀ k, Role.check (reg w) k) ∧
  full w ∧ unmixed w ∧ (∀ v, offered w v) ∧ observe w = fragmentOnly

theorem control (q) : stable (construct fragmentOnly q) ∧
    (named (construct fragmentOnly q) ↔ q) := by
  have n : ¬sufficient fragmentOnly := by
    rintro (d|⟨_,h,_⟩)
    · exact absurd (d .commission) (by decide : Bethlehem.Test.commission ∉ eight)
    exact absurd h (by decide : ¬(Step.honest ∈ history .well ∨ Step.honest ∈ history .court))
  obtain ⟨f,a,b⟩ := Replies.same fragmentOnly q (fun t => (n t).elim)
  refine ⟨⟨Rooted.anchor,Role.every,f,fun _ _ e => Option.some.inj e,?_,a⟩,b⟩
  intro v i m
  rw [a]
  rcases List.mem_append.mp m with b|b
  · obtain ⟨j,g,rfl⟩ := List.mem_map.mp b
    exact g
  obtain ⟨j,g,rfl⟩ := List.mem_map.mp b
  cases v with
  | well => exact .inl g
  | court => exact .inr g

theorem unused (w) (h : stable w) :
    ¬observe w (.inl .commission) ∧ ¬observe w (.inl .delivery) ∧
    ¬observe w (.inl .honest) ∧ ¬observe w (.inl .knowledge) ∧
    ¬observe w (.inr .honest) ∧ ¬observe w (.inr .discerning) := by
  rw [h.2.2.2.2.2]
  unfold fragmentOnly
  simp only [Sum.elim_inr,Sum.elim_inl]
  decide

variable {G : Type} (tag : Cell → G) (w : Inquiry) (v : Venue)
  (r : Record) (call : w.a.r.Speech → Sight.Person w → Prop)
  (found : Sight.Person w → Prop)

theorem sourceTest (p : offered w v) (e : tested r .peter) (u : visible w call found) :
    fits order tag (record w v r call found) 1 ↔ (disjoint tag → named w) := by
  rw [actual w v r call found p e u,outcome]

theorem bothPossible (v) (q : Prop) :
    (∃ w, stable w ∧
      fits order tag (record w v exampleDays (fun _ _ => True) (fun _ => True)) 1 ∧
      (named w ↔ q)) ↔ (disjoint tag → q) := by
  constructor
  · rintro ⟨z,h,b,j⟩ d
    exact j.mp ((sourceTest _ _ _ _ _ _ (h.2.2.2.2.1 v)
      (realised _) ⟨trivial,trivial⟩).mp b d)
  intro g
  obtain ⟨h,e⟩ := control q
  refine ⟨_,h,?_,e⟩
  exact (sourceTest _ _ _ _ _ _ (h.2.2.2.2.1 v)
    (realised _) ⟨trivial,trivial⟩).mpr (fun l => e.mpr (g l))

theorem joined (p : offered w v) (e : tested r .peter) (u : visible w call found)
    (b : List G) (f : Cell → Prop) (l : b.length ≤ 1)
    (c : increasing order f) (m : matchAt tag (record w v r call found) f b)
    (n : disjoint tag) : Named.named w.a.h :=
  (sourceTest _ _ _ _ _ _ p e u).mp ⟨b,f,l,c,m⟩ n

end Pair
end Basis.Outcomes
