import Basis.Margins

/-! Replacing a block of evidence changes the admissible models.
A0 is charged exactly once. Removed slots are not candidates. -/
namespace Basis.Passion
open Canon.Free Short Previous Canon.Existence Variant
set_option maxHeartbeats 5200000
set_option maxRecDepth 4096

inductive Check where
  | retained (k : Key)
  | title | body | motive | indexing | loss
  deriving DecidableEq

def paid (w : Setting × Reading) : Check → Prop
  | .retained k => external k → ask w.1 k
  | .title => w.2.caption
  | .body => w.2.burial
  | .motive => w.2.cup
  | .indexing => clock w.1
  | .loss => death w.1

def goal (w : Setting × Reading) := fragment (page w.1 w.2)
def five := [Check.title,Check.body,Check.motive,Check.indexing,Check.loss]
def bill := five ++ retained.map Check.retained
def offered := five ++ (keys.filter (fun k => decide (k ∉ sceneKeys))).map Check.retained

theorem price : bill.length = 82 ∧ offered.length = 110 ∧
    (includeA0 bill).length = 83 ∧ (includeA0 offered).length = 111 :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem valid : bill.Nodup ∧ bill ⊆ offered := by
  have n : (retained.map Check.retained).Nodup := by
    apply List.pairwise_map.mpr
    simpa [List.Nodup] using counts.2.2.1
  constructor
  · unfold bill List.Nodup
    rw [List.pairwise_append]
    refine ⟨by decide,n,?_⟩
    intro i m j h u
    obtain ⟨k,_,rfl⟩ := List.mem_map.mp h
    subst i
    simp [five] at m
  · intro j g
    rcases List.mem_append.mp g with m|m
    · exact List.mem_append.mpr (.inl m)
    obtain ⟨k,a,rfl⟩ := List.mem_map.mp m
    have h := ((mem _).mp a).2
    exact List.mem_append.mpr (.inr (List.mem_map.mpr
      ⟨k,by simp [everything,h],rfl⟩))

theorem select (w : Setting × Reading) (h : ∀ i ∈ bill, paid w i) : goal w := by
  have c : w.2 = accepted := by
    have p : w.2.caption = true := h .title (by decide)
    have q : w.2.burial = true := h .body (by decide)
    have r : w.2.cup = true := h .motive (by decide)
    cases w with
    | mk v rd =>
      cases rd
      simpa [accepted] using And.intro p (And.intro q r)
  unfold goal
  rw [c]
  refine (lower retained).mpr (fun _ m => m) _ (h .indexing (by decide)) (h .loss (by decide)) ?_
  exact fun k m => h (.retained k) (List.mem_append.mpr
    (.inr (List.mem_map.mpr ⟨k,m,rfl⟩))) ((mem _).mp m).2

def without (i : Check) := ∃ w, ¬goal w ∧ ∀ j, j ≠ i → paid w j

theorem special (k) (m : k ∈ five) : without k := by
  have u : clock good := by unfold clock; decide
  have v : death good := by
    intro g
    exact g.elim Bool.false_ne_true (fun h => h.2.2.1 rfl)
  have deny (c : Reading) (n : c ≠ accepted) : ¬goal (good,c) :=
    fun q => n (rightReading _ _ q)
  simp only [five,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl
  · refine ⟨(good,⟨false,true,true⟩),deny _ (by decide),?_⟩
    intro i n
    cases i <;> first | exact base _ | exact u | exact v | rfl | contradiction
  · refine ⟨(good,⟨true,false,true⟩),deny _ (by decide),?_⟩
    intro i n
    cases i <;> first | exact base _ | exact u | exact v | rfl | contradiction
  · refine ⟨(good,⟨true,true,false⟩),deny _ (by decide),?_⟩
    intro i n
    cases i <;> first | exact base _ | exact u | exact v | rfl | contradiction
  · refine ⟨(early,accepted),too_early.2,?_⟩
    intro i n
    cases i <;> first | exact preserved_early _ | exact too_early.1 | rfl | contradiction
  · refine ⟨(alive,accepted),still_alive.2,?_⟩
    intro i n
    cases i <;> first | exact preserved_alive _ | exact still_alive.1 | rfl | contradiction

def project : Check → Option Key
  | .retained k => some k
  | _ => none

theorem core (xs : List Check) (ok : Canon.Enough paid goal xs) :
    retained ⊆ xs.filterMap project := by
  apply (lower _).mp
  intro w d n a
  apply ok (w,accepted)
  intro j m
  cases j with
  | retained k => exact fun _ => a k (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
  | indexing => exact d
  | loss => exact n
  | _ => rfl

theorem exact (xs) : Canon.Enough paid goal xs ↔ bill ⊆ xs := by
  constructor
  · intro h j m
    rcases List.mem_append.mp m with a|a
    · obtain ⟨w,n,f⟩ := special j a
      apply Classical.byContradiction
      intro r
      exact n (h w (fun i l => f i (by rintro rfl; exact r l)))
    · obtain ⟨k,b,rfl⟩ := List.mem_map.mp a
      obtain ⟨i,g,e⟩ := List.mem_filterMap.mp (core xs h b)
      cases i with
      | retained p =>
        obtain rfl := Option.some.inj e
        exact g
      | _ => contradiction
  · exact fun s w h => select _ (fun _ m => h _ (s m))

theorem optimal : Canon.Enough (law paid) (actual goal) (includeA0 bill) ∧
    ∀ xs, Canon.Enough (law paid) (actual goal) xs → 83 ≤ xs.length := by
  obtain ⟨h,_,p⟩ := minimum (show Canon.Enough paid goal bill from select)
    (fun xs ok => (Canon.compare valid.1 ((exact xs).mp ok)).1)
  exact ⟨h,p⟩

end Basis.Passion
