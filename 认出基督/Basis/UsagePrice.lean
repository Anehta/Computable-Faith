import Basis.AfterExamples
namespace Basis.Anointed
open Transfer LastDay
set_option maxHeartbeats 6900000
set_option maxRecDepth 6600
open Canon.Existence

theorem available (b) : ∃ w, (∀ i, check b w i) ∧ sole w := by
  let w := fixed (fun _ => True) True True True
  refine ⟨w,?_,fixedSole _ _ _ _⟩
  intro i
  cases i with
  | date => exact fixedDays _ _ _ _ _ _
  | shared => exact allLabels w (fun _ => trivial) (fun _ h => h) b
  | _ => trivial

theorem lower (b xs) (h : Canon.Enough (check b) named xs) :
    10 ≤ xs.length ∧ (xs.length ≤ 10 → xs.Perm (route b .cyrus)) := by
  obtain ⟨k,m⟩ := (criterion _ _).mp h
  have a := Canon.compare (lengths b k).2.1 m
  have d := (lengths b k).1
  cases k <;> cases b <;> first | exact a | (simp at d; omega)

theorem more (b xs) (h : Canon.Enough (check b) sole xs) :
    12 ≤ xs.length ∧ (xs.length ≤ 12 → xs.Perm (uniqueRoute b .cyrus)) := by
  obtain ⟨k,m⟩ := (uniquely _ _).mp h
  have a := Canon.compare (lengths b k).2.2.2.1 m
  have d := (lengths b k).1
  have z := (lengths b k).2.2.1
  cases k <;> cases b <;> first | exact a | (simp at d; omega)

theorem cheapest (b) :
    Canon.Enough (law (check b)) (actual named) (includeA0 (route b .cyrus)) ∧
    (includeA0 (route b .cyrus)).length = 11 ∧
    ∀ xs, Canon.Enough (law (check b)) (actual named) xs → 11 ≤ xs.length := by
  have t := Canon.Existence.minimum (possible b .cyrus) (fun xs h => (lower b xs h).1)
  exact t

theorem cheapestUnique (b) :
    Canon.Enough (law (check b)) (actual sole) (includeA0 (uniqueRoute b .cyrus)) ∧
    (includeA0 (uniqueRoute b .cyrus)).length = 13 ∧
    ∀ xs, Canon.Enough (law (check b)) (actual sole) xs → 13 ≤ xs.length := by
  have t := Canon.Existence.minimum (certifies b .cyrus) (fun xs h => (more b xs h).1)
  exact t

theorem sameWords (b xs) (g : Ticket.use .cyrus ∉ xs) :
    (Canon.Enough (check b) named xs ↔ route b .saul ⊆ xs ∨ route b .david ⊆ xs) ∧
    (Canon.Enough (check b) sole xs ↔ uniqueRoute b .saul ⊆ xs ∨ uniqueRoute b .david ⊆ xs) := by
  have e : Ticket.use .cyrus ∈ route b .cyrus := by simp [route,basis]
  have n : ¬route b .cyrus ⊆ xs := fun h => g (h e)
  have a : ¬uniqueRoute b .cyrus ⊆ xs := fun h => g (h (List.mem_append.mpr (.inl e)))
  rw [criterion,uniquely]
  constructor
  · constructor
    · rintro ⟨k,t⟩
      cases k <;> first | exact .inl t | exact .inr t | contradiction
    · rintro (h|h)
      · exact ⟨.saul,h⟩
      · exact ⟨.david,h⟩
  · constructor
    · rintro ⟨k,t⟩
      cases k <;> first | exact .inl t | exact .inr t | contradiction
    · rintro (h|h)
      · exact ⟨.saul,h⟩
      · exact ⟨.david,h⟩

theorem sameWordsCost (b xs) (g : Ticket.use .cyrus ∉ xs) :
    (Canon.Enough (check b) named xs → (if b then 12 else 11) ≤ xs.length) ∧
    (Canon.Enough (check b) sole xs → (if b then 14 else 13) ≤ xs.length) := by
  constructor
  · intro h
    rcases (sameWords b xs g).1.mp h with r|r <;> cases b
    all_goals exact (Canon.compare (lengths _ _).2.1 r).1
  · intro h
    rcases (sameWords b xs g).2.mp h with r|r <;> cases b
    all_goals exact (Canon.compare (lengths _ _).2.2.2.1 r).1

end Basis.Anointed
