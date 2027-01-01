import Basis.ChangeHistory
namespace Basis.UseTogether
open Anointed LastDay
open Appointment (Fact seven son out past peer)
set_option maxHeartbeats 10000000
set_option maxRecDepth 7400
variable {R : Type} (pay : Judge R) (goal : Setting → Prop) (basic : List R)
variable (c : foreground pay goal basic) (b u : Bool) (xs : List (Bill R))

def first : Bill R → Option R
  | .inl i => some i
  | .inr _ => none
def second : Bill R → Option Ticket
  | .inl _ => none
  | .inr i => some i

theorem holds (w : File) (p : wanted u w) : named w := by
  cases u
  · exact p
  · exact (p _).mpr rfl

include c
theorem left (h : price pay goal b u xs) : basic.map (Sum.inl (β := Ticket)) ⊆ xs := by
  have d : Canon.Enough pay goal (xs.filterMap first) := by
    intro v a
    apply (h (ready (Casebook.embed v)) (fun _ _ e => e) _).1
    intro i m
    cases i with
    | inl j => exact a j (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
    | inr j => exact takesAll b (Casebook.embed v) rfl j
  intro i g
  obtain ⟨k,n,rfl⟩ := List.mem_map.mp g
  obtain ⟨r,a,p⟩ := List.mem_filterMap.mp ((c.1 _).mp d n)
  cases r with
  | inl l =>
    obtain rfl := Option.some.inj p
    exact a
  | inr => contradiction

theorem rights (h : price pay goal b u xs) : ∃ k, ∀ j ∈ basis b k, Sum.inr j ∈ xs := by
  have d : Canon.Enough (check b) named (common ++ xs.filterMap second) := by
    intro w g
    have q := (sure b w (fun _ m => g _ (List.mem_append.mpr (.inl m)))).1
    have a : wanted u (swap w) := by
      apply (h _ (fun _ _ e => Option.some.inj e) _).2
      intro i m
      cases i with
      | inl j => exact c.2.2.2 j
      | inr j => exact retained w q b j (g _ (List.mem_append.mpr (.inr (List.mem_filterMap.mpr ⟨_,m,rfl⟩))))
    exact (holds u (swap w) a).2
  obtain ⟨k,s⟩ := (criterion b _).mp d
  refine ⟨k,?_⟩
  intro j a
  have n : j ∉ common := by
    intro m
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp m
    cases k <;> cases b <;> simp [basis] at a
  have f := (List.mem_append.mp (s (List.mem_append.mpr (.inr a)))).resolve_left n
  obtain ⟨r,m,p⟩ := List.mem_filterMap.mp f
  cases r with
  | inr l =>
    obtain rfl := Option.some.inj p
    exact m
  | inl => contradiction

theorem david (h : price pay goal b u xs) : Sum.inr (.date .david) ∈ xs := by
  apply Classical.byContradiction
  intro n
  apply elsewhere
  apply holds u
  apply (h _ (fun _ _ e => Option.some.inj e) _).2
  intro i m
  cases i with
  | inl j => exact c.2.2.2 j
  | inr j =>
    intro g
    cases j with
    | date l =>
      intro a
      rcases outDay l g with rfl|rfl|rfl
      · exact (n m).elim
      · exact fun _ t => t.1
      · exact fun _ t => t.2
    | shared =>
      exact allLabels (ready (stable False)) (fun _ => trivial) (fun _ t => t) _
    | _ => trivial

end Basis.UseTogether
