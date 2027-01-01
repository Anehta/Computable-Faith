import Canon.PersonPrice

/-! Flatten the two lists. A0 may occur anywhere, and repetitions
are permitted. The two budget theorems therefore apply to actual
premise lists, not just to the normalized presentation. -/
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

abbrev Candidate := Sum Clause Mark
def pack (ys : List Clause) (l : List Mark) : List Candidate := ys.map .inl ++ l.map .inr
def all85 := pack allKeys five
def source : Candidate → Option Clause
  | .inl k => some k
  | .inr _ => none
def mark : Candidate → Option Mark
  | .inl _ => none
  | .inr k => some k

def meaning (w : Scene) : Candidate → Prop
  | .inl k => read w k
  | .inr j => condition w.m.a j

theorem inventory85 :
    all85.length = 85 ∧ all85.Nodup ∧ (Existence.includeA0 all85).length = 86 := by decide

theorem usable (xs : List Candidate) : xs ⊆ all85 ↔ xs.filterMap source ⊆ allKeys := by
  constructor
  · intro h k v
    obtain ⟨c,t,s⟩ := List.mem_filterMap.mp v
    cases c with
    | inl i =>
      have e : i = k := Option.some.inj s
      have q := h t
      simpa [e,all85,pack] using q
    | inr i => contradiction
  intro h c t
  cases c with
  | inl i =>
    have g := h (List.mem_filterMap.mpr ⟨_,t,(rfl : source (.inl i) = some i)⟩)
    simp [all85,pack,g]
  | inr k => simp [all85,pack,inventory.2.2 k]

theorem priceOfSorting (xs : List Candidate) :
    (xs.filterMap source).length + (xs.filterMap mark).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons c xs ih =>
    cases c <;> simp [source,mark] <;> omega

theorem undo (ys : List Clause) (l : List Mark) :
    (pack ys l).filterMap source = ys ∧ (pack ys l).filterMap mark = l := by
  induction ys with
  | nil =>
    induction l with
    | nil => exact ⟨rfl,rfl⟩
    | cons m l ih =>
      simp [pack] at ih
      simp [pack,mark,source,ih]
  | cons t ys ih =>
    simp [pack] at ih
    simp [pack,source,mark,ih]

theorem picks (xs : List Candidate) :
    Enough meaning desired xs ↔ Solution (xs.filterMap source) (xs.filterMap mark) := by
  constructor
  · intro h w given
    apply h w
    intro k m
    cases k with
    | inl i => exact given.1 i (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
    | inr i => exact given.2 i (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
  intro h w given
  apply h w
  constructor
  · intro k m
    obtain ⟨c,u,e⟩ := List.mem_filterMap.mp m
    cases c with
    | inl i => exact Option.some.inj e ▸ (show read w i from given _ u)
    | inr _ => contradiction
  intro k m
  obtain ⟨c,u,e⟩ := List.mem_filterMap.mp m
  cases c with
  | inr i => exact Option.some.inj e ▸ (show condition w.m.a i from given _ u)
  | inl _ => contradiction

def actual (xs : List (Option Candidate)) :=
  Enough (Existence.law meaning) (Existence.actual desired) xs

theorem everyList (xs : List (Option Candidate)) (ok : xs.filterMap id ⊆ all85) :
    actual xs ↔ none ∈ xs ∧
      ∃ p ∈ plans, contained (earn p) ((xs.filterMap id).filterMap source,(xs.filterMap id).filterMap mark) := by
  rw [actual,Existence.price,picks,decode _ _ ((usable _).mp ok)]

def Within (a b g : Bool) (n w : Nat) :=
  ∃ xs : List (Option Candidate), xs.filterMap id ⊆ all85 ∧ actual xs ∧
    avoid a b ((xs.filterMap id).filterMap source) ∧ protect g ((xs.filterMap id).filterMap source) ∧
    given ((xs.filterMap id).filterMap source) ≤ n ∧ xs.length ≤ w

theorem paid (a b g : Bool) (n w : Nat) : Within a b g n w ↔ Budget a b g n w := by
  constructor
  · rintro ⟨xs,m,h,av,u,d,l⟩
    have e := (picks _).mp ((Existence.price _ _ _).mp h).2
    exact ⟨_,_,(usable _).mp m,e,av,u,d,by rw [priceOfSorting];exact Nat.le_trans (Existence.below _ h) l⟩
  rintro ⟨ys,t,m,h,av,u,d,l⟩
  let v := pack ys t
  have sort : v.filterMap source = ys ∧ v.filterMap mark = t := undo ys t
  have trim : (Existence.includeA0 v).filterMap id = v := by
    have aux (s : List Candidate) : (s.map some).filterMap id = s := by
      induction s with
      | nil => rfl
      | cons x s ih => simp [ih]
    simp [Existence.includeA0,aux]
  refine ⟨Existence.includeA0 v,?_⟩
  rw [trim,actual,Existence.normal,picks,usable,sort.1,sort.2]
  exact ⟨m,h,av,u,d,by simpa [Existence.includeA0,v,pack] using l⟩

theorem allBudgets (a b g : Bool) (n w : Nat) :
    Within a b g n w ↔ rule a b g n w := by rw [paid,frontier]

theorem keepOpen (w : Nat) :
    (Within true true true 31 w ↔ 44 ≤ w) ∧
    (Within true false true 22 w ↔ 46 ≤ w) ∧
    (Within true true true 22 w ↔ 48 ≤ w) ∧
    ¬ Within false false false 21 w := by
  simp only [paid]
  exact ⟨(numbers w).2.2.2,(lowDirect true true w).1,(lowDirect true true w).2.1,
    (lowDirect false false w).2.2⟩

end Canon.Persons
