import Eidos.Change

/-! Only bijections of a fixed underlying set are used here. -/
namespace Eidos.Symmetry
universe u
variable {X : Type u}

theorem swap (x y : X) :
    ∃ e : Iso X X, e.go x = y ∧ e.go y = x ∧ ∀ z, z ≠ x → z ≠ y → e.go z = z := by
  classical
  let f := fun z => if z = x then y else if z = y then x else z
  have fx : f x = y := by simp [f]
  have fy : f y = x := by by_cases h : y = x <;> simp [f,h]
  have keep (z) (a : z ≠ x) (b : z ≠ y) : f z = z := by simp [f,a,b]
  have h (z) : f (f z) = z := by
    by_cases a : z = x
    · rw [a,fx,fy]
    by_cases b : z = y
    · rw [b,fy,fx]
    · rw [keep _ a b,keep _ a b]
  exact ⟨⟨f,f,h,h⟩,fx,fy,keep⟩

theorem pair {x y a b : X} (d : x ≠ y) (ab : a ≠ b) :
    ∃ e : Iso X X, e.go x = a ∧ e.go y = b := by
  obtain ⟨e,ex,_,_⟩ := swap x a
  obtain ⟨f,fy,_,keep⟩ := swap (e.go y) b
  have diff : a ≠ e.go y := fun h => d (e.injective (ex.trans h))
  let g : Iso X X := ⟨f.go ∘ e.go,e.back ∘ f.back,
    fun z => (by simp [Function.comp,f.left,e.left]),
    fun z => (by simp [Function.comp,f.right,e.right])⟩
  exact ⟨g,(congrArg f.go ex).trans (keep a diff ab),fy⟩

def Neutral (R : X → X → Prop) :=
  ∀ (e : Iso X X) x y, R x y ↔ R (e.go x) (e.go y)

def Kind (R : X → X → Prop) :=
  (∀ x y, ¬ R x y) ∨ (∀ x y, R x y ↔ x = y) ∨
  (∀ x y, R x y ↔ x ≠ y) ∨ (∀ x y, R x y)

theorem equal_cases {R : X → X → Prop} (h : Neutral R) (x a : X) :
    R x x ↔ R a a := by
  obtain ⟨e,ex,_,_⟩ := swap x a
  simpa only [ex] using h e x x

theorem distinct_cases {R : X → X → Prop} (h : Neutral R)
    {x y a b : X} (d : x ≠ y) (ab : a ≠ b) : R x y ↔ R a b := by
  obtain ⟨e,ex,ey⟩ := pair d ab
  simpa only [ex,ey] using h e x y

theorem classification (R : X → X → Prop) : Neutral R ↔ Kind R := by
  constructor
  · intro h
    by_cases diag : ∃ x, R x x
    · obtain ⟨a,ha⟩ := diag
      have d (x) : R x x := (equal_cases h a x).mp ha
      by_cases outer : ∃ x y, x ≠ y ∧ R x y
      · obtain ⟨x,y,xy,r⟩ := outer
        refine Or.inr (Or.inr (Or.inr (fun a b => ?_)))
        by_cases ab : a = b
        · subst b; exact d a
        · exact (distinct_cases h xy ab).mp r
      · exact Or.inr (Or.inl (fun x y =>
          ⟨fun r => Classical.byContradiction fun n => outer ⟨x,y,n,r⟩,fun e => e ▸ d x⟩))
    · by_cases outer : ∃ x y, x ≠ y ∧ R x y
      · obtain ⟨x,y,xy,r⟩ := outer
        exact Or.inr (Or.inr (Or.inl (fun a b =>
          ⟨fun t e => diag ⟨a,e.symm ▸ t⟩,fun ab => (distinct_cases h xy ab).mp r⟩)))
      · refine Or.inl (fun x y t => ?_)
        by_cases e : x = y
        · subst y; exact diag ⟨x,t⟩
        · exact outer ⟨x,y,e,t⟩
  · intro k e x y
    have same : x = y ↔ e.go x = e.go y := ⟨congrArg _,fun t => e.injective t⟩
    rcases k with n|d|o|a
    · simp [n]
    · rw [d,d,same]
    · rw [o,o,Ne,Ne,same]
    · simp [a]

theorem mirror {R : X → X → Prop} (h : Neutral R) (x y) : R x y ↔ R y x := by
  obtain ⟨e,ex,ey,_⟩ := swap x y
  simpa only [ex,ey] using h e x y

theorem no_strict {R : X → X → Prop} (h : Neutral R)
    (strict : ∀ x y, R x y → ¬ R y x) (x y) : ¬ R x y :=
  fun r => strict x y r ((mirror h x y).mp r)

theorem no_favorite (x : X) : (∀ e : Iso X X, e.go x = x) ↔ ∀ y, y = x := by
  constructor
  · intro h y
    obtain ⟨e,ex,_,_⟩ := swap x y
    exact ex.symm.trans (h e)
  · exact fun h _ => h _

end Eidos.Symmetry
