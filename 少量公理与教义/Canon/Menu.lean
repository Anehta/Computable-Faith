import Canon.Combine

/-! 31 original questions, nine creation clauses, eleven life clauses,
and two optional semantic safeguards (53 candidates). No Interpretation. -/
namespace Canon.Menu
open Free
open Life (Account)
open Combine (seven)

inductive Choice where
  | item (t : Item)
  | creation (w : Word.Term)
  | life (s : Life.Step)
  | link
  | start
  deriving Repr, DecidableEq

def law (m : Account) : Choice → Prop
  | .item t => m.a.goal t
  | .creation w => Word.law m.a w
  | .life s => Life.law m s
  | .link => ∀ t, m.a.died < t → m.a.lives m.a.jesus t → m.a.event
  | .start => m.a.start ≤ m.a.died

def Full (m : Account) := m.a.Full
def Accept (m : Account) (xs : List Choice) := ∀ i ∈ xs, law m i

def other : List Item := [
  .t01,.t02,.t03,.t06,.t07,.t08,.t11,.t12,.t13,.t14,.t15,.t16,.t19,.t20,.t21,.t22,.t24,.t25,.t26,.t27,.t28,.t29,.t30,.t31]
def outside := other.map Choice.item

def candidates : List Choice :=
  items.map Choice.item ++ (Word.need .group).map Choice.creation ++
    (Life.need .three).map Choice.life ++ [.link,.start]

theorem inventory : candidates.length = 53 ∧ candidates.Nodup ∧ ∀ i, i ∈ candidates := by
  refine ⟨rfl,by decide,?_⟩
  intro i
  cases i with
  | item t => cases t <;> decide
  | creation w => cases w <;> decide
  | life s => cases s <;> decide
  | _ => decide

theorem other_spec (i : Item) : i ∈ other ↔ i ∉ seven := by cases i <;> decide

def Main (xs : List Choice) := ∀ t ∈ other, Choice.item t ∈ xs

def Works (xs : List Choice) :=
  (.item .t10 ∈ xs ∨ .creation .via ∈ xs) ∧
    (.item .t04 ∈ xs ∨ (.creation .visible ∈ xs ∧ .creation .invisible ∈ xs ∧
      (.item .t09 ∈ xs ∨ .creation .noSelf ∈ xs)))

def Grace (xs : List Choice) :=
  .life .overlap ∈ xs ∧ .life .change ∈ xs ∧ .life .warning ∈ xs

def Day (xs : List Choice) :=
  .item .t17 ∈ xs ∨ (.life .rest ∈ xs ∧
    (.item .t18 ∈ xs ∨ .life .byThird ∈ xs) ∧
    (Grace xs ∨ (.item .t18 ∈ xs ∧ .link ∈ xs)))

def Alive (xs : List Choice) :=
  .item .t18 ∈ xs ∨ (.life .livingGod ∈ xs ∧ .life .endures ∈ xs ∧
    (.life .embodiment ∈ xs ∨ .start ∈ xs))

def Promise (xs : List Choice) :=
  .item .t23 ∈ xs ∨ (.life .guest ∈ xs ∧ .life .raise ∈ xs)

def Plan (xs : List Choice) := Main xs ∧ Works xs ∧ Day xs ∧ Alive xs ∧ Promise xs

variable {xs : List Choice} {m : Account}
def Have (m : Account) := ∀ t ∈ other, m.a.goal t

theorem at_work (a : Accept m xs) (otherTrue : Have m) (ok : Works xs) :
    Combine.Four m.a.goal := by
  have one := otherTrue .t01 (by decide)
  have son := fifth _ (otherTrue .t06 (by decide)) (otherTrue .t13 (by decide))
  have through : m.a.goal .t10 :=
    ok.1.elim (a (.item .t10)) (fun via => Word.all_made _ (a _ via) son)
  have all : m.a.goal .t04 := by
    rcases ok.2 with t|⟨x,y,no⟩
    · exact a _ t
    have unmade : ¬ m.a.made (m.a.essence m.a.jesus) := by
      rcases no with given|rule
      · exact (a _ given).2
      · exact fun h => a _ rule m.a.jesus h (through _ h)
    obtain ⟨e,common,_⟩ := one
    obtain ⟨v,vx,mx⟩ := a _ x
    obtain ⟨u,uy,my⟩ := a _ y
    refine ⟨fun z made => ?_,⟨v,vx,mx,through v mx⟩,⟨u,uy,my,through u my⟩⟩
    have root : m.a.root = e := common.2.2.2 _
    have same : m.a.essence m.a.jesus = m.a.root := (common.2.2.2 _).trans root.symm
    exact ⟨root.symm ▸ common.1 z,fun eq => unmade ((same.trans eq).symm ▸ made)⟩
  exact ⟨all,son,ninth _ all (Or.inl one) (Or.inl son),through⟩

