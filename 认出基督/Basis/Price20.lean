import Basis.NamedRole

namespace Basis.Ties
open Chain Threefold Canon.Existence
set_option maxHeartbeats 5500000
set_option maxRecDepth 6000

inductive Input where
  | item (t : Test)
  | person (p : Who × Who)
  | topic (m : Job × Job)
  deriving DecidableEq, Repr

def pay (f : File) : Input → Prop
  | .item t => statement f t
  | .person (i,j) => cast f i = cast f j
  | .topic (i,j) => subject f i = subject f j
def want (f : File) := found f.body
def bill := tests.map Input.item ++ personEdges.map Input.person ++ taskEdges.map Input.topic

def byTest : Input → Option Test
  | .item t => some t
  | _ => none
def byActor : Input → Option (Who × Who)
  | .person p => some p
  | _ => none
def byJob : Input → Option (Job × Job)
  | .topic p => some p
  | _ => none
def facts (xs : List Input) := xs.filterMap byTest
def who (xs : List Input) := xs.filterMap byActor
def job (xs : List Input) := xs.filterMap byJob

theorem split (xs) : (facts xs).length + (who xs).length + (job xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons k l ih =>
    unfold facts who job at *
    cases k <;> simp [byTest,byActor,byJob] <;> omega

theorem statements (f : File) (xs) :
    (∀ i ∈ xs, pay f i) ↔ (∀ t ∈ facts xs, statement f t) ∧
    agrees (edge (who xs)) (cast f) ∧ agrees (edge (job xs)) (subject f) := by
  constructor
  · intro h
    refine ⟨?_,?_,?_⟩
    · intro t m
      obtain ⟨i,b,a⟩ := List.mem_filterMap.mp m
      cases i with
      | item p =>
        obtain rfl := Option.some.inj a
        exact h _ b
      | _ => contradiction
    · intro t u m
      obtain ⟨i,b,a⟩ := List.mem_filterMap.mp m
      cases i with
      | person p =>
        obtain rfl := Option.some.inj a
        exact h _ b
      | _ => contradiction
    · intro t u m
      obtain ⟨i,b,a⟩ := List.mem_filterMap.mp m
      cases i with
      | topic p =>
        obtain rfl := Option.some.inj a
        exact h _ b
      | _ => contradiction
  · rintro ⟨a,b,c⟩ i m
    cases i with
    | item p => exact a p (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
    | person p => exact b _ _ (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
    | topic p => exact c _ _ (List.mem_filterMap.mpr ⟨_,m,rfl⟩)

abbrev same (w : Record) : File := ⟨w,fun _ => jesus w,fun _ => w.mission⟩

theorem transfer (w : Record) (xs) (h : ∀ i ∈ facts xs, test w i) : ∀ j ∈ xs, pay (same w) j := by
  rw [statements]
  refine ⟨?_,?_,?_⟩
  · intro t m
    have x := h t m
    cases t <;> exact x
  · intro i j _
    cases i <;> cases j <;> rfl
  · intro i j _
    cases i <;> cases j <;> rfl

theorem sufficient (xs) : Canon.Enough pay want xs ↔ tests ⊆ facts xs ∧
    joinedCase (edge (who xs)) (edge (job xs)) := by
  constructor
  · intro a
    refine ⟨(Threefold.exact _).mp (fun w h => a _ (transfer w xs h)),?_⟩
    intro w p q s
    exact a w ((statements _ _).mpr ⟨fun t _ => s t,p,q⟩)
  · rintro ⟨m,j⟩ f h
    obtain ⟨s,p,q⟩ := (statements _ _).mp h
    exact j _ p q (fun t => s _ (m (testCount.2.2 t)))

theorem criterion (xs) : Canon.Enough pay want xs ↔ tests ⊆ facts xs ∧
    joined (edge (who xs)) .candidate ∧ joined (edge (job xs)) .empowered := by
  rw [sufficient,exact]

theorem optimal : Canon.Enough pay want bill ∧ bill.length = 19 ∧
    ∀ xs, Canon.Enough pay want xs → 19 ≤ xs.length := by
  refine ⟨(sufficient bill).mpr ⟨?_,sharp.1⟩,rfl,?_⟩
  · have e : facts bill = tests := rfl
    rw [e]
    exact fun _ m => m
  · intro xs ok
    obtain ⟨s,p⟩ := (sufficient _).mp ok
    have a : 13 ≤ (facts xs).length := (Canon.compare testCount.2.1 s).1
    obtain ⟨u,v⟩ := six _ _ p
    have e := split xs
    omega

theorem counted :
    Canon.Enough (law pay) (actual want) (includeA0 bill) ∧
    ∀ xs, Canon.Enough (law pay) (actual want) xs → 20 ≤ xs.length := by
  obtain ⟨a,_,h⟩ := minimum optimal.1 (show ∀ xs, Canon.Enough pay want xs →
    bill.length ≤ xs.length from optimal.2.2)
  exact ⟨a,h⟩

end Basis.Ties
