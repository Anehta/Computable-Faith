import Canon.PersonCatalogue

/-! Two possible prices: no direct reliance on either 08 or 22, or room
for at least one of the two. A direct answer to 08, the stronger rule B,
and direct reliance on 17/18 may each be disallowed independently. -/
namespace Canon.Persons
open Free (Data Item)
open Menu (Choice)
open Life (Account)
open Sovereignty (Scene Clause read desired allKeys)
open Logos
open Sovereignty (keys remaining kept unpack Cell cells multiply)
open Menu.Paths (Selection catalog)
set_option maxRecDepth 12288
set_option maxHeartbeats 24000000
set_option synthInstance.maxSize 4096

open Menu.Paths (price direct Clean)
def isDirect : Clause → Bool
  | .previous (.item _) => true
  | _ => false
def given (ys : List Clause) := (ys.filter isDirect).length
def length (q : Segment) := q.1.length + q.2.length
def protect (g : Bool) (ys : List Clause) :=
  g = true → item .t17 ∉ ys ∧ item .t18 ∉ ys
def avoid (a b : Bool) (ys : List Clause) :=
  (a = true → item .t08 ∉ ys) ∧ (b = true → Clause.owned ∉ ys)
instance (a b : Bool) (ys : List Clause) : Decidable (avoid a b ys) := by
  unfold avoid; infer_instance

def zeroRate (b : Bool) := if b then 11 else 9
def oneRate (a b : Bool) :=
  if a then (if b then 10 else 9) else (if b then 7 else 5)

theorem coreSize :
    ∀ xs ∈ catalog, (core xs).length + 2 = xs.length ∧
      given (core xs) + 2 = direct xs ∧
      (item .t17 ∈ core xs ↔ Choice.item .t17 ∈ xs) ∧
      (item .t18 ∈ core xs ↔ Choice.item .t18 ∈ xs) ∧
      item .t08 ∉ core xs ∧ Clause.owned ∉ core xs := by decide

theorem bands (a b : Bool) :
    (∀ q ∈ variants, avoid a b q.1 →
      (given q.1 = 0 → zeroRate b ≤ length q) ∧
      (0 < given q.1 → oneRate a b ≤ length q)) ∧
    (∃ q ∈ variants, avoid a b q.1 ∧ given q.1 = 0 ∧ length q = zeroRate b) ∧
    (∃ q ∈ variants, avoid a b q.1 ∧ given q.1 = 1 ∧ length q = oneRate a b) := by
  cases a <;> cases b <;> decide

theorem clear :
    ∀ q ∈ variants, item .t17 ∉ q.1 ∧ item .t18 ∉ q.1 := by decide

theorem smaller {ys zs : List Clause} {l k : List Mark}
    (s : contained (ys,l) (zs,k)) (d : ys.Nodup) (e : l.Nodup) :
    given ys ≤ given zs ∧ ys.length + l.length ≤ zs.length + k.length := by
  have h : ys.filter isDirect ⊆ zs.filter isDirect := by
    intro i m
    obtain ⟨j,t⟩ := List.mem_filter.mp m
    exact List.mem_filter.mpr ⟨s.1 j,t⟩
  exact ⟨(Canon.compare (List.Pairwise.filter isDirect d) h).1,
    Nat.add_le_add (Canon.compare d s.1).1 (Canon.compare e s.2).1⟩

theorem pull {ys zs : List Clause} {a b g : Bool} (inc : ys ⊆ zs)
    (x : avoid a b zs) (p : protect g zs) : avoid a b ys ∧ protect g ys :=
  ⟨⟨fun t m => x.1 t (inc m),fun t m => x.2 t (inc m)⟩,
    fun t => ⟨fun m => (p t).1 (inc m),fun m => (p t).2 (inc m)⟩⟩

theorem arithmetic (xs : Selection) (m : xs ∈ catalog) (q : Segment) :
    given (core xs ++ q.1) + 2 = direct xs + given q.1 ∧
    (core xs ++ q.1).length + q.2.length + 2 = xs.length + length q := by
  obtain ⟨u,v,_⟩ := coreSize _ m
  simp only [given,List.filter_append,List.length_append,length] at *
  omega

theorem protectCore {g : Bool} {xs : Selection} (m : xs ∈ catalog) :
    protect g (core xs) ↔ Clean g xs := by
  obtain ⟨_,_,u,v,_⟩ := coreSize _ m
  simp only [protect,Clean,u,v]

theorem chooseCore (g : Bool) (n : Nat) (h : 24 ≤ n) :
    ∃ xs ∈ catalog, Clean g xs ∧ direct xs ≤ n ∧ xs.length ≤ price g n := by
  obtain ⟨ys,r,c,d,f⟩ := (Menu.Paths.exact_budget g n (price g n)).mpr ⟨h,Nat.le_refl _⟩
  obtain ⟨xs,i,k⟩ := (Menu.Paths.complete _).mp r
  obtain ⟨a,b⟩ := Menu.Paths.dominates k (Menu.Paths.nodup i)
  exact ⟨xs,i,fun l => ⟨fun t => (c l).1 (k t),fun t => (c l).2 (k t)⟩,
    Nat.le_trans a d,Nat.le_trans b f⟩

