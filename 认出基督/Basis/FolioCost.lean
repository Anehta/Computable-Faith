import Basis.Fold

namespace Basis.Folio
open Canon.Existence Casebook Seven
set_option maxHeartbeats 7200000
set_option maxRecDepth 4096

def reduceList (xs : List Fee) :=
  four ++ (xs.filter (fun j => decide (j ∉ old))).map Ticket.key
def choices := reduceList offered

theorem total : choices.length = 119 ∧ (includeA0 choices).length = 120 := ⟨rfl,rfl⟩

theorem back (xs : List Ticket) (ys : List Fee) :
    reduceList ys ⊆ xs ↔ four ⊆ xs ∧ ys ⊆ extend xs := by
  rw [reduceList,union]
  constructor
  · rintro ⟨a,b⟩
    refine ⟨a,?_⟩
    intro k m
    rw [member]
    by_cases g : k ∈ old
    · exact .inr g
    exact .inl (b (List.mem_map.mpr ⟨k,List.mem_filter.mpr ⟨m,decide_eq_true g⟩,rfl⟩))
  · rintro ⟨a,b⟩
    refine ⟨a,?_⟩
    intro v m
    obtain ⟨k,s,rfl⟩ := List.mem_map.mp m
    obtain ⟨t,h⟩ := List.mem_filter.mp s
    exact ((member _ _).mp (b t)).resolve_right (of_decide_eq_true h)

theorem routes (l i xs) : Canon.Enough pay (want l i) xs ↔
    ∃ b ∈ batches (aims l), ∃ t ∈ menu i, reduceList (b ++ t.map Fee.edge) ⊆ xs := by
  rw [exact,Casebook.routes]
  constructor
  · rintro ⟨a,b,m,t,r,s⟩
    exact ⟨b,m,t,r,(back _ _).mpr ⟨a,s⟩⟩
  · rintro ⟨b,m,t,r,s⟩
    obtain ⟨f,g⟩ := (back _ _).mp s
    exact ⟨f,b,m,t,r,g⟩

/-- Use the direct name at the ascension instead of "the Word ascended". -/
def direct := pack true (Four.fixed ++ Four.namePair)
def body (l : Bool) := if l then Fee.right :: Fee.assumption .lordName :: direct else direct
def take (l : Bool) (i : Wish) := reduceList (body l ++ (first i).map Fee.edge)
def cost (l : Bool) (i : Wish) := (includeA0 (take l i)).length

theorem selected (l) : body l ∈ batches (aims l) := by
  have h : direct ∈ shared := List.mem_cons.mpr (.inr (List.mem_map.mpr
    ⟨Four.namePair,by decide,rfl⟩))
  cases l
  · exact h
  · exact List.mem_map.mpr ⟨_,h,rfl⟩

theorem aChoice (l i) : take l i ⊆ choices := by
  have u := (back choices offered).mp (fun _ m => m)
  exact (back _ _).mpr ⟨u.1,fun k _ => u.2 (available k)⟩

def removed (xs : List Ticket) := xs.filter (fun j => decide (j ∈ four))

theorem length (xs) : (xs.filterMap project).length + (removed xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x t h =>
    unfold removed at *
    cases x <;> simp [project,four] at * <;> omega

theorem change (l i) :
    (take l i).length + 9 = (Casebook.take (aims l) i).length := by
  cases l <;> cases i <;> rfl

theorem optimal (l i) :
    Canon.Enough pay (want l i) (take l i) ∧
    ∀ xs, Canon.Enough pay (want l i) xs → (take l i).length ≤ xs.length := by
  refine ⟨(routes _ _ _).mpr ⟨_,selected l,_,first_in i,fun _ m => m⟩,?_⟩
  intro xs ok
  obtain ⟨c,s⟩ := (exact _ _ _).mp ok
  have p : four ⊆ removed xs := fun _ m =>
    List.mem_filter.mpr ⟨c m,decide_eq_true m⟩
  have h : 4 ≤ (removed xs).length := (Canon.compare (by decide : four.Nodup) p).1
  have u := (Casebook.optimal (aims l) i).2.2 _ s
  rw [extend,List.length_append,show old.length = 13 from rfl] at u
  have f := length xs
  have z := change l i
  omega

theorem counted (l i) :
    Canon.Enough (law pay) (actual (want l i)) (includeA0 (take l i)) ∧
    ∀ xs, Canon.Enough (law pay) (actual (want l i)) xs → cost l i ≤ xs.length := by
  obtain ⟨yes,d,p⟩ := minimum (optimal l i).1 (optimal l i).2
  exact ⟨yes,fun xs h => Nat.le_trans (Nat.le_of_eq d) (p xs h)⟩

theorem costs :
    [false,true].map (fun l => [Wish.two,.eighteen,.both].map (cost l)) =
    [[85,84,86],[87,86,88]] := by rfl

end Basis.Folio
