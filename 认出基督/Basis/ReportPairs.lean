import Basis.ReportDates
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

variable (xs : List Entry)

theorem oldFact (u v : Appointment.File) (e : u.hearing = v.hearing) (j) (a : j ∈ nine) :
    Appointment.tells u j ↔ Appointment.tells v j := by
  rcases u with ⟨b,h⟩
  rcases v with ⟨c,g⟩
  change b = c at e
  subst c
  cases j <;> first | exact Iff.rfl | exact absurd a (by decide)

theorem aDate (w : Archive) (h : haveAll w xs) (k) (m : Entry.time k ∈ xs) (t : k ∈ nine) :
    atDate w k := h _ m t

theorem notOnly (h : justOne xs) : guarantees xs :=
  fun w p => ((h w p) _).mpr rfl

noncomputable section
open Classical
open Appointment (trial badge response)

abbrev foil (i : Fact) (q : Prop) := trial (fun k => k ≠ i) q

theorem memo (i q) (r : Report Appointment.X) (j) (d : j ≠ i) :
    observe ⟨(foil i q).hearing,r⟩ (.time j) := by
  intro a
  apply (oldFact (publicFile ⟨(foil i q).hearing,r⟩) (foil i q) rfl j a).mpr
  unfold foil
  rw [response _ _ (fun g => (g i rfl).elim)]
  exact d

theorem stored (k q) (g : k ∈ source) (i) (d : i ≠ Entry.record k) :
    observe (defect k q) i := by
  cases i with
  | record j => exact (moveSource k g q).2.2.2 j (by rintro rfl; contradiction)
  | identify => exact fun _ e => Option.some.inj e
  | time j =>
    intro p
    cases j with
    | rise => exact JointWitness.All31.accepted .ascentRecord
    | alive => exact (show Diagram.awake JointWitness.base from .inr ⟨rfl,by decide,by decide,by decide⟩)
    | remains => exact JointWitness.accepted .permanent
    | honor => exact JointWitness.All31.accepted .honor
    | enter => exact JointWitness.All31.accepted .installation
    | retain => exact JointWitness.All31.accepted .succession
    | david => exact @decide_eq_true True (Classical.propDecidable True) trivial
    | king => exact fun _ y => (show _ = son from y.1).symm ▸ UseTogether.located.1.1
    | later => exact fun _ y => (show _ = son from y.1).symm ▸ UseTogether.located.1.2
    | _ => exact absurd p (by decide)

theorem mustSource (h : guarantees xs) : words ⊆ xs := by
  intro i a
  obtain ⟨k,m,rfl⟩ := List.mem_map.mp a
  apply Classical.byContradiction
  intro n
  exact (moveSource _ m False).1.mp (h _ (fun j p => stored k False m j
    (by rintro rfl; exact n p)))

theorem across (j) (a : j ∈ nine) (k) (b : k ∈ names) :
    ∃ w, ¬named w ∧ ∀ i, i ≠ Entry.time j → i ≠ Entry.record k → observe w i := by
  let z := fun t : Fact => t ≠ j
  have yes : ∃ y, badge z False y := (Appointment.someName z False).mpr (by
    intro c u d
    rcases List.mem_append.mp a with p|p
    · exact c j p rfl
    simp only [List.mem_cons,List.not_mem_nil,or_false] at p
    rcases p with rfl|rfl
    · exact u rfl
    exact d rfl)
  obtain ⟨y,g⟩ := yes
  let m := badge z False
  let r := exampleAt son m y k
  have no : ¬m son := (Appointment.positive z False).mp
  refine ⟨⟨(foil j False).hearing,r⟩,no,?_⟩
  intro i d s
  cases i with
  | record l => exact controls son m y k (.inl g) (.inr b) l (by rintro rfl; contradiction)
  | time l => exact memo j _ r l (by rintro rfl; contradiction)
  | identify => exact fun _ e => Option.some.inj e

theorem useBoth (h : guarantees xs) :
    people ⊆ xs ∨ dates ⊆ xs ∧ rules ⊆ xs := by
  by_cases p : people ⊆ xs
  · exact .inl p
  right
  have g : ∃ k, k ∈ names ∧ Entry.record k ∉ xs := by
    apply Classical.byContradiction
    intro n
    apply p
    intro i a
    obtain ⟨k,m,rfl⟩ := List.mem_map.mp a
    exact Classical.byContradiction (fun d => n ⟨k,m,d⟩)
  obtain ⟨k,m,d⟩ := g
  have l (j) (t : j ∈ nine) : Entry.time j ∈ xs := by
    apply Classical.byContradiction
    intro n
    obtain ⟨w,u,c⟩ := across j t k m
    exact u (h w (fun i y => c i (by rintro rfl; exact n y) (by rintro rfl; exact d y)))
  constructor
  · intro i a
    obtain ⟨j,v,rfl⟩ := List.mem_map.mp a
    exact l j (List.mem_append.mpr (.inl v))
  · intro i a
    obtain ⟨j,v,rfl⟩ := List.mem_map.mp a
    exact l j (List.mem_append.mpr (.inr v))

theorem combinations : guarantees xs ↔ withName ⊆ xs ∨ byOffice ⊆ xs := by
  constructor
  · intro h
    have t := mustSource xs h
    rcases useBoth xs h with g|⟨g,c⟩
    · exact .inl (List.append_subset.mpr ⟨t,g⟩)
    · exact .inr (List.append_subset.mpr ⟨List.append_subset.mpr ⟨t,g⟩,c⟩)
  · rintro (s|s) w h
    · exact person w (fun _ m => h _ (s m))
    exact (office w (fun _ m => h _ (s m)) _).mpr rfl

theorem constraints (h : justOne xs) : rules ⊆ xs := by
  intro i p
  obtain ⟨j,g,rfl⟩ := List.mem_map.mp p
  apply Classical.byContradiction
  intro n
  let z := fun k : Fact => k ≠ j
  let r := ideal son (badge z True)
  have t : sole ⟨(foil j True).hearing,r⟩ := by
    apply h
    intro i m
    cases i with
    | time l => exact memo j _ r l (by rintro rfl; exact n m)
    | record k => exact idealAt son (badge z True) ((Appointment.positive z _).mpr trivial) _
    | identify => exact fun _ e => Option.some.inj e
  simp only [restrictions,List.mem_cons,List.not_mem_nil,or_false] at g
  rcases g with rfl|rfl
  · exact (by decide : out ≠ son) ((t out).mp (.inr (.inr ⟨rfl,fun u => u rfl⟩)))
  · exact (by decide : past ≠ son) ((t past).mp (.inr (.inl ⟨rfl,fun u => u rfl⟩)))

end
end Basis.Bethlehem
