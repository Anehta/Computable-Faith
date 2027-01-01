import Basis.UsageReversal
/-! Alias audit. Every member of a positive route is necessary.
For Saul and Cyrus separately there is a world where any chosen
member fails but the answer stays true, even with the unique name
and the two exclusions retained. David's own license behaves differently. -/
namespace Basis.Anointed
open Transfer LastDay
set_option maxHeartbeats 6900000
set_option maxRecDepth 6600
open Appointment (seven)
noncomputable section
open Classical

variable (b : Bool) (k : King)
def synonym (i : Ticket) := ∀ w, (∀ j ∈ uniqueRoute b k, j ≠ i → check b w j) →
    (check b w i ↔ named w)

theorem oneUse (i) (p : Ticket.use i ∈ route b k) : i = k :=
  singleExample b k i (List.mem_append.mpr (.inl p))

theorem whenDavid (w : File) (s : ∀ j ∈ route b .david, j ≠ .use .david → check b w j) :
    check b w (.use .david) ↔ named w := by
  have a : only (seat w) (x w) := by
    apply sure b
    intro i p
    exact s _ (List.mem_append.mpr (.inl p)) (by
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp p
      simp)
  have t := (chosen b .david _).mp (show basis b .david ⊆ basis b .david from fun _ m => m)
  obtain ⟨_,g,l,h⟩ := t
  obtain ⟨r,o⟩ := h (by decide)
  exact davidRule w b a.1 (s _ (List.mem_append.mpr (.inr l)) (by decide))
    (s _ (List.mem_append.mpr (.inr g)) (by decide))
    (s _ (List.mem_append.mpr (.inr r)) (by decide))
    (fun t => s _ (List.mem_append.mpr (.inr (o t))) (by decide))

theorem giveBack (i) (m : i ∈ route b k) (d : i ≠ .use .david) : refund b k i := by
  cases i with
  | date j =>
    have t : j ∈ seven := by
      cases b <;> cases k <;> simpa [route,basis,common] using m
    exact refundDay _ _ j t
  | use j =>
    have h := oneUse b k j m
    subst j
    exact refundExample b k (by rintro rfl;exact d rfl)
  | shared => exact refundShared b k
  | grant => exact refundEvidence _ _ _ (.inl rfl)
  | spirit => exact refundEvidence _ _ _ (.inr (.inl rfl))
  | oil => exact refundEvidence _ _ _ (.inr (.inr rfl))

theorem aliasTable (i) (m : i ∈ route b k) :
    synonym b k i ↔ i = .use .david := by
  constructor
  · intro a
    apply Classical.byContradiction
    intro n
    obtain ⟨w,h,r,s⟩ := giveBack b k _ m n
    exact r ((a w s).mpr ((h _).mpr rfl))
  · rintro rfl
    have h := oneUse _ _ _ m
    subst k
    exact fun w s => whenDavid b w (fun j u => s j (List.mem_append.mpr (.inl u)))

theorem minimum (xs) (s : xs ⊆ uniqueRoute b k) (h : Canon.Enough (check b) named xs) :
    route b k ⊆ xs := by
  obtain ⟨j,u⟩ := (criterion b xs).mp h
  have p : Ticket.use j ∈ route b j :=
    List.mem_append.mpr (.inr ((chosen b j _).mp (show basis b j ⊆ basis b j from fun _ a => a)).1)
  have e := singleExample b k j (s (u p))
  exact e ▸ u

theorem reject (i) (m : i ∈ route b k) :
    ∃ w, ¬named w ∧ ¬check b w i ∧ ∀ j ∈ uniqueRoute b k, j ≠ i → check b w j := by
  let xs := (uniqueRoute b k).erase i
  have d := (lengths b k).2.2.2.1.not_mem_erase (a := i)
  have fail : ¬Canon.Enough (check b) named xs :=
    fun h => d (minimum b k xs (List.erase_subset ..) h m)
  apply Classical.byContradiction
  intro bad
  apply fail
  intro w s
  have rest (j) (a : j ∈ uniqueRoute b k) (u : j ≠ i) : check b w j :=
    s _ ((List.mem_erase_of_ne u).mpr a)
  apply Classical.byContradiction
  intro no
  apply bad
  refine ⟨w,no,?_,rest⟩
  intro e
  apply no
  apply possible b k
  intro j n
  by_cases r : j = i
  · exact r.symm ▸ e
  · exact rest _ (List.mem_append.mpr (.inl n)) r

theorem everyBlock (d : k ≠ .david) (ys : List Ticket) (r : ys ⊆ route b k)
    (e : ∃ j, j ∈ ys) :
    ∃ w, sole w ∧ (∀ j ∈ uniqueRoute b k, j ∉ ys → check b w j) ∧
      ¬(∀ i ∈ ys, check b w i) := by
  obtain ⟨i,m⟩ := e
  have t := r m
  have a : i ≠ .use .david := by rintro rfl; exact d (oneUse b k _ t).symm
  obtain ⟨w,h,n,s⟩ := giveBack b k i t a
  exact ⟨w,h,fun j p g => s j p (by rintro rfl;exact g m),fun y => n (y _ m)⟩

end
end Basis.Anointed
