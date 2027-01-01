import Basis.RepliesFree

/-! Adding the independent named claim to either old list, without a
royal uniqueness test or a requirement that a titleholder already exist.
Exact lower bounds even with injective registration. -/
namespace Basis.Replies.Combine
open Canon.Existence
set_option maxHeartbeats 8700000
set_option maxRecDepth 7100

abbrev Ticket := Sum Key Input
abbrev Judge := Setting → Key → Prop
abbrev Goal := Setting → Prop

def pay (p : Judge) (w : Inquiry) : Ticket → Prop
  | .inl k => p (reg w) k
  | .inr k => observe w k
def target (g : Goal) (w : Inquiry) := g (reg w) ∧ named w
def onlyLeft : Ticket → Option Key
  | .inl k => some k
  | .inr _ => none
def onlyRight : Ticket → Option Input
  | .inl _ => none
  | .inr k => some k

variable (p : Judge) (g : Goal) (xs : List Ticket)
def restricted := ∀ w, unmixed w → (∀ i ∈ xs, pay p w i) → target g w

theorem split :
    (xs.filterMap onlyLeft).length + (xs.filterMap onlyRight).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons i t ih =>
    cases i <;> simp only [List.filterMap_cons,onlyLeft,onlyRight,List.length_cons] <;> omega

def bill (f : List Key) (s : List Input) := f.map (Sum.inl (β := Input)) ++ s.map Sum.inr

theorem sides (f s) :
    (bill f s).filterMap onlyLeft = f ∧ (bill f s).filterMap onlyRight = s := by
  have first : ((f.map (Sum.inl (β := Input))).filterMap onlyLeft = f) ∧
      ((f.map (Sum.inl (β := Input))).filterMap onlyRight = []) := by
    induction f with
    | nil => exact ⟨rfl,rfl⟩
    | cons k t ih => simp [onlyLeft,onlyRight,ih]
  have second : ((s.map (Sum.inr (α := Key))).filterMap onlyLeft = []) ∧
      ((s.map (Sum.inr (α := Key))).filterMap onlyRight = s) := by
    induction s with
    | nil => exact ⟨rfl,rfl⟩
    | cons i t ih => simp [onlyLeft,onlyRight,ih]
  simp [bill,List.filterMap_append,first,second]


theorem offer (k : Canon.Enough p g (xs.filterMap onlyLeft))
    (t : Canon.Enough observe named (xs.filterMap onlyRight)) :
    Canon.Enough (pay p) (target g) xs := by
  intro w s
  constructor
  · apply k (reg w)
    intro i m
    obtain ⟨d,h,e⟩ := List.mem_filterMap.mp m
    cases d with
    | inl j => cases e; exact s _ h
    | inr j => contradiction
  apply t w
  intro i m
  obtain ⟨d,h,e⟩ := List.mem_filterMap.mp m
  cases d with
  | inr j => cases e; exact s _ h
  | inl j => contradiction

theorem reverse (a : ∀ k, p JointWitness.base k) (h : restricted p g xs) :
    Canon.Enough p g (xs.filterMap onlyLeft) ∧ Canon.Enough observe named (xs.filterMap onlyRight) := by
  constructor
  · intro s u
    obtain ⟨e,i,d,_⟩ := attach s
    have m (k) (n : k ∈ xs) : pay p (model s) k := by
      cases k with
      | inl j => exact u _ (List.mem_filterMap.mpr ⟨_,n,rfl⟩)
      | inr j => exact d j
    exact (h _ i m).1
  let ans : Pattern := fun j => j ∈ xs.filterMap onlyRight
  obtain ⟨_,e,t⟩ := same ans (sufficient ans) id
  let w := construct ans (sufficient ans)
  have d : unmixed w := fun _ _ q => Option.some.inj q
  have m (k) (n : k ∈ xs) : pay p w k := by
    cases k with
    | inl j => exact a j
    | inr j => exact Eq.mpr (congrFun e j) (List.mem_filterMap.mpr ⟨_,n,rfl⟩)
  exact (choice _).mpr ((membership ans).mp (t.mp (h w d m).2))

theorem product (a : ∀ k, p JointWitness.base k) :
    Canon.Enough (pay p) (target g) xs ↔
      Canon.Enough p g (xs.filterMap onlyLeft) ∧ Canon.Enough observe named (xs.filterMap onlyRight) :=
  ⟨fun h => reverse p g xs a (fun w _ => h w),fun h => offer _ _ _ h.1 h.2⟩

theorem withRegistration (a : ∀ k, p JointWitness.base k) :
    restricted p g xs ↔ Canon.Enough (pay p) (target g) xs :=
  ⟨fun h => (product p g xs a).mpr (reverse _ _ _ a h),fun h w _ => h w⟩

def price (f : List Key) (v : Venue) (n : Nat) :=
  Canon.Enough (law (pay p)) (actual (target g)) (includeA0 (bill f (self v))) ∧
  (includeA0 (bill f (self v))).length = n ∧
  ∀ ys, Canon.Enough (law (pay p)) (actual (target g)) ys → n ≤ ys.length

theorem amount (a : ∀ k, p JointWitness.base k) (f) (v)
    (r : Canon.Enough p g f) (lower : ∀ ys, Canon.Enough p g ys → f.length ≤ ys.length) :
    price p g f v (f.length+12) := by
  have y : Canon.Enough (pay p) (target g) (bill f (self v)) := by
    rw [product p g _ a,(sides _ _).1,(sides _ _).2]
    exact ⟨r,(choice _).mpr (.inr ⟨v,fun _ m => m⟩)⟩
  have z : (bill f (self v)).length = f.length + 11 := by
    simp only [bill,List.length_append,List.length_map,(lengths v).2.2.1]
  have l (ys) (h : Canon.Enough (pay p) (target g) ys) : (bill f (self v)).length ≤ ys.length := by
    obtain ⟨c,d⟩ := (product p g ys a).mp h
    rw [z,←split ys]
    exact Nat.add_le_add (lower _ c) (minimumRaw _ d).1
  have t := minimum y l
  rw [z] at t
  exact t

theorem cost22 (v) :
    price DirectText.check Previous.fragment DirectText.menu v 96 :=
  amount _ _ UseTogether.local84.2.2.2 _ _ DirectText.all
    (fun _ h => (Canon.compare DirectText.size.2.1 ((DirectText.exact _).mp h)).1)

theorem cost31 (v) :
    price Role.check UseTogether.full Role.menu v 113 ∧
    price Role.check UseTogether.full Role.otherMenu v 113 :=
  ⟨amount _ _ Role.every _ _ Role.high (fun _ h => (Role.optimum.2.2 _ h).1),
   amount _ _ Role.every _ _ Role.optimum.2.1 (fun _ h => (Role.optimum.2.2 _ h).1)⟩

theorem realized : ∃ w, full w ∧ unmixed w ∧
    (∀ k, pay DirectText.check w k) ∧ (∀ k, pay Role.check w k) ∧
    named w ∧ ¬Bethlehem.sole w.a := by
  obtain ⟨_,j,d,t,c⟩ := attach JointWitness.base
  refine ⟨_,Plain.ready _ (fun k _ => JointWitness.All31.accepted k),j,?_,?_,t,c⟩
  · rintro (k|k)
    · exact UseTogether.local84.2.2.2 k
    exact d k
  rintro (k|k)
  · exact Role.every k
  exact d k

end Basis.Replies.Combine
