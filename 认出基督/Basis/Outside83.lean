import Basis.Exchange83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant
noncomputable section
open Classical

variable (s : Key → Prop)
theorem forwardOld : Transport.parent (sample s) ↔ s .earlier := by
  constructor
  · intro a
    apply Classical.byContradiction
    intro n
    have no : i2 ≠ i2 := Walk.transport (P := fun x => x ≠ i2) (a i2)
      (by decide : i0 ≠ i2) (fun _ _ _ e => by
        rcases e.1 with ⟨_,z⟩|⟨_,z⟩|⟨_,_,z⟩
        · exact z.symm ▸ (by decide : i0 ≠ i2)
        · exact z.symm ▸ (by decide : i1 ≠ i2)
        exact (n z).elim)
    exact no rfl
  · intro e j
    rcases j with _|(_|_)
    · exact .stay
    · exact .step .stay ⟨.inr (.inl ⟨rfl,rfl⟩),fun _ => (by decide : i0 ≠ i2)⟩
    · exact .step .stay ⟨.inr (.inr ⟨rfl,rfl,e⟩),fun _ => (by decide : i0 ≠ i2)⟩

theorem switches (k) (m : k ∈ modified) : DirectText.check (sample s) k ↔ s k := by
  simp only [modified,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact forwardOld s
  · constructor
    · intro h
      have p := h true F trivial
      exact (p.resolve_left (by decide : F ≠ J)).resolve_left (by decide : true ≠ false)
    exact fun h _ _ _ => .inr (.inr h)
  · constructor
    · intro h
      rcases h none (.inr rfl) with g|⟨_,a⟩|⟨g,_⟩
      · contradiction
      · exact a
      · contradiction
    intro h p u
    exact u.imp id (fun g => .inl ⟨g,h⟩)
  · constructor
    · intro h
      apply Classical.byContradiction
      intro n
      obtain ⟨t,r|⟨r,_⟩⟩ := h F (.inr (.inr ⟨rfl,n⟩)) <;> contradiction
    rintro h p (g|⟨z,_⟩|⟨_,d⟩)
    · exact ⟨1,.inr ⟨Option.some.inj g,by decide⟩⟩
    · contradiction
    exact (d h).elim
  · exact ⟨fun h => (h i0 rfl).resolve_left (by decide : i0 ≠ i1),fun h _ _ => .inr h⟩
  · change (6:Nat) ≤ (if s .arrive then 9 else 1) ↔ _
    by_cases p : s .arrive <;> simp [p]
  · exact ⟨fun h => h.resolve_left (by decide : i0 ≠ i2),fun h => .inr h⟩
  · exact ⟨fun h => h.resolve_left (by decide : i0 ≠ i1),fun h => .inr h⟩

theorem kingOld : DirectText.check (sample s) .jurisdiction ↔ s .arrive ∨ s .jurisdiction := by
  have read : (sample s).a.throne (sample s).a.coming =
      (if s .arrive ∨ s .jurisdiction then some J else some F) := by
    by_cases a : s .arrive <;> by_cases c : s .jurisdiction <;> simp [sample,a,c]
  by_cases h : s .arrive ∨ s .jurisdiction
  · rw [if_pos h] at read
    exact iff_of_true (fun _ b _ _ => .inl ⟨(Option.some.inj (read.symm.trans b)).symm,rfl⟩) h
  rw [if_neg h] at read
  refine iff_of_false ?_ h
  intro t
  exact (t F read i0 (.inl (by decide : i0 ≠ i1))).elim
    (fun a => absurd a.1 (by decide : F ≠ J)) (fun a => a.2)

abbrev rank (i : Agent) := if i = i2 then 0 else if i = i0 then 1 else 2

theorem strictOrder : (∀ i j, (sample s).a.sends i j → rank i < rank j) ↔ ¬s .earlier := by
  constructor
  · exact fun h n => absurd (h i0 i2 (.inr (.inr ⟨rfl,rfl,n⟩))) (by decide)
  rintro n i j (⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨_,_,t⟩)
  · decide
  · decide
  exact (n t).elim

end
end Basis.Rooted
