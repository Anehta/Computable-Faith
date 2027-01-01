import Basis.UsageJointAnswers

/-!
A reference in a text, an event the text reports, the exact content
conveyed, its source, and the truth of what was asserted are all
different variables. Neither the recording nor the commission carries
a proof of the status. Messages may not even have occurred.
-/
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

inductive Kind where
  | finalKing | office | birth
  deriving DecidableEq, Repr

abbrev Claim (X : Type) := Kind × X

structure Report (X : Type) where
  Speech : Type
  first : Speech
  repeated : Speech
  term : Speech → String
  about : Speech → X
  found : X
  eighth : X
  meaning : Speech → String → Kind
  heard : Speech → Claim X
  entrusted : Speech → Claim X
  occurs : Speech → Prop
  commissioned : Speech → Prop
  rejects : Claim X → Prop
  office : X → Prop
  born : X → Prop

inductive Test where
  | word | retold | pointing | child | naming | sense
  | event | commission | copy | delivery | honest | knowledge
  deriving DecidableEq, Repr

def names := [Test.retold,.pointing,.child,.naming]
def wordAndName := Test.word :: names
def source := [Test.word,.sense,.event,.commission,.copy,.delivery,.honest,.knowledge]
def direct := source ++ names

variable {X : Type} (x : X) (m : X → Prop) (r : Report X)
def writes (s : r.Speech) : Claim X := (r.meaning s (r.term s),r.about s)

def actual (a : Claim X) := match a.1 with
  | .finalKing => m a.2
  | .office => r.office a.2
  | .birth => r.born a.2

def clear := ∀ a, ¬actual m r a → r.rejects a
def sincere := ∀ a, r.occurs a → r.commissioned a → ¬r.rejects (r.entrusted a)

def test : Test → Prop
  | .word => r.term r.first = "基督"
  | .retold => r.repeated = r.first
  | .pointing => r.about r.repeated = r.found
  | .child => r.found = r.eighth
  | .naming => r.eighth = x
  | .sense => r.meaning r.first "基督" = .finalKing
  | .event => r.occurs r.first
  | .commission => r.commissioned r.first
  | .copy => writes r r.first = r.heard r.first
  | .delivery => r.heard r.first = r.entrusted r.first
  | .honest => sincere r
  | .knowledge => clear m r

def takes (xs : List Test) := ∀ t ∈ xs, test x m r t
def attributed := r.term r.first = "基督" ∧ r.about r.first = x
def endorsed := ∀ s, r.occurs s → r.commissioned s → actual m r (r.entrusted s)

theorem shape : wordAndName.length = 5 ∧ source.length = 8 ∧ direct.length = 12 ∧ direct.Nodup ∧
    ∀ i, i ∈ direct := ⟨rfl,rfl,rfl,by decide,fun i => by cases i <;> decide⟩

theorem referent (q : takes x m r names) : r.about r.first = x := by
  have retold : r.repeated = r.first := q .retold (by decide)
  exact (congrArg r.about retold.symm).trans ((q .pointing (by decide)).trans
    ((q .child (by decide)).trans (q .naming (by decide))))

theorem reads (p : takes x m r wordAndName) : attributed x r :=
  ⟨p .word (by decide),referent x m r (fun _ a => p _ (List.mem_cons_of_mem _ a))⟩

theorem separate (a : sincere r) (b : clear m r) : endorsed m r := by
  intro s e k
  exact Classical.byContradiction (fun n => a _ e k (b _ n))

theorem delivery (h : takes x m r source) : m (r.about r.first) := by
  have g := separate m r (h .honest (by decide)) (h .knowledge (by decide)) _
    (h .event (by decide)) (h .commission (by decide))
  have u : writes r r.first = r.heard r.first := h .copy (by decide)
  have t : r.heard r.first = r.entrusted r.first := h .delivery (by decide)
  have a : r.term r.first = "基督" := h .word (by decide)
  have b : r.meaning r.first "基督" = .finalKing := h .sense (by decide)
  rw [←t,←u,writes,a,b] at g
  exact g

theorem positive (p : takes x m r direct) : m x := by
  have d := delivery x m r (fun _ u => p _ (List.mem_append.mpr (.inl u)))
  exact referent x m r (fun _ u => p _ (List.mem_append.mpr (.inr u))) ▸ d

theorem supports (b : clear m r) (a : sincere r) (e : r.occurs r.first)
    (k : r.commissioned r.first) : actual m r (r.entrusted r.first) :=
  separate _ _ a b _ e k

end Basis.Bethlehem
