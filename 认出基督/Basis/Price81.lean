import Basis.Split

namespace Basis.Passion.Split
open Canon.Free Canon.Existence Previous
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096

def list := bill.filter (fun i => decide (i ≠ .indexing))
def choices := offered.filter (fun i => decide (i ≠ .indexing))

theorem count : list.length = 81 ∧ choices.length = 109 ∧
    (includeA0 list).length = 82 ∧ (includeA0 choices).length = 110 := ⟨rfl,rfl,rfl,rfl⟩

theorem present (j) : j ∈ list ↔ j ∈ bill ∧ j ≠ Check.indexing := by simp [list]
theorem clean : list.Nodup ∧ list ⊆ choices := by
  refine ⟨valid.1.filter _,?_⟩
  intro i m
  obtain ⟨a,b⟩ := (present i).mp m
  simp [choices,valid.2 a,b]

theorem accept_reading (w : Setting × Reading) (h : ∀ i ∈ list, paid w i) :
    w.2 = accepted ∧ death w.1 ∧ accept w.1 retained := by
  have a : w.2.caption = true := h .title (by decide)
  have b : w.2.burial = true := h .body (by decide)
  have c : w.2.cup = true := h .motive (by decide)
  refine ⟨?_,h .loss (by decide),?_⟩
  · obtain ⟨v,r⟩ := w
    cases r
    simpa [accepted] using And.intro a (And.intro b c)
  · intro k m
    exact h (.retained k) ((present _).mpr ⟨List.mem_append.mpr
      (.inr (List.mem_map.mpr ⟨k,m,rfl⟩)),by simp⟩) ((mem _).mp m).2

theorem select (w : Setting × Reading) (h : ∀ i ∈ list, paid w i) : target w := by
  obtain ⟨a,b,c⟩ := accept_reading w h
  unfold target
  rw [a]
  exact reading _ c b

theorem exact (xs) : Canon.Enough paid target xs ↔ list ⊆ xs := by
  constructor
  · intro h i m
    have full : Canon.Enough paid goal (.indexing :: xs) := by
      intro w f
      have d : 2 ≤ w.1.a.died := f .indexing (List.mem_cons_self _ _)
      apply (compare _ _).mpr
      exact ⟨h _ (fun _ j => f _ (List.mem_cons_of_mem _ j)),by omega⟩
    obtain ⟨a,b⟩ := (present i).mp m
    exact (List.mem_cons.mp ((Passion.exact _).mp full a)).resolve_left b
  · exact fun h w f => select w (fun _ m => f _ (h m))

theorem counted : Canon.Enough (law paid) (actual target) (includeA0 list) ∧
    ∀ xs, Canon.Enough (law paid) (actual target) xs → 82 ≤ xs.length := by
  obtain ⟨h,_,p⟩ := minimum (show Canon.Enough paid target list from select)
    (fun xs ok => (Canon.compare clean.1 ((exact xs).mp ok)).1)
  exact ⟨h,p⟩

theorem reference (v c) (h : fragment (view v c)) : c = accepted ∧ death v := by
  have pair : c.caption = true ∧ c.burial = true := by
    have p := (h .t15 (by decide)).1.2.1.2
    have b := (h .t15 (by decide)).1.2.2.2.2
    by_cases e : c.caption = true
    · refine ⟨e,?_⟩
      apply Classical.byContradiction
      intro n
      simp [view,page,named,n] at b
    · simp [view,page,named,e] at p
  obtain ⟨a,b⟩ := pair
  have u := justice v c (h .t16 (by decide))
  refine ⟨?_,?_⟩
  · cases c
    simpa [accepted] using And.intro a (And.intro b u)
  · change ¬v.a.lives v.a.jesus v.a.died
    have eq : v.a.jesus = v.a.word := (fifth h).1
    rw [eq]
    exact (h .t15 (by decide)).2.2.2.2.2

end Basis.Passion.Split
