import Basis.LastDay
/-! A calendar is hypothetical. Positive and negative calibration
are separate charges. No subject, belief or actual title in these
conditions. A loss of one day is local. Infinite loss is not assumed. -/
namespace Basis.Verdict
set_option maxHeartbeats 5500000
set_option maxRecDepth 5800

abbrev Calendar := Nat → Prop
abbrev Rule (X : Type) := X → Calendar → Prop
def full : Calendar := fun _ => True
def blank : Calendar := fun _ => False
def atLeast (a b : Calendar) := ∃ n, ∀ t, n ≤ t → a t → b t
def lasts (a : Calendar) := ∃ n, ∀ t, n ≤ t → a t
def returns (a : Calendar) := ∀ n, ∃ t, n ≤ t ∧ a t
def bounded (a : Calendar) := ∃ n, ∀ t, n ≤ t → ¬a t
def cut (a : Calendar) (n : Nat) : Calendar := fun t => a t ∧ n ≤ t

theorem never (a) : ¬ returns a ↔ bounded a := by
  let r := fun (_ : Unit) => a
  exact (not_congr (LastDay.criterion r ()).symm).trans (LastDay.stopped r ())

theorem beyond (a) (h : lasts a) : returns a := by
  obtain ⟨t,f⟩ := h
  exact fun n => ⟨n+t,by omega,f _ (by omega)⟩

variable {X : Type} (f : Rule X)
def neutral := ∀ x y a, f x a → f y a
def growth := ∀ x a b, (∀ t, a t → b t) → f x a → f x b
def single := ∀ x a d, f x a → f x (fun t => a t ∧ t ≠ d)
def positive := ∃ x a, f x a
def negative := ∃ x a, ¬ f x a
def regular := neutral f ∧ growth f ∧ single f
def standard := regular f ∧ positive f ∧ negative f

theorem drop (h : growth f) (g : single f) (x a) (p : f x a) (n) : f x (cut a n) := by
  induction n with
  | zero => exact h x a _ (fun _ q => ⟨q,Nat.zero_le _⟩) p
  | succ n ih =>
    apply h _ _ _ _ (g _ _ n ih)
    rintro t ⟨⟨e,u⟩,v⟩
    exact ⟨e,by omega⟩

theorem monotone : regular f ↔ ∀ x y a b, atLeast a b → f x a → f y b := by
  constructor
  · rintro ⟨u,v,w⟩ x y a b ⟨n,g⟩ p
    exact u _ y b (v _ _ _ (fun t h => g t h.2 h.1) (drop _ v w x a p n))
  · intro h
    exact ⟨fun x y a => h x y a a ⟨0,fun _ _ => id⟩,
      fun x a b e => h x x a b ⟨0,fun t _ => e t⟩,
      fun x a d => h x x a _ ⟨d+1,fun t n q => ⟨q,by omega⟩⟩⟩

theorem truth (h : regular f) (x a) (m : lasts a) : positive f ↔ f x a := by
  obtain ⟨n,e⟩ := m
  exact ⟨fun ⟨y,b,q⟩ => (monotone _).mp h y x b a ⟨n,fun t p _ => e t p⟩ q,
    fun p => ⟨x,a,p⟩⟩

theorem refusal (h : regular f) (x a) (m : bounded a) : negative f ↔ ¬f x a := by
  obtain ⟨n,e⟩ := m
  refine ⟨fun ⟨y,b,q⟩ p => q ((monotone _).mp h x y a b ?_ p),fun p => ⟨x,a,p⟩⟩
  exact ⟨n,fun t d r => (e t d r).elim⟩

theorem characterize (x : X) :
    standard f ↔ (∀ i j a b, atLeast a b → f i a → f j b) ∧ f x full ∧ ¬ f x blank := by
  constructor
  · rintro ⟨h,u,v⟩
    exact ⟨(monotone _).mp h,(truth _ h _ _ ⟨0,fun _ _ => trivial⟩).mp u,
      (refusal _ h _ _ ⟨0,fun _ _ => id⟩).mp v⟩
  · rintro ⟨h,u,v⟩
    exact ⟨(monotone _).mpr h,⟨_,_,u⟩,⟨_,_,v⟩⟩

theorem must (h : standard f) (x a) (e : lasts a) : f x a :=
  (truth _ h.1 x a e).mp h.2.1

theorem can (h : standard f) (x a) (p : f x a) : returns a := by
  apply Classical.byContradiction
  intro g
  exact (refusal _ h.1 x a ((never _).mp g)).mp h.2.2 p

end Basis.Verdict
