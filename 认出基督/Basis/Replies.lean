import Basis.Bethlehem

/-!
Two recorded replies. A reference in an answer attaches to a clause in
a prior turn, possibly the wrong one. No attribution, historical
utterance, belief, or truth follows from a speech as a matter of data
typing. The additional scene is an uncommitted comparison case.
The truth-function for the title is Named.named, unchanged.
-/
namespace Basis.Replies
set_option maxHeartbeats 8300000
set_option maxRecDepth 7300

inductive Venue where
  | well | court
  deriving DecidableEq, Repr
abbrev Scene := Option Venue
inductive Topic where
  | messiah | ordinary | witness | rival
  deriving DecidableEq, Repr

def term : Venue → String
  | .well => "弥赛亚"
  | .court => "基督"

structure Dialogue (X : Type) where
  vocabulary : Scene → String → Prop
  meaning : Scene → String → Topic
  responds : Scene → Scene
  affirms : Scene → Prop
  speaker : Scene → X
  ascribes : Scene → Topic → Prop
  occurs : Scene → Prop
  actor : Scene → X
  declares : Scene → Topic → Prop
  convinced : Topic → Prop
  fact : Topic → Prop

inductive Part where
  | word | sense | link | yes | name | event | person | copy
  deriving DecidableEq, Repr
inductive Step where
  | atPlace (v : Venue) (p : Part)
  | uptake | honest | discerning
  deriving DecidableEq, Repr

def writing := [Part.word,.sense,.link,.yes,.name]
def later := [Part.event,.person,.copy]
def reading (v) := Step.uptake :: writing.map (Step.atPlace v)
def history (v) := reading v ++ later.map (Step.atPlace v)
def route (v) := history v ++ [.honest,.discerning]
def page := route .well ++ (writing ++ later).map (Step.atPlace .court)

variable {X : Type} (x : X) (q : Prop) (d : Dialogue X)

def trueOf : Topic → Prop
  | .messiah => q
  | k => d.fact k

/-- Only the part of a question or preceding description to which
an unqualified first-person affirmation responds is in scope. -/
def uptake := ∀ s, d.affirms s → ∀ u, d.vocabulary (d.responds s) u →
  d.ascribes s (d.meaning (d.responds s) u)
def sincere := ∀ s, d.occurs s → d.actor s = x → ∀ k, d.declares s k → d.convinced k
def discerns := ∀ k, d.convinced k → trueOf q d k

def test : Step → Prop
  | .atPlace v .word => d.vocabulary (some v) (term v)
  | .atPlace v .sense => d.meaning (some v) (term v) = .messiah
  | .atPlace v .link => d.responds (some v) = some v
  | .atPlace v .yes => d.affirms (some v)
  | .atPlace v .name => d.speaker (some v) = x
  | .atPlace v .event => d.occurs (some v)
  | .atPlace v .person => d.actor (some v) = d.speaker (some v)
  | .atPlace v .copy => ∀ k, d.ascribes (some v) k → d.declares (some v) k
  | .uptake => uptake d
  | .honest => sincere x d
  | .discerning => discerns q d

def narrative (v : Venue) := d.speaker (some v) = x ∧ d.ascribes (some v) .messiah
def historical (v : Venue) := d.occurs (some v) ∧ d.actor (some v) = x ∧ d.declares (some v) .messiah
def receives (xs : List Step) := ∀ i ∈ xs, test x q d i

theorem sizes (v) :
    (reading v).length = 6 ∧ (history v).length = 9 ∧ (route v).length = 11 ∧
    (route v).Nodup ∧ page.length = 19 ∧ page.Nodup ∧ ∀ k, k ∈ page := by
  cases v <;> refine ⟨rfl,rfl,rfl,by decide,rfl,by decide,?_⟩ <;>
    intro i <;> cases i with
    | atPlace v a => cases v <;> cases a <;> decide
    | _ => decide

variable (v : Venue)
theorem story (h : receives x q d (reading v)) : narrative x d v := by
  have b : d.responds (some v) = some v :=
    h (.atPlace v .link) (by cases v <;> decide)
  have w : d.vocabulary (d.responds (some v)) (term v) := by
    rw [b]; exact h (.atPlace v .word) (by cases v <;> decide)
  have e : d.meaning (some v) (term v) = .messiah :=
    h (.atPlace v .sense) (by cases v <;> decide)
  have a := h .uptake (by cases v <;> decide) (some v)
    (h (.atPlace v .yes) (by cases v <;> decide)) (term v) w
  change d.ascribes (some v) (d.meaning (d.responds (some v)) (term v)) at a
  rw [b,e] at a
  exact ⟨h (.atPlace v .name) (by cases v <;> decide),a⟩

theorem speech (h : receives x q d (history v)) : historical x d v := by
  have a := story x q d v (fun i m => h i (List.mem_append_left _ m))
  have b : d.actor (some v) = d.speaker (some v) :=
    h (.atPlace v .person) (by cases v <;> decide)
  exact ⟨h (.atPlace v .event) (by cases v <;> decide),b.trans a.1,
    h (.atPlace v .copy) (by cases v <;> decide) _ a.2⟩

theorem bySpeaker (h : historical x d v) (s : sincere x d) (k : discerns q d) : q :=
  k _ (s _ h.1 h.2.1 _ h.2.2)

theorem result (h : receives x q d (route v)) : q :=
  bySpeaker x q d v (speech x q d v (fun i m => h i (List.mem_append_left _ m)))
    (h .honest (by cases v <;> decide)) (h .discerning (by cases v <;> decide))

end Basis.Replies
