import Basis.UsageWorlds
namespace Basis.Anointed
open Transfer LastDay
set_option maxHeartbeats 6900000
set_option maxRecDepth 6600
open Appointment (Fact seven nine son out past)
noncomputable section
open Classical

variable (b : Bool) (xs : List Ticket)
abbrev samples (k : King) := Ticket.use k ∈ xs
abbrev background := fixed (samples xs) (Ticket.grant ∈ xs) (Ticket.spirit ∈ xs) (Ticket.oil ∈ xs)
def key (a : Profile Sign) := ∃ i, samples xs i ∧ incl (readAt b i) a
abbrev low := rewrite anchor
  (fun k => key b xs (readAt b k))
  (fun y => eligible (Appointment.holds anchor) y ∧ key b xs (marks (background xs) b (.inr y)))
  (Ticket.grant ∈ xs) (Ticket.spirit ∈ xs) (Ticket.oil ∈ xs)

theorem lowest (i : Point (low b xs)) (n : scope (low b xs) i) :
    label (low b xs) i ↔ key b xs (marks (low b xs) b i) := by
  cases i with
  | inl => exact Iff.rfl
  | inr => exact ⟨fun h => h.2,fun h => ⟨n,h⟩⟩

theorem kept : ∀ i ∈ xs, check b (low b xs) i := by
  intro i m
  cases i with
  | date j =>
    by_cases k : j ∈ seven
    · exact enoughDates _ _ _ _ _ _ _ k
    · exact enoughScope _ _ _ _ _ _ _ (fun _ y => y.1) _ k
  | use j => exact ⟨j,m,reflexive _⟩
  | grant => exact m
  | spirit => exact m
  | oil => exact m
  | shared =>
    intro i j p q h d
    obtain ⟨r,t,u⟩ := (lowest _ _ _ p).mp h
    exact (lowest _ _ _ q).mpr ⟨r,t,extend u d⟩

theorem criterion : Canon.Enough (check b) named xs ↔ ∃ k, route b k ⊆ xs := by
  constructor
  · intro g
    have h := g _ (kept b xs)
    have r : qualified (background xs) := (Appointment.candidate _ Anonymous.notes).1
    have t := (threshold _ b r).mp ((known _ _ _).mpr h.2)
    obtain ⟨k,a⟩ := (advised b xs).mpr ⟨rulePrice b xs g,t⟩
    exact ⟨k,(split b k xs).mpr ⟨dayPrice _ _ g,a⟩⟩
  · rintro ⟨k,s⟩ w h
    exact possible b k w (fun _ m => h _ (s m))

abbrev withRival (i : Fact) : File := rewrite anchor (fun _ => True)
  (fun y => y = son ∨ y = if i = .king then out else past) True True True

theorem notUnique (i) : ¬sole (withRival i) := by
  intro h
  have p := (h _).mp (.inr rfl)
  split at p
  · exact (by decide : out ≠ son) p
  · exact (by decide : past ≠ son) p

theorem still (i) (u : i = Fact.king ∨ i = Fact.later) (j : Ticket)
    (n : j ≠ .date i) : check b (withRival i) j := by
  have c : only (Appointment.holds anchor) son := Appointment.candidate _ Anonymous.notes
  cases j with
  | date k =>
    by_cases d : k ∈ seven
    · exact enoughDates _ _ _ _ _ _ _ d
    · intro e
      have a := (List.mem_append.mp e).resolve_left d
      simp only [List.mem_cons,List.not_mem_nil,or_false] at a
      rcases u with rfl|rfl <;> rcases a with rfl|rfl
      · contradiction
      · rintro _ (rfl|rfl)
        · exact c.1.2
        · exact Appointment.otherDay _ _
      · rintro _ (rfl|rfl)
        · exact c.1.1
        · exact Appointment.previous _ _
      · contradiction
  | shared => exact allLabels (withRival i) (fun _ => trivial) (fun y h => .inl (c.2 y h)) _
  | _ => trivial

theorem uniquely : Canon.Enough (check b) sole xs ↔ ∃ k, uniqueRoute b k ⊆ xs := by
  constructor
  · intro h
    obtain ⟨k,s⟩ := (criterion b xs).mp (fun w g => (h w g _).mpr rfl)
    refine ⟨k,List.append_subset.mpr ⟨s,?_⟩⟩
    have required (i) (e : i = Fact.king ∨ i = Fact.later) : Ticket.date i ∈ xs := by
      apply Classical.byContradiction
      intro n
      exact notUnique i (h _ (fun j m => still b i e j (by rintro rfl; exact n m)))
    intro i g
    simp only [extra,List.mem_cons,List.not_mem_nil,or_false] at g
    rcases g with rfl|rfl
    · exact required _ (.inl rfl)
    · exact required _ (.inr rfl)
  · rintro ⟨k,s⟩ w h
    exact certifies b k w (fun _ m => h _ (s m))

end
end Basis.Anointed
