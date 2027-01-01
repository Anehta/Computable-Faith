import Canon.Antichain

/-! A sharp two-dimensional price. A0 is booked separately.
Capping direct assumptions and capping the number of clauses are different. -/
namespace Canon.Menu.Paths

def isArticle : Choice → Bool
  | .item _ => true
  | _ => false
def direct (xs : Selection) := (xs.filter isArticle).length

abbrev Clean (protect : Bool) (xs : Selection) :=
  protect = true → Choice.item .t17 ∉ xs ∧ Choice.item .t18 ∉ xs

def price (protect : Bool) (n : Nat) :=
  if n ≤ 24 then 38
  else if protect then (if n = 25 then 36 else 35)
  else if n = 25 then 33 else if n = 26 then 31 else if n = 27 then 30 else 29

def Budget (protect : Bool) (n total : Nat) :=
  ∃ xs, Enough law Full xs ∧ Clean protect xs ∧ direct xs ≤ n ∧ xs.length ≤ total

theorem decreasing {n k : Nat} (protect : Bool) (le : n ≤ k) :
    price protect k ≤ price protect n := by
  cases protect <;> simp only [price,Bool.false_eq_true,if_false,if_true] <;> (repeat' split) <;> omega

set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

theorem check (protect : Bool) : ∀ r ∈ routes,
    24 ≤ direct (outside ++ r) ∧
    (Clean protect (outside ++ r) →
      price protect (direct (outside ++ r)) ≤ (outside ++ r).length) := by
  cases protect <;> decide

theorem dominates {ys xs : Selection} (sub : ys ⊆ xs) (nd : ys.Nodup) :
    direct ys ≤ direct xs ∧ ys.length ≤ xs.length := by
  have inc : ys.filter isArticle ⊆ xs.filter isArticle := by
    intro i hi
    have mem := List.mem_filter.mp hi
    exact List.mem_filter.mpr ⟨sub mem.1,mem.2⟩
  exact ⟨(Canon.compare (List.Pairwise.filter isArticle nd) inc).1,(Canon.compare nd sub).1⟩

theorem lower {protect : Bool} {xs : Selection} (h : Enough law Full xs)
    (clean : Clean protect xs) : 24 ≤ direct xs ∧ price protect (direct xs) ≤ xs.length := by
  obtain ⟨y,hy,sub⟩ := (complete _).mp h
  obtain ⟨a,b⟩ := dominates sub (nodup hy)
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hy
  obtain ⟨lo,proof⟩ := check protect r hr
  have ok : Clean protect (outside ++ r) :=
    fun g => ⟨fun e => (clean g).1 (sub e),fun e => (clean g).2 (sub e)⟩
  exact ⟨Nat.le_trans lo a,Nat.le_trans (decreasing protect a) (Nat.le_trans (proof ok) b)⟩

def witness (protect : Bool) (n : Nat) :=
  if n ≤ 24 then 81
  else if protect then (if n = 25 then 53 else 52)
  else if n = 25 then 73 else if n = 26 then 45 else if n = 27 then 43 else 42

def Covers (protect : Bool) (n : Nat) (xs : Selection) :=
  Clean protect xs ∧ direct xs ≤ n ∧ xs.length = price protect n

theorem row (p : Bool) : ∀ k ∈ [24,25,26,27,28],
    Covers p k catalog[witness p k]! ∧ catalog[witness p k]! ∈ catalog := by
  cases p <;> unfold Covers <;> decide

theorem upper (p : Bool) (n : Nat) (le : 24 ≤ n) :
    ∃ xs, Minimal xs ∧ Covers p n xs := by
  let k := min n 28
  have mem : k ∈ [24,25,26,27,28] := by simp [k];omega
  obtain ⟨⟨c,a,b⟩,inList⟩ := row p k mem
  have better : price p n = price p k := by
    cases p <;> simp only [price,k,Bool.false_eq_true,if_false,if_true] <;> (repeat' split) <;> omega
  exact ⟨_,(minimal_iff _).mpr ⟨_,inList,List.Perm.refl _⟩,c,
    Nat.le_trans a (Nat.min_le_left _ _),b.trans better.symm⟩

theorem exact_budget (p : Bool) (n total : Nat) :
    Budget p n total ↔ 24 ≤ n ∧ price p n ≤ total := by
  constructor
  · rintro ⟨xs,h,c,a,b⟩
    obtain ⟨u,v⟩ := lower h c
    exact ⟨Nat.le_trans u a,Nat.le_trans (decreasing p a) (Nat.le_trans v b)⟩
  · rintro ⟨a,b⟩
    obtain ⟨xs,h,c,u,v⟩ := upper p n a
    exact ⟨xs,h.2.1,c,u,Nat.le_trans (Nat.le_of_eq v) b⟩

theorem no_shortcut {xs} (h : Enough law Full xs) :
    29 ≤ xs.length ∧ (Clean true xs → 35 ≤ xs.length) := by
  have min29 : 29 ≤ price false (direct xs) := by simp only [price, Bool.false_eq_true,if_false,if_true]; (repeat' split) <;> omega
  have min35 : 35 ≤ price true (direct xs) := by simp only [price, Bool.false_eq_true,if_false,if_true]; (repeat' split) <;> omega
  exact ⟨Nat.le_trans min29 (lower (protect:=false) h (fun f => False.elim (Bool.false_ne_true f))).2,
    fun c => Nat.le_trans min35 (lower h c).2⟩

end Canon.Menu.Paths
