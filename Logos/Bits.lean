import Std

/-! Exact sizes via inductive certificates. No list of billions of cases
is constructed. Prefixes are unconstrained. The suffix belongs to a given
small list. The size lower bound also applies to padded transcripts. -/
namespace Logos.Bits

abbrev Word := List Bool

def fill (suffixes : List Word) : Nat → List Word
  | 0 => suffixes
  | n+1 => (fill suffixes n).map (false :: ·) ++ (fill suffixes n).map (true :: ·)

theorem size (endings : List Word) (n : Nat) :
    (fill endings n).length = 2 ^ n * endings.length := by
  induction n with
  | zero => simp [fill]
  | succ n ih =>
    rw [fill,List.length_append,List.length_map,List.length_map,ih,Nat.pow_succ,
      Nat.mul_comm _ 2,Nat.mul_assoc,Nat.two_mul]

theorem no_repeat {endings : List Word} (nd : endings.Nodup) (n : Nat) :
    (fill endings n).Nodup := by
  induction n with
  | zero => exact nd
  | succ n ih =>
    have step (b : Bool) : ((fill endings n).map (b :: ·)).Nodup := by
      apply List.pairwise_map.mpr
      exact ih.imp_of_mem (fun _ _ h eq => h (List.cons.inj eq).2)
    rw [fill]
    apply List.pairwise_append.mpr
    refine ⟨step _,step _,?_⟩
    intro x hx y hy
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨v,_,rfl⟩ := List.mem_map.mp hy
    simp

theorem cons_iff (b : Bool) (t : Word) (n : Nat) (ends : List Word) :
    b::t ∈ fill ends (n+1) ↔ t ∈ fill ends n := by
  cases b <;> simp [fill]

theorem cut (w : Word) (n : Nat) (ends : List Word) :
    w ∈ fill ends n ↔ n ≤ w.length ∧ w.drop n ∈ ends := by
  induction n generalizing w with
  | zero => simp [fill]
  | succ n ih =>
    cases w with
    | nil => simp [fill]
    | cons b t => simp [cons_iff,ih]

theorem cat (w : Word) (n : Nat) (ends : List Word) (len : w.length = n) (tail : Word) :
    w ++ tail ∈ fill ends n ↔ tail ∈ ends := by
  subst n
  rw [cut,List.drop_left,List.length_append]
  simp

theorem arbitrary (w : Word) (n : Nat) : w ∈ fill [[]] n ↔ w.length = n := by
  constructor
  · intro h
    have pair := (cut _ _ _).mp h
    have same := congrArg List.length (List.mem_singleton.mp pair.2)
    rw [List.length_drop,List.length_nil] at same
    omega
  · intro h
    simpa using (cat w n [[]] h []).mpr (List.mem_singleton_self _)

/-- Assign coordinates without assuming that equal keys can take
different values. -/
theorem prescribe {xs : List String} (nd : xs.Nodup) {w : Word} (h : xs.length = w.length) :
    ∃ f : String → Bool, xs.map f = w := by
  induction xs generalizing w with
  | nil =>
    cases w with
    | nil => exact ⟨fun _ => false,rfl⟩
    | cons => contradiction
  | cons x xs ih =>
    cases w with
    | nil => contradiction
    | cons a t =>
      obtain ⟨out,rest⟩ := List.nodup_cons.mp nd
      obtain ⟨f,eq⟩ := ih rest (Nat.succ.inj h)
      let g := fun s => if s = x then a else f s
      have agree : xs.map g = xs.map f := List.map_inj_left.mpr (fun z hz =>
        if_neg (show z ≠ x from fun e => out (e ▸ hz)))
      exact ⟨g,by rw [List.map_cons,agree,eq]; simp [g]⟩

theorem included {xs ys : List Word} (nd : xs.Nodup) (sub : ∀ x ∈ xs, x ∈ ys) :
    xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨out,rest⟩ := List.nodup_cons.mp nd
    have mem := sub x (.head _)
    have small : xs.length ≤ (ys.erase x).length := by
      apply ih rest
      intro y hy
      exact (List.mem_erase_of_ne (show y ≠ x from fun e => out (e ▸ hy))).mpr
        (sub y (.tail _ hy))
    rw [List.length_erase_of_mem mem] at small
    have := List.length_pos_of_mem mem
    rw [List.length_cons]; omega

theorem capacity {xs : List Word} {n : Nat} (nd : xs.Nodup)
    (read : Word → Word) (all : ∀ x ∈ xs, ∃ msg, msg.length = n ∧ read msg = x) :
    xs.length ≤ 2 ^ n := by
  have h : xs.length ≤ ((fill [[]] n).map read).length := by
    apply included nd
    intro x hx
    obtain ⟨m,len,e⟩ := all _ hx
    exact List.mem_map.mpr ⟨m,(arbitrary _ _).mpr len,e⟩
  simpa [size] using h

end Logos.Bits
