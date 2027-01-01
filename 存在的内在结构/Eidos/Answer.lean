import Eidos.Symmetry

/-!
Recover a point from a way of answering arbitrary predicates at a fixed type.
This does not assert that every predicate is physically decidable or that
there is a privileged, actual or conscious answerer.
-/
namespace Eidos.Answer
abbrev Desk (X : Type) := (X → Prop) → Prop
variable {X : Type} {A : Desk X}
def Denial (A : Desk X) := ∀ p, A (fun x => ¬ p x) ↔ ¬ A p
def Monotone (A : Desk X) := ∀ p q, (∀ x, p x → q x) → A p → A q
def Joins (A : Desk X) :=
  ∀ (I : Type) (q : I → X → Prop), A (fun x => ∃ i, q i x) ↔ ∃ i, A (q i)
def Says (A : Desk X) (x : X) := ∀ p, A p ↔ p x
def Hit (A : Desk X) := ∃ x, A (fun y => y = x)

theorem order (h : Joins A) : Monotone A := by
  intro p q imp a
  let r := fun b : Bool => if b then p else q
  have e : (fun x => ∃ i, r i x) = q := by
    funext x
    apply propext
    constructor
    · rintro ⟨b,hb⟩
      cases b
      · exact hb
      · exact imp x hb
    · exact fun z => ⟨false,z⟩
  have u : A (fun x => ∃ i, r i x) := (h Bool r).mpr ⟨true,a⟩
  rwa [e] at u

theorem pinpoint (n : Denial A) (m : Monotone A) {x : X}
    (yes : A (fun y => y = x)) : Says A x := by
  intro p
  constructor
  · intro r
    apply Classical.byContradiction
    intro no
    exact (n p).mp (m (fun y => y = x) _ (fun _ e => e.symm ▸ no) yes) r
  · exact fun px => m (fun y => y = x) _ (fun _ e => e.symm ▸ px) yes

theorem identifiable {x y : X} (a : Says A x) (b : Says A y) : x = y :=
  (a (fun z => z = y)).mp ((b _).mpr rfl)

theorem exact_point (n : Denial A) (m : Monotone A) :
    Hit A ↔ One (Says A) := by
  constructor
  · rintro ⟨x,yes⟩
    exact ⟨x,pinpoint n m yes,fun _ b => identifiable b (pinpoint n m yes)⟩
  · rintro ⟨x,p,_⟩
    exact ⟨x,(p _).mpr rfl⟩

theorem coverage (n : Denial A) (j : Joins A) : Hit A := by
  have bot : ¬ A (fun _ => False) := by
    intro a
    have t := order j _ (fun _ => ¬ False) (fun _ h => h.elim) a
    exact (n _).mp t a
  have top := (n _).mpr bot
  let q (x y : X) := y = x
  have all : A (fun y => ∃ x, q x y) := order j _ _ (fun y _ => ⟨y,rfl⟩) top
  exact (j X q).mp all

theorem representation (A : Desk X) : Denial A ∧ Joins A ↔ One (Says A) := by
  constructor
  · rintro ⟨n,j⟩
    exact (exact_point n (order j)).mp (coverage n j)
  · rintro ⟨x,r,_⟩
    constructor
    · intro p; rw [r,r]
    · intro I p; rw [r]; exact exists_congr fun i => (r (p i)).symm

def Neutral (A : Desk X) := ∀ (e : Iso X X) p, A (p ∘ e.go) ↔ A p

theorem no_privilege (X : Type) :
    (∃ A : Desk X, Denial A ∧ Joins A ∧ Neutral A) ↔ One (fun _ : X => True) := by
  constructor
  · rintro ⟨A,n,j,t⟩
    obtain ⟨x,r,_⟩ := (representation A).mp ⟨n,j⟩
    refine ⟨x,trivial,fun y _ => ?_⟩
    obtain ⟨e,ey,_,_⟩ := Symmetry.swap x y
    have a := (t e (fun z => z = x)).mpr ((r _).mpr rfl)
    exact ey.symm.trans ((r ((fun z => z = x) ∘ e.go)).mp a)
  · rintro ⟨x,_,u⟩
    refine ⟨fun p => p x,fun _ => Iff.rfl,fun _ _ => Iff.rfl,fun e p => ?_⟩
    change p (e.go x) ↔ p x
    rw [u (e.go x) trivial]

theorem diagonal (c : X → X → Prop) : ¬ Onto c := by
  intro onto
  obtain ⟨x,h⟩ := onto (fun y => ¬ c y y)
  exact iff_not_self (Iff.of_eq (congrFun h x))

end Eidos.Answer
