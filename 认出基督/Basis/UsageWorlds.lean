import Basis.UsageMenu
namespace Basis.Anointed
open Transfer LastDay
set_option maxHeartbeats 6900000
set_option maxRecDepth 6600
open Appointment (Fact seven nine trial son out past)
noncomputable section
open Classical

abbrev rewrite (v : Appointment.File) (a : King → Prop)
    (u : (Appointment.world v.hearing).b.X → Prop)
    (g s o : Prop) : File :=
  ⟨⟨v.hearing.body,u⟩,a,fun _ => g,fun _ => s,fun _ => o⟩

theorem sameDate (v a u g s o b) (j) (p : j ∈ seven) :
    check b (rewrite v a u g s o) (.date j) ↔ Appointment.tells v j := by
  have d : j ∈ nine := List.mem_append.mpr (.inl p)
  simp only [seven,List.mem_cons,List.not_mem_nil,or_false] at p
  rcases p with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> exact ⟨fun h => h d,fun h _ => h⟩

theorem allLabels (w : File) (a : ∀ k, w.accepts k)
    (s : ∀ y, eligible (seat w) y → w.h.christ y) (b) : carry w b := by
  intro _ j _ u _ _
  cases j with
  | inl i => exact a i
  | inr i => exact s i u

theorem dayPrice (b xs) (h : Canon.Enough (check b) named xs) : common ⊆ xs := by
  intro i m
  obtain ⟨j,n,rfl⟩ := List.mem_map.mp m
  apply Classical.byContradiction
  intro d
  let z := fun k : Fact => k ≠ j
  let v := trial z False
  let w := rewrite v (fun _ => True) (eligible (Appointment.holds v)) True True True
  have e : Appointment.tells v = z := Appointment.response _ _ (fun p => p j rfl)
  have p : ¬Appointment.complete z := fun q => q j n rfl
  have lost : ¬named w := by
    intro grant
    have eq : son = Appointment.last z False :=
      (steady _ _ (Appointment.cutoff z False)).2 _ grant
    rw [Appointment.last,if_neg (by simp [p])] at eq
    exact (by decide : son ≠ Appointment.peer) eq
  apply lost
  apply h
  intro i g
  cases i with
  | date k =>
    by_cases r : k ∈ seven
    · apply (sameDate _ _ _ _ _ _ _ k r).mpr
      rw [e]; exact fun l => d (l ▸ g)
    · intro t
      rcases List.mem_append.mp t with t|t
      · contradiction
      simp only [List.mem_cons,List.not_mem_nil,or_false] at t
      rcases t with rfl|rfl
      · exact fun _ y => y.1
      · exact fun _ y => y.2
  | shared => exact allLabels w (fun _ => trivial) (fun _ y => y) _
  | _ => trivial

abbrev anchor := Anonymous.anchor
abbrev fixed (a : King → Prop) (g s o : Prop) :=
  rewrite anchor a (eligible (Appointment.holds anchor)) g s o

theorem enoughDates (a u g s o b) (i) (m : i ∈ seven) :
    check b (rewrite anchor a u g s o) (.date i) :=
  (sameDate _ _ _ _ _ _ _ _ m).mpr (Anonymous.notes _ m)

theorem enoughScope (v a u g s o b) (p : ∀ y, u y → eligible (Appointment.holds v) y)
    (i) (n : i ∉ seven) : check b (rewrite v a u g s o) (.date i) := by
  intro m
  rcases List.mem_append.mp m with t|t
  · contradiction
  simp only [List.mem_cons,List.not_mem_nil,or_false] at t
  rcases t with rfl|rfl
  · exact fun y e => (p y e).1
  · exact fun y e => (p y e).2

abbrev noneAssigned : File := rewrite anchor (fun _ => True) (fun _ => False) True True True

theorem rulePrice (b xs) (h : Canon.Enough (check b) named xs) : Ticket.shared ∈ xs := by
  apply Classical.byContradiction
  intro n
  apply h noneAssigned
  intro i m
  cases i with
  | date j =>
    by_cases k : j ∈ seven
    · exact enoughDates _ _ _ _ _ _ _ k
    · exact enoughScope _ _ _ _ _ _ _ (fun _ v => v.elim) j k
  | shared => exact (n m).elim
  | _ => trivial

end
end Basis.Anointed
