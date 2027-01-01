import Logos.Pascha

/-!
Topics 15 and 16 distinguish a historical sequence as represented, a
Christological interpretation of the servant, and the meaning of the death.
Narrative times order actions within the account. They are not day numbers.
-/
namespace Logos.Articles
open Communion
variable (q : World)

structure Narrative where
  Ref : Type
  who : Ref → Option q.P
  tick : Ref → Nat
  next : Ref → Ref → Prop
  transfer : ∀ i j, next i j → who i = who j
  later : ∀ i j, next i j → tick i < tick j
  order : Ref
  cross : Ref
  expiry : Ref
  grave : Ref
  pilate : Ref → Prop
  crucified : Ref → Prop
  dead : Ref → Prop
  buried : Ref → Prop
  subject : who order = some q.jesus
  court : pilate order
  nail : crucified cross
  death : dead expiry
  tomb : buried grave
  handed : next order cross
  final : next cross expiry
  laid : next expiry grave

variable {q} (n : Narrative q)

def StoryOf (p : q.P) :=
  (n.pilate n.order ∧ n.who n.order = some p) ∧
  (n.crucified n.cross ∧ n.who n.cross = some p) ∧
  (n.dead n.expiry ∧ n.who n.expiry = some p) ∧
  (n.buried n.grave ∧ n.who n.grave = some p)

theorem reference_chain {i j} (path : Walk n.next i j) :
    n.who i = n.who j ∧ n.tick i ≤ n.tick j := by
  induction path with
  | stay => exact ⟨rfl,Nat.le_refl _⟩
  | step _ h ih =>
    exact ⟨ih.1.trans (n.transfer _ _ h),Nat.le_trans ih.2 (Nat.le_of_lt (n.later _ _ h))⟩

/-- Topic 15. A single subject and a strict temporal order, given four
local records with a valid chain of custody. -/
theorem article15 :
    StoryOf n q.word ∧ ExactlyOne (StoryOf n) ∧
    n.tick n.order < n.tick n.expiry ∧ n.tick n.cross < n.tick n.grave ∧
    n.tick n.order < n.tick n.grave ∧ ¬ q.lives q.word q.died := by
  have a : Walk n.next n.order n.cross := .step .stay n.handed
  have b := Walk.step a n.final
  have c := Walk.step b n.laid
  have same (j) (h : Walk n.next n.order j) :
      n.who j = some q.jesus := (reference_chain n h).1.symm.trans n.subject
  have story : StoryOf n q.jesus :=
    ⟨⟨n.court,n.subject⟩,⟨n.nail,same _ a⟩,⟨n.death,same _ b⟩,n.tomb,same _ c⟩
  have earlier := Nat.lt_trans (n.later _ _ n.handed) (n.later _ _ n.final)
  have later := Nat.lt_trans (n.later _ _ n.final) (n.later _ _ n.laid)
  rw [q.identities.1]
  exact ⟨story,⟨q.jesus,story,fun _ h => Option.some.inj (h.1.2.symm.trans n.subject)⟩,
    earlier,later,Nat.lt_trans earlier (n.later _ _ n.laid),q.h.mortal⟩

/-- Reading the servant as the one identified in an apostolic exposition
is a substantive hermeneutic decision. 'healing' is used here as the
text's redemptive predicate; it is not an empirical medical claim. -/
structure Exposition where
  servant : q.P
  expounded : q.P → Prop
  reference : ExactlyOne expounded
  passage : expounded servant
  teaching : expounded q.jesus
  forSins : n.Ref → Prop
  confession : forSins n.expiry
  heals : q.P → q.I → Prop
  included : q.I → Prop
  someone : ∃ i, included i
  wounds : ∀ i, included i → heals servant i

/-- Topic 16. The one to whom the servant reading is applied is also
the one buried and the subject of the statement 'for sins'. -/
theorem article16 (e : Exposition n) :
    ∃ p, p = q.word ∧ n.who n.expiry = some p ∧ e.forSins n.expiry ∧
      n.buried n.grave ∧ n.who n.grave = some p ∧
      (∃ i, e.heals p i) ∧ (∀ i, e.included i → e.heals p i) := by
  have id : e.servant = q.word :=
    (Christology.unique_reference e.reference e.passage e.teaching).trans q.identities.1.symm
  have trace := (article15 n).1.2.2
  obtain ⟨i,h⟩ := e.someone
  have all : ∀ i, e.included i → e.heals q.word i := id ▸ e.wounds
  exact ⟨q.word,rfl,trace.1.2,e.confession,trace.2.1,trace.2.2,⟨i,all i h⟩,all⟩

noncomputable def passionSample : Narrative sample where
  Ref := Nat
  who _ := some sample.jesus
  tick := id
  next i j := j = i+1
  transfer _ _ _ := rfl
  later _ _ e := e ▸ Nat.lt_succ_self _
  order := 0
  cross := 1
  expiry := 2
  grave := 3
  pilate i := i = 0
  crucified i := i = 1
  dead i := i = 2
  buried i := i = 3
  subject := rfl
  court := rfl
  nail := rfl
  death := rfl
  tomb := rfl
  handed := rfl
  final := rfl
  laid := rfl

noncomputable def interpretationSample : Exposition passionSample where
  servant := sample.word
  expounded p := p = sample.jesus
  reference := ⟨_,rfl,fun _ h => h⟩
  passage := sample.identities.1
  teaching := rfl
  forSins x := x = passionSample.expiry
  confession := rfl
  heals p i := p = sample.word ∧ i = true
  included i := i = true
  someone := ⟨true,rfl⟩
  wounds _ h := ⟨rfl,h⟩

end Logos.Articles
