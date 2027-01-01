import Canon.PersonReserve

/-! View the same monotone problem from the other end.
Each row asks that at least one of its entries be kept. A pair of
alternative routes yields all ways of taking one row from each route.
These are requirements on a selection, not extra laws in the theory. -/
namespace Canon.Cuts
open Persons (Candidate Mark all85 pack)
open Sovereignty (Clause)
open Menu (Choice)
open Free (Item)

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

abbrev Row := List Candidate
abbrev Rows := List Row
def hit (x r : Row) := ∃ k ∈ r, k ∈ x
def passes (x : Row) (rs : Rows) := ∀ r ∈ rs, hit x r
def one (k : Candidate) : Rows := [[k]]
def singles (r : Row) : Rows := r.map (fun k => [k])
def cross (p q : Rows) : Rows := p.flatMap (fun r => q.map (r ++ ·))

theorem single (x : Row) (k : Candidate) : passes x (one k) ↔ k ∈ x := by
  simp [passes,one,hit]

theorem every (x r : Row) : passes x (singles r) ↔ r ⊆ x := by
  simp [passes,singles,hit,List.subset_def]

theorem both (x : Row) (p q : Rows) : passes x (p ++ q) ↔ passes x p ∧ passes x q := by
  simp [passes,or_imp,forall_and]

theorem split (x r s : Row) : hit x (r ++ s) ↔ hit x r ∨ hit x s := by
  simp [hit,or_and_right,exists_or]

theorem disjoin (x : Row) (p q : Rows) : passes x (cross p q) ↔ passes x p ∨ passes x q := by
  constructor
  · intro h
    by_cases l : passes x p
    · exact Or.inl l
    apply Or.inr
    intro s sm
    apply Classical.byContradiction
    intro n
    apply l
    intro r rm
    have u : r ++ s ∈ cross p q :=
      List.mem_flatMap.mpr ⟨r,rm,List.mem_map.mpr ⟨s,sm,rfl⟩⟩
    exact ((split x r s).mp (h _ u)).resolve_right n
  intro h v vm
  obtain ⟨r,rm,u⟩ := List.mem_flatMap.mp vm
  obtain ⟨s,sm,rfl⟩ := List.mem_map.mp u
  exact (split x r s).mpr (h.imp (fun l => l r rm) (fun t => t s sm))

def old (i : Choice) : Candidate := .inl (.previous i)
def t (i : Item) := old (.item i)
def w (i : Word.Term) := old (.creation i)
def l (i : Life.Step) := old (.life i)
def g (i : Mark) : Candidate := .inr i
def d (i : Crown.Key) : Candidate := .inl (.indirect i)
def q (i : SelfReport.Key) : Candidate := .inl (.self i)
def h (i : Court.Key) : Candidate := .inl (.duty i)
def u : Candidate := .inl .sharing
def b : Candidate := .inl .owned

def fixed : List Item :=
  [.t01,.t02,.t03,.t06,.t07,.t11,.t12,.t13,.t14,.t15,.t16,.t19,.t20,
   .t21,.t24,.t25,.t26,.t27,.t28,.t29,.t30,.t31]
def must := singles (fixed.map t)
def works :=
  cross (one (t .t10)) (one (w .via)) ++
  cross (one (t .t04)) (one (w .visible) ++ (one (w .invisible) ++
    cross (one (t .t09)) (one (w .noSelf))))
def audience := singles [l .overlap,l .change,l .warning]
def day := cross (one (t .t17)) (one (l .rest) ++
  (cross (one (t .t18)) (one (l .byThird)) ++
    cross audience (one (t .t18) ++ one (old .link))))
def alive := cross (one (t .t18)) (one (l .livingGod) ++ (one (l .endures) ++
  cross (one (l .embodiment)) (one (old .start))))
def promise := cross (one (t .t23)) (one (l .guest) ++ one (l .raise))
def first := must ++ (works ++ (day ++ (alive ++ promise)))
def distinct := cross (one (t .t08)) (singles (Persons.four.map g) ++
    cross (one (g .sender)) (one (t .t22)))
def spirit := cross (one (t .t22)) (cross (one u) (one b) ++ one (h .title))
def right := cross (singles (Links.effect.map h)) (one b)
def role (a : SelfReport.Title) :=
  one (q (SelfReport.Worded a)) ++ singles (SelfReport.links.map q)
def title := cross (singles (Crown.paired.map d)) (cross (role .lord) (one (h .title)))
def witness (s : Sign.Choice) := d (.witness s)
def name := cross (singles (Sign.andrew.map witness))
  (cross (singles (Sign.john.map witness)) (cross (role .christ) (singles (Links.judges.map h))))
def last := spirit ++ ((name ++ (title ++ right)) ++ distinct)
def rows := first ++ last

theorem counts :
    first.length = 39 ∧ last.length = 177 ∧ name.length = 160 ∧ rows.length = 216 := by
  decide

end Canon.Cuts
