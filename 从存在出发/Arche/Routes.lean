import Arche.Dependence

/-!
A route is a finite path all of whose vertices belong to an allowed set.
The allowed set need not be an exact trace. This formulation permits
concatenation and cuts without counting a vertex twice.
-/
namespace Arche
open Ground
universe u

inductive Route {X : Type u} (e : X → X → Prop) (s : X → Prop) : X → X → Prop
  | stop {x} : s x → Route e s x x
  | more {x y z} : s x → e x y → Route e s y z → Route e s x z

namespace Route
variable {X : Type u} {e : X → X → Prop} {s t : X → Prop} {x y z : X}

theorem start (p : Route e s x y) : s x := by
  cases p with
  | stop h => exact h
  | more h => exact h

theorem last (p : Route e s x y) : s y := by
  induction p with
  | stop h => exact h
  | more _ _ _ ih => exact ih

theorem relax (p : Route e s x y) (into : ∀ i, s i → t i) : Route e t x y := by
  induction p with
  | stop h => exact .stop (into _ h)
  | more h e _ ih => exact .more (into _ h) e ih

theorem prepend (p : Route e s y z) (link : e x y) :
    Route e (fun i => i = x ∨ s i) x z :=
  .more (Or.inl rfl) link (p.relax fun _ h => Or.inr h)

theorem append (p : Route e s x y) (q : Route e s y z) : Route e s x z := by
  induction p with
  | stop => exact q
  | more h e _ ih => exact .more h e (ih q)

theorem plain (p : Route e s x y) : Path e x y := by
  induction p with
  | stop => exact .stay _
  | more _ step _ ih => exact .go step ih

theorem paths (p : Path e x y) : Route e (fun _ => True) x y := by
  induction p with
  | stay => exact .stop trivial
  | go step _ ih => exact .more trivial step ih

theorem tails (p : Route e s x y) : Route e (fun a => Route e s a y) x y := by
  induction p with
  | stop yes => exact .stop (.stop yes)
  | more h a t ih => exact .more (.more h a t) a ih

theorem trim (p : Route e s x y) (before : Path e z x) :
    Route e (fun i => s i ∧ Path e z i) x y := by
  induction p with
  | stop h => exact .stop ⟨h,before⟩
  | more h a _ ih => exact .more ⟨h,before⟩ a (ih (before.append (.one a)))

end Route

namespace RouteOrder
variable {X : Type u} {e : X → X → Prop} {x y r p q : X}

def Lower (e : X → X → Prop) (y x : X) := ∃ t, e x t ∧ Path e t y

theorem closed (wf : Ends e) : WellFounded (Lower e) := by
  refine ⟨fun i => ?_⟩
  induction i using wf.induction with
  | h i ih =>
    refine .intro _ ?_
    rintro y ⟨z,link,steps⟩
    exact steps.along (p := Acc (Lower e)) (fun _ b s a =>
      a.inv ⟨b,s,.stay _⟩) (ih z link)

theorem lower_of_ne (h : Path e x y) (ne : x ≠ y) : Lower e y x := by
  cases h with
  | stay => exact False.elim (ne rfl)
  | go a p => exact ⟨_,a,p⟩

theorem no_loop (wf : Ends e) (i : X) : ¬ Lower e i i := by
  induction i using (closed wf).induction with
  | h i ih => exact fun l => ih i l l

theorem antisym (wf : Ends e) (xy : Path e x y) (yx : Path e y x) : x = y := by
  by_cases h : x = y
  · exact h
  obtain ⟨t,s,ty⟩ := lower_of_ne xy h
  exact False.elim (no_loop wf x ⟨t,s,ty.append yx⟩)

theorem minimal (wf : Ends e) (P : X → Prop) (nonempty : ∃ a, P a) :
    ∃ x, P x ∧ ∀ y, P y → ¬ Lower e y x := by
  obtain ⟨i,hi⟩ := nonempty
  induction i using (closed wf).induction with
  | h i ih =>
    by_cases lower : ∃ t, P t ∧ Lower e t i
    · obtain ⟨t,ht,down⟩ := lower
      exact ih t down ht
    · exact ⟨i,hi,fun t ht down => lower ⟨t,ht,down⟩⟩

/-- p dominates x, with the dependency edges pointing toward r. -/
def Need (e : X → X → Prop) (r x p : X) := ∀ s, Route e s x r → s p

theorem self (x : X) : Need e r x x := fun _ p => p.start
theorem endpt (x : X) : Need e r x r := fun _ p => p.last

theorem transfer (h : Need e r x p) (a : e x y) (n : p ≠ x) :
    Need e r y p := fun _ w => (h _ (w.prepend a)).resolve_left n

theorem below (h : Need e r x p) (src : Source e r) : Path e x p :=
  (h _ ((Route.paths (src.2 x)).trim (.stay _))).2

theorem comesAfter (h : Need e r x p) (k : Need e r p q) : Need e r x q :=
  fun s path => k s (h _ path.tails)

theorem if_children (ne : x ≠ r) (h : ∀ y, e x y → Need e r y p) : Need e r x p := by
  intro s t
  cases t with
  | stop => exact False.elim (ne rfl)
  | more _ a tail => exact h _ a _ tail

/-- Two unavoidable vertices on a path to the root are always comparable. -/
theorem compare (path : Path e x r) (a : Need e r x p) (b : Need e r x q) :
    Need e r p q ∨ Need e r q p := by
  induction path with
  | stay i =>
    have eq : p = i := a (fun z => z = i) (.stop rfl)
    exact Or.inl (eq.symm ▸ b)
  | @go x y z xy _ ih =>
    by_cases u : p = x
    · exact Or.inl (u.symm ▸ b)
    by_cases v : q = x
    · exact Or.inr (v.symm ▸ a)
    exact ih (transfer a xy u) (transfer b xy v)

/-- The member of a nonempty family of dominators nearest to the source
is itself a dominator of each member. No finite enumeration is required. -/
theorem nearest (wf : Ends e) (src : Source e r) (x : X) (P : X → Prop)
    (some : ∃ p, P p) (common : ∀ p, P p → Need e r x p) :
    ∃ p, P p ∧ ∀ q, P q → Need e r q p := by
  obtain ⟨p,yes,first⟩ := minimal wf P some
  refine ⟨p,yes,fun q h => ?_⟩
  rcases compare (src.2 x) (common p yes) (common q h) with a|b
  · by_cases eq : p = q
    · subst q; exact self p
    · exact False.elim (first q h (lower_of_ne (below a src) eq))
  · exact b

end RouteOrder
end Arche
