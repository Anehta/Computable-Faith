import Basis.UsageLower
namespace Basis.UseTogether
open Anointed LastDay
open Appointment (Fact seven son out past peer)
set_option maxHeartbeats 10000000
set_option maxRecDepth 7400
noncomputable section
open Classical

abbrev secondName (j : Fact) := rewrite standard (fun _ => True)
  (fun y => y = son ∨ y = if j = .king then out else past) True True True

theorem alternative (b j) (s : j = Fact.king ∨ j = .later) :
    ¬sole (secondName j) ∧ ∀ i, i ≠ Ticket.date j → asks b (secondName j) i := by
  refine ⟨Anointed.notUnique j,?_⟩
  intro i n g
  cases i with
  | date k =>
    intro h
    have d : Seven.link (stable True) .oath := @decide_eq_true True (Classical.propDecidable True) trivial
    rcases outDay k g with rfl|rfl|rfl
    · exact d
    · rcases s with rfl|rfl
      · contradiction
      · rintro _ (rfl|rfl)
        · exact located.1.1
        · exact JointWitness.prior _ _
    · rcases s with rfl|rfl
      · rintro _ (rfl|rfl)
        · exact located.1.2
        · exact fun t z => (JointWitness.excluded (fun _ => True) True ⟨t,z⟩).elim
      · contradiction
  | shared =>
    exact allLabels (secondName j) (fun _ => trivial) (fun _ q => .inl (located.2 _ q)) _
  | _ => trivial

variable {R : Type} (pay : Judge R) (goal : Setting → Prop) (basic : List R)
variable (c : foreground pay goal basic) (b u : Bool) (xs : List (Bill R))
include c
theorem exclusions (h : price pay goal b true xs) :
    ∀ i ∈ extra, Sum.inr i ∈ xs := by
  have d (j) (s : j = Fact.king ∨ j = .later) : Sum.inr (.date j) ∈ xs := by
    apply Classical.byContradiction
    intro n
    apply (alternative b j s).1
    apply (h _ (fun _ _ e => Option.some.inj e) _).2
    intro i m
    cases i with
    | inl l => exact c.2.2.2 l
    | inr l => exact (alternative b j s).2 l (by rintro rfl; exact n m)
  intro i m
  simp only [extra,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact d _ (.inl rfl)
  · exact d _ (.inr rfl)

theorem exact : price pay goal b u xs ↔ ∃ k, list basic b u k ⊆ xs := by
  constructor
  · intro h
    obtain ⟨k,d⟩ := rights pay goal basic c b u xs h
    refine ⟨k,List.append_subset.mpr ⟨left pay goal basic c b u xs h,?_⟩⟩
    intro i m
    obtain ⟨j,a,rfl⟩ := List.mem_map.mp m
    rcases List.mem_cons.mp a with a|a
    · subst j; exact david pay goal basic c b u xs h
    rcases List.mem_append.mp a with p|q
    · exact d _ p
    cases u
    · contradiction
    · exact exclusions pay goal basic c b xs h _ q
  · rintro ⟨k,d⟩ w _ a
    exact upper pay goal basic c b u k w (fun _ m => a _ (d m))

theorem unrestricted : Canon.Enough (entry pay b) (target goal u) xs ↔
    ∃ k, list basic b u k ⊆ xs :=
  ⟨fun h => (exact pay goal basic c b u xs).mp (fun w _ => h w),
    fun ⟨k,s⟩ w h => upper pay goal basic c b u k w (fun _ m => h _ (s m))⟩

theorem realized : ∃ w, honest w ∧ (∀ i, entry pay b w i) ∧ target goal u w := by
  let w := ready (stable True)
  have h (i) : entry pay b w i := by
    cases i with
    | inl i => exact c.2.2.2 i
    | inr j => exact takesAll b (stable True) (@decide_eq_true True (Classical.propDecidable True) trivial) j
  exact ⟨w,fun _ _ e => Option.some.inj e,h,upper pay goal basic c b u .cyrus _ (fun _ _ => h _)⟩

end
end Basis.UseTogether
