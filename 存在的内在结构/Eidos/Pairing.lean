import Eidos.Symmetry

/-! A binary operation, with no numerical hypothesis other than possible
multiplicity. Commutativity and equivariance are independent extra conditions.
The output is an element of the input type. There is no theological predicate.
-/
namespace Eidos.Pairing
universe u
variable {X : Type u}

abbrev Op (X : Type u) := X → X → X
def Comm (b : Op X) := ∀ x y, b x y = b y x
def Neutral (b : Op X) :=
  ∀ (e : Iso X X) x y, b (e.go x) (e.go y) = e.go (b x y)
def Law (b : Op X) := Comm b ∧ Neutral b
def Many (X : Type u) := ∃ x y : X, x ≠ y
def Trio (x y z : X) := x ≠ y ∧ z ≠ x ∧ z ≠ y ∧ ∀ t, t = x ∨ t = y ∨ t = z
def Three (X : Type u) := ∃ x y z : X, Trio x y z
def Returns (x y z : X) := (x = y ∧ z = x) ∨ (x ≠ y ∧ z ≠ x ∧ z ≠ y)
variable {b : Op X} {x y z : X}

theorem neither (h : Law b) (d : x ≠ y) : b x y ≠ x ∧ b x y ≠ y := by
  obtain ⟨e,ex,ey,_⟩ := Symmetry.swap x y
  have fix := h.2 e x y
  rw [ex,ey,h.1 y x] at fix
  constructor
  · intro l
    rw [l,ex] at fix
    exact d fix
  · intro r
    rw [r,ey] at fix
    exact d fix.symm

theorem no_fourth (n : Neutral b) (h : z ≠ x) (k : z ≠ y)
    (c : b x y ≠ x) (d : b x y ≠ y) : z = b x y := by
  obtain ⟨e,ez,_,keep⟩ := Symmetry.swap (b x y) z
  have r := n e x y
  rw [keep x (Ne.symm c) (Ne.symm h),keep y (Ne.symm d) (Ne.symm k),ez] at r
  exact r.symm

theorem trio (h : Law b) (d : x ≠ y) : Trio x y (b x y) := by
  obtain ⟨l,r⟩ := neither h d
  refine ⟨d,l,r,fun t => ?_⟩
  by_cases a : t = x
  · exact .inl a
  by_cases c : t = y
  · exact .inr (.inl c)
  · exact .inr (.inr (no_fourth h.2 a c l r))

theorem size (h : Law b) (m : Many X) : Three X := by
  obtain ⟨x,y,d⟩ := m
  exact ⟨x,y,_,trio h d⟩

theorem diagonal (h : Law b) (x) : b x x = x := by
  by_cases p : b x x = x
  · exact p
  have a := (neither h (Ne.symm p)).1
  have r := (neither h (Ne.symm p)).2
  exact False.elim (r (no_fourth h.2 a a p p))

theorem value (h : Law b) (x y) : Returns x y (b x y) := by
  by_cases d : x = y
  · subst y; exact .inl ⟨rfl,diagonal h _⟩
  · exact .inr ⟨d,neither h d⟩

theorem determined (h : Law b) {c : Op X} (g : Law c) : b = c := by
  funext x y
  by_cases d : x = y
  · subst y; rw [diagonal h,diagonal g]
  · have l := neither h d
    have r := neither g d
    exact no_fourth g.2 l.1 l.2 r.1 r.2

theorem recovers (h : Law b) (x y) : b x (b x y) = y := by
  by_cases d : x = y
  · subst y; rw [diagonal h,diagonal h]
  · have z := neither h d
    have r := neither h (Ne.symm z.1)
    exact (no_fourth h.2 (Ne.symm d) (Ne.symm z.2) r.1 r.2).symm

theorem nonassoc (h : Law b) (m : Many X) :
    ¬ ∀ x y z, b (b x y) z = b x (b y z) := by
  obtain ⟨x,y,d⟩ := m
  intro a
  have r := a x x y
  rw [diagonal h,recovers h] at r
  exact (neither h d).2 r

theorem no_anchor (h : Law b) (m : Many X) (x : X) :
    ∃ e : Iso X X, (∀ a c, b (e.go a) (e.go c) = e.go (b a c)) ∧ e.go x ≠ x := by
  obtain ⟨a,c,d⟩ := m
  have ne : ¬ ∀ e : Iso X X, e.go x = x := fun all =>
    d ((((Symmetry.no_favorite x).mp all) a).trans (((Symmetry.no_favorite x).mp all) c).symm)
  obtain ⟨e,r⟩ := Classical.not_forall.mp ne
  exact ⟨e,h.2 e,r⟩

end Eidos.Pairing
