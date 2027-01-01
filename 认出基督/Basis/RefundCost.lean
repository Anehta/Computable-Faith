import Basis.Refund

namespace Basis.Refund
open Canon.Free Previous Short
open Audit (Relation)
open Inverse (mark)
set_option maxHeartbeats 6700000
set_option maxRecDepth 4096

def extra (v : Setting) := ∀ i, mark i = .extra → i ∈ menu → useAt v i
def small := [Key.earlier,Key.sameChild,Key.honor,Key.installation,Key.arrive]
def reserve (v : Setting) := ∀ i ∈ small, useAt v i

theorem saved (v) (h : extra v) : reserve v := by
  intro i m
  simp only [small,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl <;> exact h _ rfl (by rw [member]; decide)

def back (k : Key) := ∀ v, fragment v → useAt v k
def withRest (k : Key) := ∀ v, fragment v → (∀ i ∈ menu, i ≠ k → useAt v i) → useAt v k

theorem again_namesake (v : Setting) (f : fragment v)
    (e : reserve v) : asks v .namesake := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by decide)
  have a := (f .t12 (by decide)).2.2.2.2
  change v.a.named v.a.delivered = some v.a.jesus
  rw [← same, ((fifth f)).1]
  exact a

theorem again_mother (v : Setting) (f : fragment v)
    (e : reserve v) : asks v .mother := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by decide)
  change v.a.mother v.a.conceived = v.a.mary
  exact same.symm ▸ (f .t12 (by decide)).1

theorem again_virgin (v : Setting) (f : fragment v)
    (e : reserve v) : asks v .virgin := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by decide)
  change v.a.virgin v.a.mary v.a.conceived
  exact same.symm ▸ (f .t12 (by decide)).2.1

theorem again_early (v : Setting) (f : fragment v)
    (e : reserve v) : asks v .early := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by decide)
  change v.a.beforeUnion v.a.conceived
  exact same.symm ▸ (f .t12 (by decide)).2.2.1

theorem again_agency (v : Setting) (f : fragment v)
    (e : reserve v) : asks v .agency := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by decide)
  have eq := (f .t24 (by decide)).1
  change v.a.source v.a.conceived = v.a.helper
  rw [same,eq]
  exact (f .t12 (by decide)).2.2.2.1

theorem again_returnPledge (v : Setting) (f : fragment v)
    (e : reserve v) : asks v .returnPledge := by
  have honor := e .honor (by decide)
  have install := e .installation (by decide)
  intro p up
  have e := Option.some.inj ((f .t19 (by decide)).2.2.1.symm.trans (install _ (honor p up)))
  exact e ▸ (f .t19 (by decide)).2.2.2

theorem again_jurisdiction (v : Setting) (f : fragment v)
    (e : reserve v) : asks v .jurisdiction := by
  have arrive := e .arrive (by decide)
  intro p seat i _
  have e := Option.some.inj (((f .t21 (by decide)) _ arrive).symm.trans seat)
  exact e ▸ (f .t20 (by decide)).1 i

theorem again_dedicated (v : Setting) (f : fragment v) (e : reserve v) :
    Plain.use v .dedicated := by
  obtain ⟨i,_,_,m,_⟩ := (f .t27 (by decide)).2
  have p : Transport.parent v := e .earlier (by decide)
  exact ((f .t28 (by decide)).1 _ (Transport.first _ p i m)).1


theorem eight (k : Key) (h : mark k = .context) :
    k ∈ [Key.namesake,.mother,.virgin,.early,.agency,.returnPledge,.jurisdiction,.dedicated] := by
  cases k <;> rename_i x <;> cases x <;> first | rfl | decide | contradiction

theorem close (k : Key) (h : mark k = .context) (v) (f : fragment v) (e : reserve v) : useAt v k := by
  have m := eight k h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact again_namesake v f e
  · exact again_mother v f e
  · exact again_virgin v f e
  · exact again_early v f e
  · exact again_agency v f e
  · exact again_returnPledge v f e
  · exact again_jurisdiction v f e
  · exact again_dedicated v f e

theorem unchanged (k : Key) (x : mark k ≠ .extra) (v : Setting) :
    useAt v k = Plain.use v k := by
  have a : k ≠ .report := by rintro rfl; exact x rfl
  have b : k ≠ .revere := by rintro rfl; exact x rfl
  have c : k ≠ .permanent := by rintro rfl; exact x rfl
  simp only [useAt,a,b,c,↓reduceIte]

theorem balance (v : Setting) : allows v menu ↔ fragment v ∧ extra v := by
  constructor
  · exact fun h => ⟨enough _ h,fun i _ m => h i m⟩
  · rintro ⟨f,e⟩ k m
    cases c : mark k with
    | contained =>
      rw [unchanged _ (by rw [c]; decide)]
      exact (Inverse.answer _ ((Short.mem _).mp m).1).1.mpr c v f
    | context => exact close k c v f (saved v e)
    | extra => exact e k c m

theorem exclude (k : Key) (h : lost k) : ¬withRest k := by
  obtain ⟨v,g,no,other⟩ := h
  exact fun u => no (u v g other)

theorem easy (k : Key) (h : back k) : withRest k := fun v f _ => h v f

theorem answer (k : Key) (a : k ∈ menu) :
    (back k ↔ mark k = .contained) ∧
    (withRest k ↔ mark k ≠ .extra) ∧
    (lost k ↔ mark k = .extra) := by
  by_cases x : mark k = .extra
  · have e := extra_loss a x
    simp [x,e,exclude _ e,show ¬back k from fun d => exclude _ e (easy _ d)]
  have w : withRest k := by
    intro v f s
    apply (balance v).mpr _ k a
    refine ⟨f,fun i m j => s i j (by rintro rfl; exact x m)⟩
  have b : back k ↔ Inverse.back k := by
    unfold back Inverse.back
    simp only [unchanged _ x]
  exact ⟨b.trans (Inverse.answer k ((Short.mem _).mp a).1).1,
    ⟨fun _ => x,fun _ => w⟩,⟨fun l => (exclude _ l w).elim,fun c => (x c).elim⟩⟩

def num (r : Relation) := (menu.filter (fun k => decide (mark k = r))).length
theorem totals :
    num .contained = 42 ∧ num .context = 8 ∧ num .extra = 40 :=
  ⟨rfl,rfl,rfl⟩

theorem cost (k : Key) (a : k ∈ menu) :
    (∀ v, (∀ i ∈ menu, i ≠ k → useAt v i) → (useAt v k ↔ fragment v)) ↔
      mark k ≠ .extra := by
  rw [← (answer k a).2.1]
  constructor
  · exact fun e v f r => (e v r).mpr f
  · intro h v r
    constructor
    · intro g
      apply enough
      intro i m
      by_cases w : i = k
      · exact w.symm ▸ g
      · exact r _ m w
    · exact fun f => h v f r

end Basis.Refund
