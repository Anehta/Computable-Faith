import Eidos.Change

/-! A clock tick is one application of the same endomap. -/
namespace Eidos.Step
universe u v
variable {X : Type u} {Y : Type v}

def it (f : X → X) (x : X) : Nat → X
  | 0 => x
  | n + 1 => f (it f x n)

def Map (f : X → X) (g : Y → Y) (p : X → Y) := ∀ x, p (f x) = g (p x)
def Repeat (f : X → X) (x : X) := ∃ i j, i < j ∧ it f x i = it f x j
def Returns (f : X → X) (x : X) := ∃ n, 0 < n ∧ it f x n = x
def Fresh (f : X → X) (x : X) (k : Nat) := ¬ Returns f (it f x k)

theorem add (f : X → X) (x : X) (a b : Nat) : it f x (a+b) = it f (it f x a) b := by
  induction b with
  | zero => rfl
  | succ b ih => exact congrArg f ih

theorem move {f : X → X} {x : X} {i j : Nat}
    (h : it f x i = it f x j) (n) : it f x (i+n) = it f x (j+n) := by
  rw [add,h,add]

theorem push {f : X → X} {g : Y → Y} {p : X → Y}
    (h : Map f g p) (x n) : p (it f x n) = it g (p x) n := by
  induction n with
  | zero => rfl
  | succ n ih => exact (h _).trans (congrArg _ ih)

theorem count (n) : it Nat.succ 0 n = n := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg Nat.succ ih

theorem injective {f : X → X} (i : Inj f) (n) : Inj (fun x => it f x n) := by
  induction n with
  | zero => exact fun ⦃_ _⦄ h => h
  | succ n ih => exact fun ⦃_ _⦄ h => ih (i h)

theorem forward {f : X → X} {x : X} {a b : Nat} (r : Returns f (it f x a))
    (ab : a ≤ b) : Returns f (it f x b) := by
  obtain ⟨p,pos,rep⟩ := r
  refine ⟨p,pos,?_⟩
  rw [← add] at rep ⊢
  have eq := move rep (b-a)
  rwa [show a+p+(b-a)=b+p by omega,show a+(b-a)=b by omega] at eq

theorem no_early_repeat {f : X → X} {x : X} {k i j} (h : Fresh f x k)
    (ik : i ≤ k) (lt : i < j) : it f x i ≠ it f x j := by
  intro eq
  apply h
  apply forward _ ik
  refine ⟨j-i,by omega,?_⟩
  rw [← add,show i+(j-i)=j by omega,eq]

theorem cycle {f : X → X} {x : X} (i : Inj f) :
    Repeat f x ↔ Returns f x := by
  constructor
  · rintro ⟨a,b,ab,eq⟩
    refine ⟨b-a,by omega,injective i a ?_⟩
    change it f (it f x (b-a)) a = it f x a
    rw [← add,show b-a+a=b by omega,eq]
  · rintro ⟨n,h,eq⟩
    exact ⟨0,n,h,eq.symm⟩

theorem far {f : X → X} {x : X} (r : Returns f x) (after : Nat) :
    ∃ n, after < n ∧ it f x n = x := by
  obtain ⟨p,pos,h⟩ := r
  induction after with
  | zero => exact ⟨p,pos,h⟩
  | succ a ih =>
    obtain ⟨n,lt,e⟩ := ih
    exact ⟨n+p,by omega,by rw [add,e,h]⟩

theorem rare {f : X → X} {x : X} (i : Inj f) (k : Nat) :
    Fresh f x k ↔ Inj (it f x) := by
  constructor
  · intro h a b e
    have no : ¬ Repeat f x := fun t => h (forward (a := 0) ((cycle i).mp t) (Nat.zero_le _))
    rcases Nat.lt_trichotomy a b with lt|eq|gt
    · exact False.elim (no ⟨_,_,lt,e⟩)
    · exact eq
    · exact False.elim (no ⟨_,_,gt,e.symm⟩)
  · intro inj
    rintro ⟨n,pos,h⟩
    rw [← add] at h
    have := inj h
    omega

end Eidos.Step
