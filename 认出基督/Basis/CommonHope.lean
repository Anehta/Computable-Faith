import Basis.Schema

/- A question about what must happen, without a reserved day of return.
Names, places and events may all fail to be as the reader expects. -/
namespace Basis.Hope

structure World where
  Person : Type
  Source : Type
  Human : Type
  father : Person
  son : Person
  spirit : Person
  essence : Person → Source
  mediates : Person → Prop
  given : Human → Prop
  dwells : Person → Human → Prop
  purpose : Source → Human → Prop
  deposit : Source → Human → Prop
  fulfilled : Source → Human → Nat → Prop
  mortality : Nat → Prop
  alive : Human → Nat → Prop
  here : Human → Nat → Prop
  face : Person → Human → Nat → Prop
  now : Nat

inductive Step where
  | oneSon | oneSpirit | entrusted | mediator | will | gift
  | faithful | death | life | home | meeting | pending
  deriving DecidableEq, Repr

def list : List Step := [.oneSon,.oneSpirit,.entrusted,.mediator,.will,.gift,
  .faithful,.death,.life,.pending,.home,.meeting]

theorem register : list.length = 12 ∧ list.Nodup ∧ ∀ i, i ∈ list := by
  refine ⟨rfl,by decide,?_⟩
  intro i
  cases i <;> decide

namespace World
variable (w : World)

/- "Here" refers to the restored human creation. "Face" is an encounter
in person, not merely shared power or an invisible indwelling.
No input states an occurrence of "visible", "finalAt" or a future date. -/
def rule : Step → Prop
  | .oneSon => w.essence w.son = w.essence w.father
  | .oneSpirit => w.essence w.spirit = w.essence w.father
  | .entrusted => ∃ i, w.given i ∧ w.dwells w.spirit i
  | .mediator => w.mediates w.son
  | .will => ∀ i, w.given i → w.purpose (w.essence w.father) i
  | .gift => ∀ i, w.dwells w.spirit i → w.deposit (w.essence w.spirit) i
  | .faithful => ∀ e i, w.purpose e i → w.deposit e i → ∃ d, w.fulfilled e i d
  | .death => ∀ e i d, w.fulfilled e i d → ∀ t, d ≤ t → ¬w.mortality t
  | .life => ∀ e i d, w.fulfilled e i d → ∀ t, d ≤ t → w.alive i t
  | .home => ∀ e i d, w.fulfilled e i d → ∀ t, d ≤ t → w.here i t
  | .meeting => ∀ p i d, w.mediates p → w.fulfilled (w.essence p) i d →
      ∃ t, d ≤ t ∧ w.face p i t
  | .pending => w.mortality w.now

def accepts (xs : List Step) := ∀ k ∈ xs, w.rule k
def all := ∀ k, w.rule k
def promised := ∃ i, w.purpose (w.essence w.father) i ∧ w.deposit (w.essence w.father) i
def achieved := ∃ i d, w.fulfilled (w.essence w.father) i d
def visible (p : w.Person) (t : Nat) := ∃ i, w.here i t ∧ w.face p i t
def finalAt (p : w.Person) (t : Nat) :=
  ∃ i, w.here i t ∧ w.face p i t ∧ ∀ u, t ≤ u → w.alive i u ∧ ¬w.mortality u
def openDay := ∃ t, w.visible w.son t
def future := ∃ t, w.now < t ∧ w.visible w.son t
def finalDay := ∃ t, w.now < t ∧ w.finalAt w.son t

theorem view {p t} (a : w.finalAt p t) : w.visible p t := by
  obtain ⟨i,g,f,_⟩ := a
  exact ⟨i,g,f⟩

theorem forward (a : w.finalDay) : w.future := by
  obtain ⟨d,h,c⟩ := a
  exact ⟨d,h,w.view c⟩

theorem someDay (a : w.future) : w.openDay := by
  obtain ⟨d,_,c⟩ := a
  exact ⟨d,c⟩

theorem still (a : w.rule .pending) {p t} (g : w.finalAt p t) : w.now < t := by
  obtain ⟨_,_,_,h⟩ := g
  exact Nat.lt_of_not_le (fun b => (h w.now b).2 a)

theorem acceptsAll : w.accepts list ↔ w.all :=
  ⟨fun h k => h k (register.2.2 k),fun h k _ => h k⟩

end World
end Basis.Hope
