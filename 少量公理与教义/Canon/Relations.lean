import Canon.RobustCost

/-! Isolating the three distinct persons from exhaustiveness.
Here "origin" and "mission" refer strictly to the selected relations
of no. 24. We never identify a temporal mission with an eternal origin.
All five additions are hypotheses, including the two closure clauses. -/
namespace Canon.Persons
open Free (Data Item)
open Menu (Choice)
open Life (Account)
open Sovereignty (Scene Clause read desired allKeys)
open Logos

inductive Mark where
  | unbegotten | source | sender | fromFather | bySon
  deriving Repr, DecidableEq

def five : List Mark := [.unbegotten,.source,.sender,.fromFather,.bySon]
def positive : List Mark := [.unbegotten,.source,.sender]
def closure : List Mark := [.fromFather,.bySon]
def four : List Mark := [.unbegotten,.source,.fromFather,.bySon]

def other (a : Data) (p : a.P) := p ≠ a.father ∧ ¬ a.begotten p
def condition (a : Data) : Mark → Prop
  | .unbegotten => ¬ a.begotten a.father
  | .source => ¬ a.origin a.father a.father
  | .sender => ¬ a.mission a.jesus a.jesus
  | .fromFather => ∀ p, other a p → a.origin a.father p
  | .bySon => ∀ p, other a p → a.mission a.jesus p

def distinct (a : Data) :=
  a.father ≠ a.jesus ∧ a.father ≠ a.spirit ∧ a.jesus ≠ a.spirit
def shared (a : Data) :=
  (∀ p, a.essence p = a.root) ∧ a.Necessary a.root ∧ a.Perfect a.root
def only (a : Data) := ∀ p, p = a.father ∨ p = a.jesus ∨ p = a.spirit
def stated (a : Data) (l : List Mark) := ∀ k ∈ l, condition a k

theorem inventory : five.Nodup ∧ five.length = 5 ∧ ∀ k, k ∈ five := by
  refine ⟨by decide,rfl,?_⟩
  intro k; cases k <;> decide

variable {a : Data}

theorem oneEssence (common : a.goal .t01) : shared a := by
  obtain ⟨e,h,_⟩ := common
  have eq : a.root = e := h.2.2.2 _
  exact ⟨fun _ => (h.2.2.2 _).trans eq.symm,eq.symm ▸ h.2.1,eq.symm ▸ h.2.2.1⟩

theorem separate (born : a.begotten a.jesus) (go : a.goal .t24)
    (f : condition a .unbegotten) (s : condition a .source) (j : condition a .sender) :
    distinct a := by
  refine ⟨fun e => f (e.symm ▸ born),fun e => s ?_,fun e => j ?_⟩
  · exact Eq.mp (congrArg (a.origin a.father) e.symm) go.2.1
  · exact Eq.mp (congrArg (a.mission a.jesus) e.symm) go.2.2.1

theorem atLeast (c : a.goal .t01) (b : a.goal .t13) (go : a.goal .t24)
    (given : stated a positive) : distinct a ∧ shared a :=
  ⟨separate b.1.2.1 go (given _ (by decide : Mark.unbegotten ∈ positive))
    (given _ (by decide : Mark.source ∈ positive)) (given _ (by decide : Mark.sender ∈ positive)),
    oneEssence c⟩

theorem exhaust (son : a.goal .t05) (go : a.goal .t24) :
    stated a closure ↔ only a := by
  constructor
  · intro g p
    by_cases f : p = a.father
    · exact Or.inl f
    by_cases j : a.begotten p
    · exact Or.inr (Or.inl (son.2.2 _ j))
    have h : other a p := ⟨f,j⟩
    obtain ⟨x,_,u⟩ := go.2.2.2
    exact Or.inr (Or.inr ((u p ⟨g .fromFather (by decide) _ h,g .bySon (by decide) _ h⟩).trans
      (u _ ⟨go.2.1,go.2.2.1⟩).symm))
  · intro h k hk
    have eq (p : a.P) (o : other a p) : p = a.spirit := by
      rcases h p with f|j|s
      · exact (o.1 f).elim
      · exact (o.2 (j.symm ▸ son.2.1)).elim
      · exact s
    simp [closure] at hk
    rcases hk with rfl|rfl
    · exact fun p o => (eq p o).symm ▸ go.2.1
    · exact fun p o => (eq p o).symm ▸ go.2.2.1

theorem eight (c : a.goal .t01) (prior : a.goal .t06) (b : a.goal .t13)
    (go : a.goal .t24) (g : stated a four) (last : condition a .sender ∨ a.goal .t22) :
    a.goal .t08 := by
  have u := g .unbegotten (by decide)
  have s := g .source (by decide)
  have d : distinct a := by
    rcases last with j|t
    · exact separate b.1.2.1 go u s j
    exact ⟨fun e => u (e.symm ▸ b.1.2.1),fun e => s
      (Eq.mp (congrArg (a.origin a.father) e.symm) go.2.1),Ne.symm t.2.2.1⟩
  have incl : closure ⊆ four := by decide
  exact ⟨d,(exhaust (Free.fifth a prior b) go).mp (fun _ k => g _ (incl k)),oneEssence c⟩

/-- A direct inference to no. 22. No upper bound on the persons is used. -/
theorem titleWithoutUpper {m : Account} {z : Sovereignty.Right m}
    (c : m.a.goal .t01) (go : m.a.goal .t24) (j : condition m.a .sender)
    (someone : ∃ i, Court.liveOrDead m i ∧ z m.a.jesus i)
    (u : Sovereignty.Same m z) (title : ∀ p i, z p i → m.a.lord p) :
    m.a.goal .t22 := by
  obtain ⟨i,scope,right⟩ := someone
  have same := (oneEssence c).1
  have all (p : m.a.P) := title p i (u _ p ((same _).trans (same p).symm) i scope right)
  have different : m.a.spirit ≠ m.a.jesus := fun e =>
    j (Eq.mp (congrArg (m.a.mission m.a.jesus) e) go.2.2.1)
  refine ⟨all _,all _,different,?_⟩
  rintro ⟨p,_,one⟩
  exact different ((one _ (all _)).trans (one _ (all _)).symm)

end Canon.Persons
