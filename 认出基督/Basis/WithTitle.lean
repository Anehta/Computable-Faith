import Basis.Freedom
import Basis.Uniform

/-! A compatibility result, not a proof of the title.
Use the demanding license; let even the identity of a unique bearer
vary without reassigning the other tests. All facts about the
designated individual on the short list are held positive. -/
namespace Basis.Freedom
open Canon.Free Variant CloseRead
set_option maxHeartbeats 8000000
set_option maxRecDepth 6300

open Applied Named Threefold
variable (b : Bits)

abbrev story := Supplement.everyone (Casebook.embed (stage b))
abbrev body : Case := ⟨story b,fun x _ => x = J,Portfolio.demanding⟩
abbrev trial (x : Position) : Hearing := ⟨body b,fun y => y = x⟩

theorem sole (x) : uniqueName (trial b x) := ⟨x,rfl,fun _ h => h⟩
theorem onlyJ {x} (h : granted (body b) x) : x = J := by
  obtain ⟨u,l,m⟩ := h
  exact m .expected (l.1 .expected (by unfold Pair.concord; decide))

theorem rule : transfer (trial b J) := fun _ h => onlyJ b h

theorem firstSix : ∀ i ∈ Applied.six, test (story b) i := by
  intro i h
  simp only [Applied.six,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨rfl,rfl⟩
  · exact Casebook.allKeys .honor
  · intro p g
    have e : p = J := g.1
    subst p
    simp [story,Supplement.everyone,Casebook.embed,stage,Variant.model,scene]
  · rfl
  · rfl
  · trivial

theorem short : pays (see (body b)) := by
  intro i h
  rcases List.mem_append.mp h with rest | codes
  · rcases List.mem_append.mp rest with role|fact
    · obtain ⟨a,t,rfl⟩ := List.mem_map.mp role
      exact firstSix b a t
    · obtain ⟨a,_,rfl⟩ := List.mem_map.mp fact
      cases a <;> rfl
  · simp only [List.mem_cons,List.not_mem_nil,or_false] at codes
    rcases codes with rfl|rfl|rfl
    · exact Portfolio.approved.1
    · exact Portfolio.approved.2.1
    · exact Portfolio.approved.2.2

theorem bare : ∀ i ∈ bareSet, observe (trial b J) i := by
  intro i g
  rcases List.mem_cons.mp g with rfl|m
  · exact rule b
  obtain ⟨k,n,rfl⟩ := List.mem_map.mp m
  exact short b k n

theorem titleEither (x : Position) : transfer (trial b x) ↔ named (trial b x) := by
  constructor
  · exact fun h => h _ (Applied.enough _ (short b))
  · exact fun g y a => (onlyJ b a).trans g

theorem plus (g : b .t21 = true) : ∀ i, observe (trial b J) i := by
  rintro (_|i)
  · exact rule b
  by_cases m : i ∈ needed
  · exact short b i m
  cases i with
  | fact d => cases d <;> exact (m (by decide)).elim
  | role i =>
    change test (story b) i
    cases i with
    | alive => exact .inr ⟨rfl,(by decide : 1 ≤ (6:Nat)),(by decide : (6:Nat) ≠ 3),(by decide : (6:Nat) ≠ 4)⟩
    | forever => exact Casebook.allKeys .permanent
    | reign =>
      intro p t a _
      change (if 6 ≤ t ∧ (t = 6 ∨ b .t21) then some J else none) = some p at a
      change (if 6 ≤ t+1 ∧ (t+1 = 6 ∨ b .t21) then some J else none) = some p
      simp [g] at a
      exact if_pos ⟨by omega,.inr g⟩ |>.trans (congrArg some a.2)
    | order | sent | priest => trivial
    | retain => exact fun _ _ _ _ => trivial
    | _ => exact (m (by decide)).elim
  | _ => exact (m (by decide)).elim

end Basis.Freedom
