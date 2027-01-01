import Basis.ThreeMoves
/-! Two contrasts are calculated, not conflated. First test each
general law. Then split it into independent local implications and
test the final step of every minimal proof. -/
namespace Basis.SixCases
set_option maxHeartbeats 4500000
set_option maxRecDepth 5000

variable (v : Answer)
def laws := ∀ j, principle v j

theorem steps : laws v ↔ ∀ i, arrow v i :=
  ⟨fun p i => p _ i rfl,fun h _ i _ => h i⟩

theorem finish (a : v .first) (p : laws v) : v .finalBoth :=
  (steps v).mp p .f1 ((steps v).mp p .s1 ((steps v).mp p .d0 a))

def test : Move → Case
  | .throne => .chair
  | .spirit => .aided
  | .final => .finalOnly

def exceptOne (k) := ∀ i, i ≠ k → principle v i

theorem cost (h : v .first) (k) (g : exceptOne v k) :
    principle v k ↔ v (test k) := by
  cases k with
  | throne =>
    have a := g .spirit (by decide)
    refine ⟨fun p => p .d0 rfl h,?_⟩
    intro y i d
    cases i <;> first | contradiction | exact fun _ => y | exact fun _ => a .s1 rfl y
  | spirit =>
    have a := g .throne (by decide)
    have c := g .final (by decide)
    refine ⟨fun p => p .s0 rfl h,?_⟩
    intro y i d
    have b := a .d1 rfl y
    cases i <;> first | contradiction | exact fun _ => y | exact fun _ => b |
      exact fun _ => c .f1 rfl b
  | final =>
    have a := g .throne (by decide)
    have c := g .spirit (by decide)
    refine ⟨fun p => p .f0 rfl (a .d0 rfl h),?_⟩
    intro y i d
    cases i <;> first | contradiction | exact fun _ => y | exact fun _ => c .s2 rfl y

def changeOne (k : Move) : Answer := fun i => i ≠ test k
theorem inessential (k : Move) :
    changeOne k .first ∧ changeOne k .finalBoth ∧ exceptOne (changeOne k) k ∧ ¬principle (changeOne k) k := by
  have a : changeOne k .first := by cases k <;> simp [changeOne,test]
  have p : exceptOne (changeOne k) k := by
    intro i n j m _ e
    change head j = test k at e
    subst i
    exact n (by cases j <;> cases k <;> first | rfl | contradiction)
  exact ⟨a,by cases k <;> simp [changeOne,test],p,fun g => ((cost _ a k p).mp g) rfl⟩

def without (k) := edges.filter (fun j => decide (line j ≠ k))

theorem cannotOmit (k : Move) :
    solution (without k) .first ∧ ¬solution (without k) .finalBoth ∧
      exceptOne (solution (without k)) k := by
  refine ⟨trivial,?_,?_⟩
  · cases k <;> simp [solution,without,edges,line]
  · rintro _ n i rfl
    exact permits _ i (List.mem_filter.mpr ⟨entries.2.2.1 i,decide_eq_true n⟩)

theorem finalTable (q : v .first) (a : principle v .throne) (s : principle v .spirit) :
    (principle v .final ↔ v .finalOnly) ∧ (v .finalOnly → v .finalBoth) := by
  refine ⟨cost _ q _ ?_,s .s2 rfl⟩
  intro k n
  cases k <;> first | exact a | exact s | contradiction

theorem localTest (s : List Edge) (d : forces s) (i) (bad : ¬forces (s.erase i)) :
    (∀ y : Answer, y .first → accepts y (s.erase i) → (arrow y i ↔ y .finalBoth)) ↔
      head i = .finalBoth := by
  have restore (y : Answer) (p : y .first) (g : accepts y (s.erase i)) (u : arrow y i) :
      y .finalBoth := by
    apply d y p
    intro j m
    by_cases z : j = i
    · exact z.symm ▸ u
    · exact g j ((List.mem_erase_of_ne z).mpr m)
  constructor
  · intro a
    apply Classical.byContradiction
    intro n
    apply bad
    intro y p b
    let z := fun j => y j ∨ j = .finalBoth
    have g : accepts z (s.erase i) := by
      intro j m q
      have r : y (tail j) := q.resolve_right (by cases j <;> decide)
      exact .inl (b _ m r)
    have l := (a z (.inl p) g).mpr (.inr rfl)
    apply restore y p b
    exact fun u => (l (.inl u)).resolve_right n
  · intro e y p g
    exact ⟨restore y p g,fun w _ => e.symm ▸ w⟩

theorem terminal (i) : head i = .finalBoth ↔ i = .s2 ∨ i = .f1 := by
  cases i <;> decide

end Basis.SixCases
