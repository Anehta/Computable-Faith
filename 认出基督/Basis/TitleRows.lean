import Basis.Applied

namespace Basis.Applied
open Threefold Criteria Pair
set_option maxHeartbeats 5500000

variable (v : Entry → Prop)

def report : Profile Mark
  | .expected => v (.fact .expected)
  | .david => v (.fact .david)
  | .overIsrael => v (.fact .overIsrael)
  | .granted => v (.fact .granted)
  | .just => v (.fact .just)
  | .enduring => v (.fact .enduring)
  | _ => False

abbrev assembled (r : Record) (z : Prop) : Case :=
  ⟨r,fun _ => report v, Portfolio.language (v .first) (v .second) (v .exchange) z⟩

variable (r : Record) (z : Prop)

theorem marks (d) :
    see (assembled v r z) (.fact d) ↔ v (.fact d) := by
  cases d <;> rfl

theorem profile : below (real (assembled v r z) (jesus r)) later := by
  intro i g
  cases i <;> first | unfold later; decide | exact False.elim g

theorem response (k : ∀ i, test r i ↔ v (.role i)) :
    see (assembled v r z) = v := by
  funext i
  apply propext
  cases i with
  | role t => exact k t
  | fact d => exact marks _ _ _ d
  | first => exact Portfolio.left _ _ _ _
  | second => exact Portfolio.right _ _ _ _
  | exchange => exact Portfolio.exchange _ _ _ _

theorem case_exact
    (h : found r ↔ (∀ i, v (.role i)) ∨ z) (g : (∀ i, v i) → z) :
    answer (assembled v r z) ↔ z := by
  have ok (a : found r) : granted (assembled v r z) (jesus r) ↔ z := by
    refine ⟨Portfolio.recover _ _ _ _ _ (profile _ _ _) ?_,
      Portfolio.free _ _ _ _ _ (profile _ _ _) (previous _ a).1 (previous _ a).2⟩
    intro p q e co
    rcases h.mp a with k|k
    · apply g
      intro i
      cases i with
      | role t => exact k t
      | fact d =>
        have m : later (index d) := by cases d <;> unfold index later <;> decide
        exact (marks v r z d).mp (co _ m)
      | first => exact p
      | second => exact q
      | exchange => exact e
    · exact k
  exact ⟨fun a => (ok a.1).mp a.2,fun x =>
    ⟨h.mpr (.inr x),(ok (h.mpr (.inr x))).mpr x⟩⟩

/-- The construction works even if a lexical use must always be royal. -/
theorem rows :
    (∃ w, Portfolio.royalOnly w.usage ∧ see w = v ∧ (answer w ↔ z)) ↔
      ((∀ i, v i) → z) := by
  constructor
  · rintro ⟨w,_,rfl,u⟩ x
    exact u.mp (result w x)
  · intro f
    obtain ⟨b,k,g⟩ := (NoAlias.combined (fun i => v (.role i))
      ((∀ i, v (.role i)) ∨ z)).mpr Or.inl
    have s (i) : test b i ↔ v (.role i) := by rw [k]
    exact ⟨assembled v b z,Portfolio.royal _ _ _ _,response _ _ _ s,case_exact _ _ _ g f⟩

theorem rich : NoAlias.exactRows see answer := by
  intro a b
  constructor
  · rintro ⟨w,rfl,k⟩ u
    exact k.mp (result w u)
  · intro h
    obtain ⟨w,_,p,q⟩ := (rows _ _).mpr h
    exact ⟨w,p,q⟩

theorem no_disguise (background : (Entry → Prop) → Prop) :
    (∃ m : (Entry → Prop) → Prop, ∀ w, background (see w) → (m (see w) ↔ answer w)) ↔
    (∀ x, background x → ∀ i, x i) :=
  NoAlias.disguise rich _

theorem exact (xs) : Canon.Enough see answer xs ↔ entries ⊆ xs := by
  constructor
  · intro ok i _
    exact (NoAlias.informative rich (fun x => ∀ j ∈ xs, x j)).mp ok
      (fun j => j ∈ xs) (fun _ h => h) i
  · exact fun h w a => result _ (fun i => a i (h (count.2.2 i)))

open Canon.Existence in
theorem counted :
    Canon.Enough (law see) (actual answer) (includeA0 entries) ∧
    ∀ xs, Canon.Enough (law see) (actual answer) xs → 23 ≤ xs.length := by
  obtain ⟨a,_,h⟩ := minimum ((exact entries).mpr (fun _ m => m))
    (fun _ g => (Canon.compare count.2.1 ((exact _).mp g)).1)
  exact ⟨a,h⟩

end Basis.Applied