def Budget (a b g : Bool) (n w : Nat) :=
  ∃ ys l, ys ⊆ allKeys ∧ Solution ys l ∧ avoid a b ys ∧ protect g ys ∧
    given ys ≤ n ∧ ys.length + l.length + 1 ≤ w

def rule (a b g : Bool) (n w : Nat) :=
  (22 ≤ n ∧ price g (n+2) + zeroRate b ≤ w+1) ∨
  (23 ≤ n ∧ price g (n+1) + oneRate a b ≤ w+1)

theorem lower {a b g : Bool} {n w : Nat} (h : Budget a b g n w) : rule a b g n w := by
  obtain ⟨ys,l,legalY,ok,x,p,d,s⟩ := h
  obtain ⟨⟨xs,q⟩,mem,inc⟩ := (decode ys l legalY).mp ok
  obtain ⟨i,j⟩ := Sovereignty.product.mp mem
  obtain ⟨_,nd,md⟩ := legal mem
  have sub : contained (core xs ++ q.1,q.2) (ys,l) := inc
  obtain ⟨d',s'⟩ := smaller sub nd md
  obtain ⟨f,c⟩ := List.append_subset.mp sub.1
  have guarded := (protectCore i).mp (pull f x p).2
  have bound := (bands a b).1 q j (pull c x p).1
  obtain ⟨directs,cost⟩ := arithmetic xs i q
  obtain ⟨minCap,lo⟩ := Menu.Paths.lower
    ((Menu.Paths.complete xs).mpr ⟨xs,i,fun _ u => u⟩) guarded
  by_cases z : given q.1 = 0
  · have base := Nat.le_trans (Menu.Paths.decreasing g (show direct xs ≤ n+2 by omega)) lo
    have u := bound.1 z
    exact Or.inl ⟨by omega,by omega⟩
  · have base := Nat.le_trans (Menu.Paths.decreasing g (show direct xs ≤ n+1 by omega)) lo
    have u := bound.2 (by omega)
    exact Or.inr ⟨by omega,by omega⟩

theorem upper {a b g : Bool} {n w : Nat} (h : rule a b g n w) : Budget a b g n w := by
  obtain ⟨_,zero,one⟩ := bands a b
  obtain ⟨q,j,skip,d,cost⟩ :
      ∃ q ∈ variants, avoid a b q.1 ∧ 24 + given q.1 ≤ n+2 ∧
        price g (n+2-given q.1) + length q ≤ w+1 := by
    rcases h with ⟨m,t⟩|⟨m,t⟩
    · obtain ⟨q,j,r,y,z⟩ := zero
      exact ⟨q,j,r,by omega,by simpa only [y,z,Nat.sub_zero] using t⟩
    obtain ⟨q,j,r,y,z⟩ := one
    exact ⟨q,j,r,by omega,by rw [y,z,show n+2-1=n+1 by omega];exact t⟩
  obtain ⟨xs,i,guard,dir,total⟩ := chooseCore g (n+2-given q.1) (by omega)
  have entry : (xs,q) ∈ plans := Sovereignty.product.mpr ⟨i,j⟩
  obtain ⟨_,_,_,_,no8,noB⟩ := coreSize _ i
  obtain ⟨u,v⟩ := clear _ j
  have ok := (protectCore i).mpr guard
  obtain ⟨h1,h2⟩ := arithmetic xs i q
  refine ⟨core xs ++ q.1,q.2,(legal entry).1,sufficient entry,⟨?_,?_⟩,?_,by omega,by omega⟩
  · exact fun y k => (List.mem_append.mp k).elim no8 (skip.1 y)
  · exact fun y k => (List.mem_append.mp k).elim noB (skip.2 y)
  · exact fun y => ⟨fun k => (List.mem_append.mp k).elim (ok y).1 u,
      fun k => (List.mem_append.mp k).elim (ok y).2 v⟩

theorem frontier (a b g : Bool) (n w : Nat) : Budget a b g n w ↔ rule a b g n w :=
  ⟨lower,upper⟩

theorem lowDirect (a g : Bool) (w : Nat) :
    (Budget a false g 22 w ↔ 46 ≤ w) ∧ (Budget a true g 22 w ↔ 48 ≤ w) ∧
    ¬ Budget a false g 21 w := by
  simp only [frontier,rule,zeroRate,price]
  simp

theorem numbers (w : Nat) :
    (Budget false false false 31 w ↔ 33 ≤ w) ∧
    (Budget true false false 31 w ↔ 37 ≤ w) ∧
    (Budget true true false 31 w ↔ 38 ≤ w) ∧
    (Budget true true true 31 w ↔ 44 ≤ w) := by
  simp [frontier,rule,zeroRate,oneRate,price]
  omega

end Canon.Persons
