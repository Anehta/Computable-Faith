import Canon.Distinguish
import Canon.Ledger

/-! Both lines on the same persons, essence, timeline, and speech community.
This is a joint satisfiability and exact projection theorem, not an
inference by separately exhibiting a model of each part. -/
namespace Canon.Combine
open Free Construct

def four : List Item := [.t04,.t05,.t09,.t10]
def seven : List Item := four ++ Life.trio

def Four (p : Sheet) := p .t04 ∧ p .t05 ∧ p .t09 ∧ p .t10
def Three (p : Sheet) := p .t17 ∧ p .t18 ∧ p .t23

variable (p : Sheet)

theorem admissible (h : Four p) : Coherent p := ⟨fun _ _ => h.2.1,fun _ _ _ => h.2.2.1⟩

noncomputable abbrev together : Data :=
  { sample p with
    essence := fun _ => 0
    before := fun x y => x = 0 ∧ (p .t01 ∨ y ≠ 0)
    made := fun x => x ≠ 0
    through := fun _ _ => True }

noncomputable abbrev study : Life.Account :=
  ⟨together p,⟨fun _ => True,fun _ => True,fun _ => True⟩,fun _ => False⟩

theorem work (h : Four p) : Word.AllTerms (together p) := by
  have named := (five p (admissible p h)).mpr h.2.1
  intro i
  cases i with
  | via => exact fun _ _ => trivial
  | noSelf => exact fun _ made _ => made rfl
  | other => exact fun _ ne => ne
  | word => change role p (nameOf p); exact ((identity p).mpr (Or.inl h.2.1)) ▸ (show role p J from named.2.1)
  | jesus => exact named.2.1
  | only => exact fun x y a b => (named.2.2 x a).trans (named.2.2 y b).symm
  | visible => exact ⟨1,⟨rfl,h.1⟩,(by decide : (1:Nat) ≠ 0)⟩
  | invisible => exact ⟨2,fun e => (by decide : (2:Nat) ≠ 1) e.1,(by decide : (2:Nat) ≠ 0)⟩
  | order => exact fun _ _ made _ => ⟨rfl,Or.inr made⟩

theorem same (h : Four p) : (together p).goal = p := by
  have full := Word.all _ (work p h)
  have old := right p (admissible p h)
  funext i
  apply propext
  cases i
  case t01 =>
    constructor
    · rintro ⟨x,a,_⟩
      exact (a.1 0).2.resolve_right (fun bad => bad rfl)
    · intro y
      exact ⟨0,⟨fun _ => ⟨rfl,Or.inl y⟩,fun _ => trivial,fun _ k => k,fun _ => rfl⟩,
        fun _ g => (g.2.2.2 F).symm⟩
  case t03 =>
    refine ⟨fun a => ?_,fun y => ⟨fun f => ⟨f,fun _ => rfl⟩,
      fun _ _ _ ⟨b,_,g⟩ => ⟨b,Or.inl y,g⟩⟩⟩
    obtain ⟨_,ok,_⟩ := a.2 1 false (fun _ => True)
      ⟨(),Or.inr (by decide : (1:Nat) ≠ 0),trivial⟩
    exact ok.resolve_right (fun k => k rfl)
  case t04 => exact iff_of_true full.1 h.1
  case t08 =>
    refine ⟨fun t => Classical.byContradiction (fun no =>
      t.1.2.1 (show F = wind p from (if_neg no).symm)),fun g => ?_⟩
    have old8 := (eight p).mpr g
    exact ⟨old8.1,old8.2.1,fun _ => rfl,fun _ => trivial,fun _ x => x⟩
  case t09 => exact iff_of_true full.2.2.1 h.2.2.1
  case t10 => exact iff_of_true full.2.2.2 h.2.2.2
  all_goals refine Iff.trans ?_ (Iff.of_eq (congrFun old _)); exact Iff.rfl

theorem word_projection :
    (∃ a, Word.AllTerms a ∧ a.goal = p) ↔ Four p := by
  constructor
  · rintro ⟨a,g,rfl⟩
    exact Word.all a g
  · exact fun h => ⟨together p,work p h,same p h⟩

def Both (m : Life.Account) := Word.AllTerms m.a ∧ Life.AllSteps m

theorem both (h : Four p) (g : Three p) : Both (study p) := by
  refine ⟨work p h,?_⟩
  intro i
  have old := Life.works p g.1 g.2.1 g.2.2 i
  cases i <;> exact old

theorem joint :
    (∃ m, Both m ∧ m.a.goal = p) ↔ Four p ∧ Three p := by
  constructor
  · rintro ⟨m,g,rfl⟩
    exact ⟨Word.all _ g.1,Life.enough .three m (fun i _ => g.2 i)⟩
  · exact fun h => ⟨study p,both p h.1 h.2,same p h.1⟩

theorem list_iff : Four p ∧ Three p ↔ ∀ t ∈ seven, p t := by
  simp [Four,Three,seven,four,Life.trio,and_assoc]

theorem exactly (t : Item) : (∀ m, Both m → m.a.goal t) ↔ t ∈ seven := by
  constructor
  · intro rule
    obtain ⟨m,b,e⟩ := (joint (fun i => i ∈ seven)).mpr ((list_iff _).mpr fun _ h => h)
    have yes := rule m b
    rw [e] at yes
    exact yes
  · exact fun ht m b => (list_iff _).mp ((joint _).mp ⟨m,b,rfl⟩) t ht

theorem inhabited : ∃ m, Both m ∧ m.a.Full := by
  obtain ⟨m,h,e⟩ := (joint (fun _ => True)).mpr ((list_iff _).mpr fun _ _ => trivial)
  exact ⟨m,h,fun i => by rw [e];trivial⟩

end Canon.Combine
