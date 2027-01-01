import Basis.Answer84
/-! Count each of the three name comparisons and date comparisons
separately. The unchanged background has 82 questions. -/
namespace Basis.DirectText.Details
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200
inductive Step where
  | first | second | third
  deriving DecidableEq, Repr
inductive Test where
  | person (i : Step)
  | time (i : Step)
  deriving DecidableEq, Repr

def splits := [Key.sameVictim,Key.later]
def keep := menu.filter (fun i => decide (i ∉ splits))
def six := [Test.person .first,.person .second,.person .third,.time .first,.time .second,.time .third]
abbrev Token := Sum Key Test
def plan : List Token := keep.map Sum.inl ++ six.map Sum.inr

theorem memKeep (k) : k ∈ keep ↔ k ∈ menu ∧ k ∉ splits := by simp [keep]
theorem memSix (i) : i ∈ six := by cases i <;> rename_i x <;> cases x <;> decide

theorem count : keep.length = 82 ∧ six.length = 6 ∧ plan.length = 88 ∧ plan.Nodup := by
  refine ⟨rfl,rfl,rfl,?_⟩
  unfold plan List.Nodup
  rw [List.pairwise_append]
  refine ⟨?_,by decide,?_⟩
  · apply List.pairwise_map.mpr
    simpa [List.Nodup] using (show keep.Nodup from size.2.1.filter _)
  · intro i a j b
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp b
    simp

def edge (v : Setting) : Step → v.a.Ref × v.a.Ref
  | .first => (v.a.order,v.a.cross)
  | .second => (v.a.cross,v.a.expiry)
  | .third => (v.a.expiry,v.a.grave)

def ask (v : Setting) : Test → Prop
  | .person i => v.a.who (edge v i).1 = v.a.who (edge v i).2
  | .time i => v.a.tick (edge v i).1 < v.a.tick (edge v i).2

def law (v : Setting) : Token → Prop
  | .inl i => check v i
  | .inr i => ask v i

def asOne : Token → Key
  | .inl i => i
  | .inr (.person _) => .sameVictim
  | .inr (.time _) => .later

def enough := Canon.Enough law fragment

theorem refineOne (v : Setting) (i) (s : check v (asOne i)) : law v i := by
  cases i with
  | inl => exact s
  | inr k =>
    have h (j : Step) : adjacent v (edge v j).1 (edge v j).2 := by
      cases j
      · exact .inl ⟨rfl,rfl⟩
      · exact .inr (.inl ⟨rfl,rfl⟩)
      · exact .inr (.inr ⟨rfl,rfl⟩)
    cases k with
    | person j => exact s _ _ (h j)
    | time j => exact s _ _ (h j)

theorem together (v) : (∀ i ∈ plan, law v i) ↔ accept v menu := by
  constructor
  · intro h k m
    have g (i) : ask v i := h (.inr i) (by simp [plan,memSix])
    by_cases b : k ∈ splits
    · simp only [splits,List.mem_cons,List.not_mem_nil,or_false] at b
      rcases b with rfl|rfl
      · exact (atomize v (R := fun x y => v.a.who x = v.a.who y)).mpr
          ⟨g (.person .first),g (.person .second),g (.person .third)⟩
      · exact (atomize v (R := fun x y => v.a.tick x < v.a.tick y)).mpr
          ⟨g (.time .first),g (.time .second),g (.time .third)⟩
    exact h (.inl k) (by simp [plan,(memKeep _).mpr ⟨m,b⟩])
  · intro h i m
    apply refineOne
    apply h
    rcases List.mem_append.mp m with a|b
    · obtain ⟨k,n,rfl⟩ := List.mem_map.mp a
      exact ((memKeep _).mp n).1
    · obtain ⟨j,_,rfl⟩ := List.mem_map.mp b
      cases j <;> exact size.2.2 (by simp [asOne,replaced])

theorem same (xs) (h : enough xs) : keep.map (Sum.inl (β := Test)) ⊆ xs := by
  have a : price (xs.map asOne) := by
    intro v b
    exact h v (fun i g => refineOne v i (b _ (List.mem_map.mpr ⟨_,g,rfl⟩)))
  intro i m
  obtain ⟨k,d,rfl⟩ := List.mem_map.mp m
  obtain ⟨g,n⟩ := (memKeep _).mp d
  obtain ⟨j,t,e⟩ := List.mem_map.mp ((DirectText.exact _).mp a g)
  cases j with
  | inl k =>
    change k = _ at e
    subst k; exact t
  | inr j =>
    subst k
    cases j <;> exact (n (by simp [asOne,splits])).elim
end Basis.DirectText.Details
