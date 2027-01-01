import Canon.CutReading

/-! The 216 questions about nonempty intersections decide sufficiency for
every permitted list, including lists with repetitions. There is a useful
semantic dual: a rejected set prevents any solution iff it contains a row. -/
namespace Canon.Cuts
open Persons (Candidate Mark all85 pack)
open Sovereignty (Clause)
open Menu (Choice)
open Free (Item)

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

open Sovereignty (parse parseAll allKeys)
open Persons (Solution source mark meaning listFor)

theorem carried {x y : Row} (eq : ∀ k, k ∈ x ↔ k ∈ y) (rs : Rows) :
    passes x rs ↔ passes y rs := by
  simp only [passes,hit,eq]

theorem selected (xs : Row) (k : Candidate) :
    k ∈ sheet (parse (xs.filterMap source)).mode (parse (xs.filterMap source)).old
        (parse (xs.filterMap source)).r (xs.filterMap mark) ↔ k ∈ xs := by
  cases k with
  | inl c =>
    simp only [sheet,pack,listFor,List.mem_append,List.mem_map]
    simp only [Sum.inl.injEq,reduceCtorEq,and_false,exists_false,or_false,exists_eq_right,
      parseAll]
    change c ∈ Sovereignty.keys (parse (xs.filterMap source)) ↔ _
    rw [parseAll]
    constructor
    · intro h
      obtain ⟨a,ha,e⟩ := List.mem_filterMap.mp h
      cases a with
      | inl j => exact (Option.some.inj e : j = c) ▸ ha
      | inr _ => contradiction
    exact fun h => List.mem_filterMap.mpr ⟨_,h,rfl⟩
  | inr i =>
    rw [← show g i = .inr i from rfl,other]
    constructor
    · intro h
      obtain ⟨a,ha,e⟩ := List.mem_filterMap.mp h
      cases a with
      | inl _ => contradiction
      | inr j => exact (Option.some.inj e : j = i) ▸ ha
    exact fun h => List.mem_filterMap.mpr ⟨_,h,rfl⟩

theorem table (xs : Row) (ok : xs ⊆ all85) :
    Enough meaning Sovereignty.desired xs ↔ passes xs rows := by
  let ys := xs.filterMap source
  let p := parse ys
  have v : ys ⊆ allKeys := (Persons.usable _).mp ok
  have good : Sovereignty.legal p.r :=
    (Sovereignty.inMenu p).mp (fun a m => v ((parseAll ys a).mp m))
  have clean :
      Solution ys (xs.filterMap mark) ↔ Solution (listFor p.mode p.old p.r) (xs.filterMap mark) := by
    constructor
    · exact fun h w z => h w ⟨fun k hk => z.1 _ ((parseAll ys k).mpr hk),z.2⟩
    exact fun h w z => h w ⟨fun k hk => z.1 _ ((parseAll ys k).mp hk),z.2⟩
  exact (Persons.picks _).trans (clean.trans ((fromColumns _ _ _ _ good).trans
    (carried (selected xs) rows)))

theorem allLists (xs : List (Option Candidate)) (yes : xs.filterMap id ⊆ all85) :
    Persons.actual xs ↔ none ∈ xs ∧ passes (xs.filterMap id) rows := by
  rw [Persons.actual,Existence.price,table _ yes]

local instance : BEq Candidate := instBEqOfDecidableEq

def loss (x : Row) := ¬ Enough meaning Sovereignty.desired x
def remainder (bad : Row) := all85.filter (fun i : Candidate => decide (i ∉ bad))
def prevents (bad : Row) :=
  ∀ x : Row, x ⊆ all85 → (∀ k ∈ x, k ∉ bad) → loss x

theorem canKeep (bad : Row) : prevents bad ↔ loss (remainder bad) := by
  constructor
  · exact fun h => h _ (fun _ m => (List.mem_filter.mp m).1)
      (fun _ m => of_decide_eq_true (List.mem_filter.mp m).2)
  intro h xs valid avoid enough
  exact h (fun w z => enough w (fun k m => z k
    (List.mem_filter.mpr ⟨valid m,decide_eq_true (avoid k m)⟩)))

theorem usesMenu : ∀ r ∈ rows, r ⊆ all85 := by decide

theorem stops (bad : Row) : prevents bad ↔ ∃ r ∈ rows, r ⊆ bad := by
  have ok : remainder bad ⊆ all85 := fun _ m => (List.mem_filter.mp m).1
  rw [canKeep,loss,table _ ok]
  constructor
  · intro no
    apply Classical.byContradiction
    intro none
    apply no
    intro r hr
    apply Classical.byContradiction
    intro miss
    apply none
    refine ⟨r,hr,?_⟩
    intro k m
    exact Classical.byContradiction fun n =>
      miss ⟨k,m,List.mem_filter.mpr ⟨usesMenu _ hr m,decide_eq_true n⟩⟩
  rintro ⟨r,hr,s⟩ a
  obtain ⟨k,hk,mem⟩ := a _ hr
  exact (of_decide_eq_true (List.mem_filter.mp mem).2) (s hk)

end Canon.Cuts