theorem dated (a : Accept m xs) (ok : Day xs) : m.a.goal .t17 := by
  rcases ok with t|⟨rest,byThen,reason⟩
  · exact a _ t
  have ev : m.a.event := by
    rcases reason with ⟨g,b,c⟩|⟨live,connect⟩
    · exact Paul.risen (a _ g) (a _ b) (a _ c)
    · exact a _ connect m.a.third (Nat.lt_add_of_pos_right (by decide))
        (((a _ live).2 m.a.third (Nat.le_refl _)).2)
  have bound : Life.law m .byThird := by
    rcases byThen with life|limit
    · exact fun _ => ⟨m.a.third,Nat.lt_add_of_pos_right (by decide),Nat.le_refl _,
        ((a _ life).2 _ (Nat.le_refl _)).2⟩
    · exact a _ limit
  obtain ⟨t,l,u,y⟩ := bound ev
  have lower (n) (gt : m.a.died < n) (alive : m.a.lives m.a.jesus n) : m.a.third ≤ n := by
    have ne : n ≠ m.a.died+1 := fun e => a _ rest (e ▸ alive)
    unfold Data.third
    omega
  have same := Nat.le_antisymm u (lower t l y)
  have first : m.a.Earliest m.a.third := ⟨same ▸ l,same ▸ y,lower⟩
  exact ⟨ev,first,_,first,fun _ k => Nat.le_antisymm (k.2.2 _ first.1 first.2.1)
    (first.2.2 _ k.1 k.2.1)⟩

theorem life (a : Accept m xs) (otherTrue : Have m) (son : m.a.goal .t05)
    (day : m.a.goal .t17) (ok : Alive xs) : m.a.goal .t18 := by
  rcases ok with t|⟨divine,step,body⟩
  · exact a _ t
  have dead := (otherTrue .t15 (by decide)).2.2.2.2.2
  rw [← son.1] at dead
  refine ⟨⟨a _ divine,dead⟩,?_⟩
  intro t ht
  have y := Life.continuing m (a _ step) _ day.2.1.1 day.2.1.2.1 t ht
  refine ⟨?_,y⟩
  rcases body with rule|start
  · exact a _ rule _ y
  · have past : m.a.start ≤ t :=
      Nat.le_trans (a _ start) (Nat.le_trans (Nat.le_of_lt day.2.1.1) ht)
    exact (((otherTrue .t13 (by decide)).1.2.2.2 t past).1 _).mpr (Or.inr rfl)

theorem spirit (a : Accept m xs) (day : m.a.goal .t17) (ok : Promise xs) :
    m.a.goal .t23 := by
  rcases ok with t|⟨guest,rule⟩
  · exact a _ t
  obtain ⟨x,h⟩ := a _ guest
  exact ⟨⟨x,a _ rule day.1 x h⟩,a _ rule day.1⟩

theorem sufficient (ok : Plan xs) : Enough law Full xs := by
  intro v a
  have main : Have v := fun t ht => a _ (ok.1 t ht)
  have works := at_work a main ok.2.1
  have whenDay := dated a ok.2.2.1
  have future := life a main works.2.1 whenDay ok.2.2.2.1
  have gift := spirit a whenDay ok.2.2.2.2
  have all := (Combine.list_iff _).mp ⟨works,whenDay,future,gift⟩
  intro t
  by_cases i : t ∈ seven
  · exact all _ i
  · exact main _ ((other_spec _).mpr i)

end Canon.Menu
