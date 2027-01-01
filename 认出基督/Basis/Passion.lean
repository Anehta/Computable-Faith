import Basis.Supper
import Basis.SixBack

/-!
A restricted class of *document* models. Do not export a fact about a
constructed record as a fact about the unmodified world. The three
switches below are interpretation choices, not results of string matching.
The clock here is a relative sequence, not a proposed date in history.
-/
namespace Basis.Passion
open Canon.Free Short Supper

inductive Ref where
  | order | cross | expiry | grave
  deriving DecidableEq, Repr

structure Reading where
  caption : Bool
  burial : Bool
  cup : Bool
  deriving DecidableEq, Repr

def accepted : Reading := ⟨true,true,true⟩

def link : Ref → Ref → Prop
  | .order, .cross => True
  | .cross, .expiry => True
  | .expiry, .grave => True
  | _, _ => False

def order (d : Nat) : Ref → Nat
  | .order => d - 2
  | .cross => d - 1
  | .expiry => d
  | .grave => d + 1

def named (c : Reading) : Ref → Bool
  | .order => sent
  | .cross => placard && c.caption
  | .expiry => endLife
  | .grave => requested && c.burial

variable (v : Setting) (c : Reading)

abbrev page : Setting := {v with
  hand := link
  a := {v.a with
    Ref := Ref
    who := fun r => if named c r then some v.a.jesus else none
    tick := order v.a.died
    order := .order
    cross := .cross
    expiry := .expiry
    grave := .grave
    pilate := fun r => r = .order ∧ sent
    crucified := fun r => r = .cross ∧ hung
    deadAt := fun r => r = .expiry ∧ endLife
    buried := fun r => r = .grave ∧ tomb
    forSins := fun r => r = .expiry ∧ c.cup = true ∧ purpose } }

def victim (r : Ref) := (page v c).a.who r
theorem names_all (r) : victim v accepted r = some v.a.jesus := by
  obtain ⟨p,_,s,e,b,_⟩ := names
  cases r <;> simp [victim,page,accepted,named,p,s,e,b]

theorem identifies :
    (∀ r, victim v c r = some v.a.jesus) ↔ c.caption = true ∧ c.burial = true := by
  obtain ⟨p,_,s,e,b,_⟩ := names
  constructor
  · intro g
    have a := g .cross
    have h := g .grave
    simpa [victim,page,named,s,b] using And.intro a h
  · rintro ⟨u,a⟩ r
    cases r <;> simp [victim,page,named,p,s,e,b,u,a]

theorem aim : (page v c).a.forSins (page v c).a.expiry ↔ c.cup = true :=
  ⟨fun h => h.2.1,fun e => ⟨rfl,e,language.1⟩⟩

theorem justice (h : (page v c).a.goal .t16) : c.cup = true := by
  obtain ⟨_,_,_,p,_⟩ := h
  exact (aim v c).mp p

theorem alignment (h : (page v c).a.goal .t15) :
    c.caption = true ∧ c.burial = true := by
  have p := h.1.2.1.2
  have b := h.1.2.2.2.2
  by_cases e : c.caption = true
  · refine ⟨e,?_⟩
    apply Classical.byContradiction
    intro n
    simp [page,named,n] at b
  · simp [page,named,e] at p

theorem rightReading (h : Previous.fragment (page v c)) : c = accepted := by
  obtain ⟨a,b⟩ := alignment v c (h .t15 (by decide))
  have g := justice v c (h .t16 (by decide))
  cases c
  simpa [accepted] using And.intro a (And.intro b g)

def clock := 2 ≤ v.a.died
def death := ¬v.a.lives v.a.jesus v.a.died
def effect := ∀ i, v.a.included i → v.a.Repairs (some v.a.jesus) (v.a.need i) →
    v.a.heals v.a.jesus i

def sceneKeys := [Key.governor,Key.crucifixion,Key.death,Key.grave,Key.prisoner,
  Key.toCross,Key.toDeath,Key.toBurial,Key.sameVictim,Key.later,Key.deathIndex,
  Key.trulyDead,Key.atoning]

theorem scene (d : clock v) (n : death v) : allows (page v accepted) sceneKeys := by
  obtain ⟨p,f,_,e,_,b⟩ := names
  intro k m
  simp only [sceneKeys,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨rfl,p⟩
  · exact ⟨rfl,f⟩
  · exact ⟨rfl,e⟩
  · exact ⟨rfl,b⟩
  · exact names_all v _
  · trivial
  · trivial
  · trivial
  · exact fun i j _ => (names_all v i).trans (names_all v j).symm
  · intro i j m
    change link i j at m
    change order v.a.died i < order v.a.died j
    unfold clock at d
    cases i <;> cases j <;> simp [link,order] at m ⊢ <;> omega
  · rfl
  · intro r x g t
    change r = Ref.expiry ∧ endLife at g
    obtain ⟨rfl,_⟩ := g
    have E : v.a.jesus = x := Option.some.inj ((names_all v _).symm.trans t)
    subst x
    exact n
  · exact (aim v accepted).mpr rfl

theorem healing : useAt (page v accepted) .benefit ↔ effect v := by
  constructor
  · exact fun a i => a _ i (names_all v _) ((aim v accepted).mpr rfl)
  · intro h p i x _
    have e : v.a.jesus = p := Option.some.inj ((names_all v _).symm.trans x)
    subst p
    exact h i

end Basis.Passion
