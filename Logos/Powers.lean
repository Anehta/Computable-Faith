import Logos.Rank

/-!
Tensor products with the row indices grouped together, and the column
indices grouped together. Local perturbations are allowed BEFORE taking
their tensor product. We do not claim a result for arbitrary perturbations
of the final tensor power.
-/
namespace Logos.Powers
open Rank Finite Tensor

variable {X Y Z : Type}

def grid (xs : List X) (ys : List Y) :=
  xs.flatMap (fun x => ys.map (Prod.mk x))

theorem grid_size (xs : List X) (ys : List Y) :
    (grid xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [grid]
  | cons x xs ih =>
    change ((ys.map (Prod.mk x)) ++ grid xs ys).length = _
    rw [List.length_append,List.length_map,ih,List.length_cons,Nat.succ_mul,Nat.add_comm]

theorem grid_mem {xs : List X} {ys : List Y} (p : X × Y) :
    p ∈ grid xs ys ↔ p.1 ∈ xs ∧ p.2 ∈ ys := by
  constructor
  · intro mem
    obtain ⟨x,hx,h⟩ := List.mem_flatMap.mp mem
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
    exact ⟨hx,hy⟩
  · exact fun h => List.mem_flatMap.mpr ⟨p.1,h.1,List.mem_map.mpr ⟨p.2,h.2,rfl⟩⟩

theorem grid_distinct {xs : List X} {ys : List Y} (xd : xs.Nodup) (yd : ys.Nodup) :
    (grid xs ys).Nodup := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    obtain ⟨out,rest⟩ := List.nodup_cons.mp xd
    change (ys.map (Prod.mk x) ++ grid xs ys).Pairwise (· ≠ ·)
    refine List.pairwise_append.mpr ⟨?_,ih rest,?_⟩
    · apply List.pairwise_map.mpr
      simpa [List.Nodup] using yd
    · intro p hp q hq eq
      subst q
      obtain ⟨y,_,rfl⟩ := List.mem_map.mp hp
      exact out ((grid_mem _).mp hq).1

def product (r : Roster X) (s : Roster Y) : Roster (X × Y) where
  nodes := grid r.nodes s.nodes
  complete p := (grid_mem p).mpr ⟨r.complete _,s.complete _⟩
  distinct := grid_distinct r.distinct s.distinct

theorem over_append (xs ys : List X) (f : X → Int) :
    sum (xs++ys) f = sum xs f + sum ys f := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih => simp [sum,ih,Int.add_assoc]

theorem over_map (xs : List X) (f : X → Y) (g : Y → Int) :
    sum (xs.map f) g = sum xs (fun i => g (f i)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sum,List.map_cons,ih]

theorem over_grid (xs : List X) (ys : List Y) (f : X × Y → Int) :
    sum (grid xs ys) f = sum xs (fun i => sum ys (fun j => f (i,j))) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change sum (ys.map (Prod.mk x) ++ grid xs ys) f = _
    rw [over_append,over_map,ih,sum]

def kron (a : X → X → Int) (b : Y → Y → Int) (i j : X × Y) :=
  a i.1 j.1 * b i.2 j.2

def Full (r : Roster X) (a : X → X → Int) := Independent r.nodes r.nodes a

theorem product_full {r : Roster X} {s : Roster Y} {a : X → X → Int} {b : Y → Y → Int}
    (ha : Full r a) (hb : Full s b) : Full (product r s) (kron a b) := by
  intro u relation p _
  let v := fun (j : Y) (x : X) => sum s.nodes (fun y => u (x,y) * b y j)
  have outer (j : Y) (i : X) : sum r.nodes (fun x => v j x * a x i) = 0 := by
    have e := relation (i,j) ((product r s).complete _)
    change sum (grid r.nodes s.nodes) _ = 0 at e
    rw [over_grid] at e
    refine Eq.trans (agree r.nodes ?_) e
    intro x _
    unfold v
    rw [← mul_right]
    exact agree _ (fun y _ => by change u (x,y) * b y j * a x i = u (x,y) * (a x i * b y j); ac_rfl)
  have inner (x : X) (j : Y) : v j x = 0 :=
    ha (v j) (fun i _ => outer j i) x (r.complete x)
  exact hb (fun y => u (p.1,y)) (fun j _ => inner p.1 j) p.2 (s.complete p.2)

def Word (X : Type) : Nat → Type
  | 0 => Unit
  | k+1 => X × Word X k

def roster (r : Roster X) : (k : Nat) → Roster (Word X k)
  | 0 => ⟨[()],fun i => by cases i; simp,by simp⟩
  | k+1 => product r (roster r k)

def power (a : X → X → Int) : (k : Nat) → Word X k → Word X k → Int
  | 0 => fun _ _ => 1
  | k+1 => kron a (power a k)

theorem word_count (r : Roster X) (k : Nat) :
    (roster r k).nodes.length = r.nodes.length ^ k := by
  induction k with
  | zero => simp [roster]
  | succ k ih =>
    change (grid r.nodes (roster r k).nodes).length = _
    rw [grid_size,ih,Nat.pow_succ,Nat.mul_comm]

theorem power_full {r : Roster X} {a : X → X → Int} (ha : Full r a) (k : Nat) :
    Full (roster r k) (power a k) := by
  induction k with
  | zero =>
    intro u h i _
    have z := h () (by simp [roster])
    cases i
    simpa [roster,power,sum] using z
  | succ k ih => exact product_full ha ih

def ExactCost (r : Roster X) (m : X → X → Int) (n : Nat) :=
  (∃ Z : Type, ∃ zs : List Z, zs.length = n ∧ Factors r.nodes r.nodes zs m) ∧
  ∀ (Z : Type) (zs : List Z), Factors r.nodes r.nodes zs m → n ≤ zs.length

theorem power_cost {r : Roster X} {a : X → X → Int} (ha : Full r a) (k : Nat) :
    ExactCost (roster r k) (power a k) (r.nodes.length ^ k) := by
  classical
  rw [← word_count r k]
  exact ⟨⟨_,_,rfl,direct _ _ _⟩,fun _ _ h => cost (roster r k).distinct (power_full ha k) h⟩

theorem anonymous_powers [DecidableEq X] (r : Roster X) (a : X → X → Int)
    (sym : Subject.Anonymous a) (positive : ∀ i j, 0 ≤ a i j)
    (i j : X) (unequal : a i i ≠ a i j) (k : Nat) :
    ExactCost (roster r k) (power a k) (r.nodes.length ^ k) := by
  have ne : i ≠ j := fun e => unequal (by rw [e])
  have nonzero := mass_nonzero r ne _ _ (positive _ _) (positive _ _) unequal
  have free : Full r a := by
    have h := full r _ _ unequal nonzero
    rw [(Subject.classification a ne).mp sym]
    exact h
  exact power_cost free k

def entries (m : Block) : Bool → Bool → Int
  | false,false => m.a
  | false,true => m.b
  | true,false => m.c
  | true,true => m.d

theorem nonsingular_rows {m : Block} (nz : det m ≠ 0) : Full pair (entries m) := by
  intro u relation i _
  have first := relation false (by decide)
  have second := relation true (by decide)
  simp only [pair,sum,entries,Int.add_zero] at first second
  cases i with
  | false =>
    have e : u false * det m = 0 := calc
      _ = (u false * m.a + u true * m.c) * m.d -
          (u false * m.b + u true * m.d) * m.c := by
          unfold det
          rw [Int.mul_sub, Int.add_mul, Int.add_mul, Int.mul_assoc,
            Int.mul_assoc, Int.mul_assoc, Int.mul_assoc,Int.mul_comm m.d m.c]
          omega
      _ = 0 := by rw [first,second]; simp
    exact (Int.mul_eq_zero.mp e).resolve_right nz
  | true =>
    have e : u true * det m = 0 := calc
      _ = (u false * m.b + u true * m.d) * m.a -
          (u false * m.a + u true * m.c) * m.b := by
          unfold det
          rw [Int.mul_sub, Int.add_mul, Int.add_mul, Int.mul_assoc,
            Int.mul_assoc, Int.mul_assoc, Int.mul_assoc, Int.mul_comm m.b m.a,
            Int.mul_comm m.d m.a, Int.mul_comm m.c m.b]
          omega
      _ = 0 := by rw [first,second]; simp
    exact (Int.mul_eq_zero.mp e).resolve_right nz

/-- Exact cost for a tensor power of a locally perturbed two-person table.
A single copy of each index is jointly encoded across all k factors. -/
theorem robust_power {m e : Block} {q : Int} {H E : Nat} (big : Small m H)
    (tiny : Small e E) (visible : tolerance H E < (det m).natAbs)
    (separated : (det m).natAbs + tolerance H E < q.natAbs) (z : Block) (k : Nat) :
    ExactCost (roster pair k) (power (entries (add (add m e) (scale q z))) k) (2^k) :=
  power_cost (nonsingular_rows (two_error_nonsingular big tiny visible separated z)) k

theorem doubled {e : Block} (noise : Small e 1) (z : Block) (k : Nat) :
    ExactCost (roster pair k)
      (power (entries (add (add (diagonal 16 4) e) (scale (2^9) z))) k) (2^k) :=
  robust_power (H := 16) (by unfold Small diagonal; decide)
    noise (by decide) (by decide) z k

theorem constant_power (c : Int) (k : Nat) (i j : Word X k) :
    power (fun _ _ : X => c) k i j = c ^ k := by
  induction k with
  | zero => exact (Int.pow_zero c).symm
  | succ k ih =>
    change c * power (fun _ _ : X => c) k i.2 j.2 = _
    rw [ih,Int.pow_succ,Int.mul_comm]

theorem no_distinction (r : Roster X) (c : Int) (k : Nat) :
    Factors (roster r k).nodes (roster r k).nodes [()] (power (fun _ _ : X => c) k) :=
  one_suffices _ _ (fun i j => (constant_power _ _ _ _).trans (constant_power c k i j).symm)

end Logos.Powers
