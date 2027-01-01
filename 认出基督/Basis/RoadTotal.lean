import Basis.RoadRule
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400
open Canon.Existence

/- The independent price of the previous goals is still payable.
Two counterexample constructions show the two lower bounds separately.
The last item in a list of either kind need not be used last. -/

abbrev Ticket := Sum Key Test
abbrev Left := Setting → Key → Prop
abbrev Goal := Setting → Prop
def charge (p : Left) (c : Case) : Ticket → Prop
  | .inl i => p (reg c.1) i
  | .inr i => evidence c i
def claim (g : Goal) (c : Case) := g (reg c.1) ∧ named c.1

def keepL : Ticket → Option Key
  | .inl i => some i
  | _ => none
def keepR : Ticket → Option Test
  | .inr i => some i
  | _ => none

variable (xs : List Ticket)
theorem split :
    (xs.filterMap keepL).length + (xs.filterMap keepR).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    cases i <;> simp only [List.filterMap_cons,keepL,keepR,List.length_cons] <;> omega

def union (a : List Key) (b : List Test) := a.map (Sum.inl (β := Test)) ++ b.map Sum.inr
theorem lists (a b) :
    (union a b).filterMap keepL = a ∧ (union a b).filterMap keepR = b := by
  have r : ((a.map (Sum.inl (β := Test))).filterMap keepL = a) ∧
      ((a.map (Sum.inl (β := Test))).filterMap keepR = []) := by
    induction a with
    | nil => exact ⟨rfl,rfl⟩
    | cons h t ih => simp [keepL,keepR,ih]
  have l : ((b.map (Sum.inr (α := Key))).filterMap keepL = []) ∧
      ((b.map (Sum.inr (α := Key))).filterMap keepR = b) := by
    induction b with
    | nil => exact ⟨rfl,rfl⟩
    | cons h t ih => simp [keepL,keepR,ih]
  simp [union,List.filterMap_append,l,r]

abbrev generous {X : Type} (y : X) : File X where
  opening := y
  seen := y
  mentioned := y
  he := y
  descend _ := True
  remain _ := True
  pour _ := True
  likeFire _ := True
  sift _ := True
  Mandate := Unit
  work _ := ()
  spirit _ _ := True
  fire _ _ := True

theorem anything (v : Setting) (j) : check (model v) (generous (x (model v))) j := by
  cases j <;> first | rfl | exact trivial | exact fun _ _ => trivial | exact fun _ _ _ => trivial

variable (p : Left) (g : Goal)
theorem sides (c) :
    (∀ i ∈ xs, charge p c i) ↔ (∀ i ∈ xs.filterMap keepL, p (reg c.1) i) ∧
      (∀ i ∈ xs.filterMap keepR, check c.1 c.2 i) := by
  constructor
  · intro h
    constructor <;> intro i m <;> obtain ⟨t,n,e⟩ := List.mem_filterMap.mp m <;>
      cases t <;> cases e <;> exact h _ n
  rintro ⟨a,b⟩ (i|i) m
  · exact a _ (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
  exact b _ (List.mem_filterMap.mpr ⟨_,m,rfl⟩)

theorem product (a : ∀ k, p JointWitness.base k)
    (q : ∀ v, g v → v.a.goal .t20) :
    Canon.Enough (charge p) (claim g) xs ↔
    Canon.Enough p g (xs.filterMap keepL) ∧ empowers (xs.filterMap keepR) := by
  constructor
  · intro h
    constructor
    · intro v u
      let c : Case := ⟨model v,generous (x (model v))⟩
      exact (h c ((sides _ _ c).mpr ⟨u,fun j _ => anything v j⟩)).1
    let s : Selection := (· ∈ xs.filterMap keepR)
    let c : Case := ⟨trial (concludes s),draft s (concludes s)⟩
    have d := h c ((sides _ _ c).mpr ⟨fun k _ => a k,accepted _ _ id⟩)
    exact (allOrders s).mpr ((Outcomes.Pair.control _).2.mp d.2)
  rintro ⟨l,r⟩ c h
  obtain ⟨k,d⟩ := (sides _ _ _).mp h
  have v := l _ k
  exact ⟨v,r _ _ (q _ v) d⟩

theorem payment (a : ∀ k, p JointWitness.base k)
    (q : ∀ v, g v → v.a.goal .t20) :
    Canon.Enough (charge p) (claim g) xs ↔ Canon.Enough p g (xs.filterMap keepL) ∧
      ∃ r ∈ ways, r ⊆ xs.filterMap keepR := by
  rw [product xs p g a q,price]

def cost (a : List Key) (n : Nat) :=
  Canon.Enough (law (charge p)) (actual (claim g)) (includeA0 (union a road0)) ∧
  (includeA0 (union a road0)).length = n ∧
  ∀ ys, Canon.Enough (law (charge p)) (actual (claim g)) ys → n ≤ ys.length

theorem best (a : ∀ k, p JointWitness.base k)
    (q : ∀ v, g v → v.a.goal .t20) (f) (r : Canon.Enough p g f)
    (l : ∀ ys, Canon.Enough p g ys → f.length ≤ ys.length) :
    cost p g f (f.length + 8) := by
  have b : Canon.Enough (charge p) (claim g) (union f road0) := by
    rw [product _ _ _ a q,(lists _ _).1,(lists _ _).2]
    exact ⟨r,fun w v _ => first w v⟩
  have z : (union f road0).length = f.length + 7 := by
    simp only [union,List.length_append,List.length_map]
    rfl
  have k (ys) (h : Canon.Enough (charge p) (claim g) ys) :
      (union f road0).length ≤ ys.length := by
    obtain ⟨e,d⟩ := (product _ _ _ a q).mp h
    rw [z,← split ys]
    exact Nat.add_le_add (l _ e) (least _ d).1
  have t := minimum b k
  rw [z] at t
  exact t

end Basis.Jordan
