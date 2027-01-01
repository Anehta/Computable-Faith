import Basis.Columns
namespace Basis.Weight
set_option maxHeartbeats 8400000
set_option maxRecDepth 7800


def together : List Column → Column
  | [] => fun _ => true
  | p::ps => both (together ps) p

variable (n : Nat)
def counts (ps : List Column) := ps.map (fun p => number p n)
def attainable (xs : List Nat) (t : Nat) :=
  ∃ ps, counts n ps = xs ∧ number (together ps) n = t
def valid (xs : List Nat) := ∀ a ∈ xs, a ≤ n
def least : List Nat → Nat
  | [] => n
  | a::xs => a + least xs - n
def most : List Nat → Nat
  | [] => n
  | a::xs => min a (most xs)

theorem step (a xs t) :
    attainable n (a::xs) t ↔ ∃ b, attainable n xs b ∧ pair n b a t := by
  constructor
  · rintro ⟨_|⟨p,ps⟩,e,rfl⟩
    · contradiction
    obtain ⟨rfl,rfl⟩ := List.cons.inj e
    exact ⟨_,⟨ps,rfl,rfl⟩,fits _ _ n⟩
  rintro ⟨b,⟨ps,rfl,rfl⟩,f⟩
  obtain ⟨p,g,v⟩ := select _ _ _ _ f
  exact ⟨p::ps,congrArg (· :: counts n ps) g,v⟩

theorem bounds (xs) (h : valid n xs) :
    least n xs ≤ most n xs ∧ most n xs ≤ n := by
  induction xs with
  | nil => simp [least,most]
  | cons a xs ih =>
    have v := h a (by simp)
    have u := ih (fun i m => h i (List.mem_cons_of_mem _ m))
    simp only [least,most]
    omega

theorem allTrue : number (together []) n = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [number,ih]; rfl

theorem sharp (xs) (h : valid n xs) (t) :
    attainable n xs t ↔ least n xs ≤ t ∧ t ≤ most n xs := by
  induction xs generalizing t with
  | nil =>
    simp only [least,most]
    constructor
    · rintro ⟨_|⟨p,ps⟩,_,rfl⟩
      · rw [allTrue]; omega
      contradiction
    intro e
    exact ⟨[],rfl,(allTrue n).trans (by omega)⟩
  | cons a xs ih =>
    have g : valid n xs := fun i m => h i (List.mem_cons_of_mem _ m)
    have b := bounds n xs g
    have c := h a (by simp)
    rw [step,least,most]
    constructor
    · rintro ⟨s,u,v⟩
      have p := (ih g s).mp u
      unfold pair at v
      omega
    intro u
    exact ⟨max t (least n xs),(ih g _).mpr (by omega),by unfold pair; omega⟩

theorem possible (xs) (h : valid n xs) :
    attainable n xs (least n xs) ∧ attainable n xs (most n xs) := by
  have b := (bounds n xs h).1
  exact ⟨(sharp n xs h _).mpr ⟨Nat.le_refl _,b⟩,
    (sharp n xs h _).mpr ⟨b,Nat.le_refl _⟩⟩

theorem complement (xs) (h : valid n xs) :
    least n xs = n - (xs.map (n - ·)).sum := by
  induction xs with
  | nil => simp [least]
  | cons a xs ih =>
    have c := h a (by simp)
    have d := ih (fun i m => h i (List.mem_cons_of_mem _ m))
    simp only [least,d,List.map_cons,List.sum_cons]
    omega

theorem nonzero (xs) (hn : 0 < n) : 0 < most n xs ↔ ∀ a ∈ xs, 0 < a := by
  induction xs with
  | nil => simp [most,hn]
  | cons a xs ih =>
    simp only [most,List.forall_mem_cons,← ih]
    omega

end Basis.Weight
