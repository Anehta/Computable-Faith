import Logos.Repair
import Canon.Minimum

/-! The first collection already has exact certificates for individual
answers. Here we ask for a single list preserving *all* the yes and no
consequences simultaneously. An open question must stay open. -/
namespace Canon.Scripture
open Logos Scope Support Basis Dual

abbrev StudyList := List Study
abbrev Obligations := List Family

def groups (ts : StudyList) : Obligations :=
  (ts.flatMap fun t => [rows t.yes,rows t.no]).filter (fun f => !f.isEmpty)

def Preserve (ts : StudyList) (s : Select) :=
  ∀ t ∈ ts, ∀ side, Consequence t.entry side s ↔ Consequence t.entry side Repair.raw

def Meets (s : Select) (gs : Obligations) := ∀ f ∈ gs, Supported s f

theorem criterion (ts : StudyList) (pool : ts ⊆ allStudies) (s : Select) :
    Preserve ts s ↔ Meets s (groups ts) := by
  constructor
  · intro h f hf
    obtain ⟨mem,ne⟩ := List.mem_filter.mp hf
    obtain ⟨t,ht,part⟩ := List.mem_flatMap.mp mem
    obtain ⟨b,hb,hc⟩ := List.mem_flatMap.mp (pool ht)
    have ready (side) (e : f = rows (proofFor t side)) : Supported s f := by
      obtain ⟨r,tr⟩ : ∃ r, r ∈ f := by
        cases f with
        | nil => contradiction
        | cons r rs => exact ⟨r,List.mem_cons_self _ _⟩
      rw [e,← (every_choice hb hc side s).1,h t ht side,(every_choice hb hc side _).1,← e]
      exact ⟨r,tr,fun _ _ => trivial⟩
    simp only [List.mem_cons,List.not_mem_nil,or_false] at part
    exact part.elim (ready true) (ready false)
  · intro h t ht side
    obtain ⟨b,hb,hc⟩ := List.mem_flatMap.mp (pool ht)
    rw [(every_choice hb hc side s).1,(every_choice hb hc side Repair.raw).1]
    refine ⟨fun g => ?_,fun g => h _ ?_⟩
    · obtain ⟨r,hr,_⟩ := g
      exact ⟨r,hr,fun _ _ => trivial⟩
    · obtain ⟨r,hr,_⟩ := g
      apply List.mem_filter.mpr
      refine ⟨List.mem_flatMap.mpr ⟨t,ht,?_⟩,?_⟩
      · cases side <;> simp [proofFor]
      · cases eq : (rows (proofFor t side)) with
        | nil => rw [eq] at hr; contradiction
        | cons => rfl

def only (gs : Obligations) : Row :=
  ((gs.filter fun f => decide (f.length = 1)).flatten).flatten

def multiple (gs : Obligations) : Obligations := gs.filter fun f => decide (f.length ≠ 1)

theorem separate (s : Select) (gs : Obligations) :
    Meets s gs ↔ (∀ i ∈ only gs, s i) ∧ Meets s (multiple gs) := by
  constructor
  · intro h
    refine ⟨fun i hi => ?_,fun f hf => h f (List.mem_filter.mp hf).1⟩
    obtain ⟨r,hr,mem⟩ := List.mem_flatten.mp hi
    obtain ⟨f,hf,hf'⟩ := List.mem_flatten.mp hr
    obtain ⟨g,one⟩ := List.mem_filter.mp hf
    obtain ⟨q,hq,ok⟩ := h f g
    have len := of_decide_eq_true one
    cases f with
    | nil => contradiction
    | cons x xs =>
      have z : xs = [] := List.eq_nil_of_length_eq_zero (Nat.succ.inj len)
      subst xs
      have eq := (List.mem_singleton.mp hq).trans (List.mem_singleton.mp hf').symm
      exact ok i (eq.symm ▸ mem)
  · rintro ⟨base,multi⟩ f hf
    by_cases one : f.length = 1
    · have good : f ∈ gs.filter (fun g => decide (g.length = 1)) :=
        List.mem_filter.mpr ⟨hf,decide_eq_true one⟩
      cases f with
      | nil => contradiction
      | cons r rs =>
        exact ⟨r,List.mem_cons_self _ _,fun i hi => base i (List.mem_flatten.mpr
          ⟨r,List.mem_flatten.mpr ⟨_,good,List.mem_cons_self _ _⟩,hi⟩)⟩
    · exact multi _ (List.mem_filter.mpr ⟨hf,decide_eq_true one⟩)

def product (l r : Family) : Family := l.flatMap fun a => r.map fun b => a ++ b

theorem pair (s : Select) (a b : Family) :
    Supported s (product a b) ↔ Supported s a ∧ Supported s b := by
  constructor
  · rintro ⟨_,m,h⟩
    obtain ⟨x,hx,k⟩ := List.mem_flatMap.mp m
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp k
    exact ⟨⟨x,hx,fun i hi => h i (List.mem_append_left _ hi)⟩,
      y,hy,fun i hi => h i (List.mem_append_right _ hi)⟩
  · rintro ⟨⟨x,hx,u⟩,y,hy,v⟩
    exact ⟨x++y,List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,hy,rfl⟩⟩,
      fun i hi => (List.mem_append.mp hi).elim (u i) (v i)⟩

def refines (a b : Family) := a.all fun r => b.any fun t => t.all fun i => decide (i ∈ r)

theorem narrow {s : Select} {a b : Family} (h : refines a b = true) (ok : Supported s a) :
    Supported s b := by
  obtain ⟨r,m,u⟩ := ok
  obtain ⟨t,ht,k⟩ := List.any_eq_true.mp (List.all_eq_true.mp h _ m)
  exact ⟨t,ht,fun i hi => u i (of_decide_eq_true (List.all_eq_true.mp k _ hi))⟩

def folded (gs : Obligations) (f : Family) :=
  (multiple gs).all (refines f)

theorem expand {gs : Obligations} {s : Select} {f : Family}
    (h : folded gs f = true) (sat : Supported s f) : Meets s (multiple gs) :=
  fun _ m => narrow (List.all_eq_true.mp h _ m) sat

def supplies (gs : Obligations) (f : Family) :=
  (multiple gs).any (fun a => refines a f)

theorem infer {gs : Obligations} {s : Select} {f : Family}
    (h : supplies gs f = true) (ok : Meets s (multiple gs)) : Supported s f := by
  obtain ⟨a,m,rule⟩ := List.any_eq_true.mp h
  exact narrow rule (ok a m)

end Canon.Scripture
