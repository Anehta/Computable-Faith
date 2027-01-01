import Logos.Kingdom

/-!
Topics 22–26. A predication by nature is not strict identity of persons.
In particular the validity of interpreting 'Lord' this way is not inferred
from the occurrence of the same token. See also Articles.article24.
-/
namespace Logos.Articles
variable {q : World} (s : Sending q)

/-- No information about the subject other than the designated essence
is used for this predication. This is an explicit hermeneutical choice. -/
def ByEssence (q : World) (claim : q.P → Prop) :=
  Information.Factors q.b.essence claim

theorem by_essence {claim : q.P → Prop} (asKind : ByEssence q claim)
    {p : q.P} (once : claim p) (t : q.P) : claim t := by
  have same := (Information.identifiable_iff _ _ False).mp asKind p t (Expression.one_essence q.b p t)
  exact same ▸ once

/-- Topic 22. A common title for distinct persons follows under the
nature-reading, without identifying the Helper with the sender. -/
theorem article22 (lord : q.P → Prop) (called : lord q.jesus)
    (sense : ByEssence q lord) :
    lord s.helper ∧ lord q.spirit ∧ q.spirit ≠ q.jesus ∧
    ¬ ExactlyOne lord := by
  have apart := (article08 q).1.2.2
  have h := by_essence sense called q.spirit
  refine ⟨(article24 s).1.symm ▸ h,h,Ne.symm apart,?_⟩
  rintro ⟨p,_,one⟩
  exact apart ((one _ called).trans (one _ h).symm)

structure Honor (q : World) where
  worship : q.P → Prop
  glory : q.P → Prop
  father : worship q.father
  glorify : ∀ p, worship p → glory p

variable (t : Honor q)

/-- Topic 25. Necessity ('only the divine') is separated from sufficiency.
The additional equivalence is expensive in a three-person domain. -/
theorem article25 :
    ByEssence q t.worship ↔
    ((t.worship q.father ∧ t.glory q.father) ∧
     (t.worship q.jesus ∧ t.glory q.jesus) ∧
     (t.worship q.spirit ∧ t.glory q.spirit)) := by
  constructor
  · intro h
    have each (p) := by_essence h t.father p
    have both (p) : t.worship p ∧ t.glory p := ⟨each p,t.glorify p (each p)⟩
    exact ⟨both _,both _,both _⟩
  · intro h
    refine ⟨fun _ => True,fun x => propext (iff_true_intro ?_).symm⟩
    rcases (article08 q).2.1 x with rfl|rfl|rfl
    · exact h.1.1
    · exact h.2.1.1
    · exact h.2.2.1

theorem divine_only_insufficient (q : World) :
    ∃ h : Honor q, (∀ p, h.worship p → q.b.essence p = q.root) ∧ ¬ h.worship q.spirit :=
  ⟨⟨fun x => x = q.father,fun _ => True,rfl,fun _ _ => trivial⟩,
    fun p _ => q.same_bearer p,Ne.symm q.apart.2.1⟩

/-- Interpret the life-giving promise of Rom 8:11. The giver, the person
through whom life is conveyed, and the recipients are different arguments. -/
structure Promise (s : Sending q) where
  dwells : q.P → q.I → Prop
  hasGuest : ∃ i, dwells s.helper i
  belongs : q.I → q.P → Prop
  withChrist : ∀ i, dwells s.helper i → belongs i q.jesus
  pledged : q.P → q.I → Prop
  share : ∀ i, belongs i q.word → q.lives q.jesus q.third → pledged q.father i
  revivesThrough : q.P → q.P → q.I → Prop
  fulfill : ∀ i p, pledged q.father i → dwells p i → revivesThrough q.father p i

/-- Topic 23. A conditional promise with a nonempty recipient class.
An assertion about the channel does not replace the Father's action. -/
theorem article23 (r : Promise s) (k : Calendar q)
    (observed : q.Observed) (credible : q.Credible)
    (rest : AtRest k) (byThen : ByVisit k) :
    (∃ i, r.revivesThrough q.father q.spirit i) ∧
    ∀ i, r.dwells q.spirit i → r.revivesThrough q.father q.spirit i := by
  have living : q.lives q.jesus q.third := (article17 k observed credible rest byThen).2.1.2.1
  have help := (article24 s).1
  have all (i) (h : r.dwells q.spirit i) : r.revivesThrough q.father q.spirit i := by
    have own := r.withChrist i (help.symm ▸ h)
    rw [← q.identities.1] at own
    exact r.fulfill i _ (r.share i own living) h
  obtain ⟨i,inhabited⟩ := r.hasGuest
  exact ⟨⟨i,all i (help ▸ inhabited)⟩,all⟩

structure Prophecy (s : Sending q) where
  Text : Type
  prophet : q.I
  first : Text
  last : Text
  copied : Text → Text → Prop
  transmission : Walk copied first last
  moved : q.P → q.I → Prop
  speaks : q.I → Text → Prop
  behind : q.P → Text → Prop
  human : speaks prophet first
  inspiration : moved s.helper prophet
  credited : ∀ p i x, moved p i → speaks i x → behind p x
  faithful : ∀ p x y, copied x y → behind p x → behind p y

/-- Topic 26. A chain propagates attribution, not truth of every quoted
speaker's assertion in the transmitted text. -/
theorem article26 (p : Prophecy s) :
    p.speaks p.prophet p.first ∧ p.moved q.spirit p.prophet ∧
    p.behind q.spirit p.first ∧ p.behind q.spirit p.last := by
  have inspired : p.moved q.spirit p.prophet := (article24 s).1 ▸ p.inspiration
  have a := p.credited q.spirit _ _ inspired p.human
  exact ⟨p.human,inspired,a,Walk.transport p.transmission a
    (fun x y h step => p.faithful _ x y step h)⟩

noncomputable def sampleLord (p : sample.P) := sample.b.essence p = sample.root

theorem sampleLordAt : sampleLord sample.jesus ∧ ByEssence sample sampleLord :=
  ⟨sample.same_bearer _,fun e => e = sample.root,fun _ => rfl⟩

noncomputable def honorSample : Honor sample :=
  ⟨sampleLord,sampleLord,sample.same_bearer _,fun _ h => h⟩

noncomputable def promiseSample (extra : Prop) : Promise (sendingSample extra) where
  dwells p i := p = sample.spirit ∧ i = true
  hasGuest := ⟨true,rfl,rfl⟩
  belongs i p := p = sample.jesus ∧ i = true
  withChrist _ h := ⟨rfl,h.2⟩
  pledged p i := p = sample.father ∧ i = true
  share _ h _ := ⟨rfl,h.2⟩
  revivesThrough p t i := p = sample.father ∧ t = sample.spirit ∧ i = true
  fulfill _ _ a b := ⟨a.1,b⟩

noncomputable def prophecySample (extra : Prop) : Prophecy (sendingSample extra) where
  Text := Nat
  prophet := true
  first := 1
  last := 3
  copied i j := i+1 = j
  transmission := .step (.step .stay rfl) rfl
  moved p i := p = sample.spirit ∧ i = true
  speaks i x := i = true ∧ x = 1
  behind p x := p = sample.spirit ∧ 1 ≤ x
  human := ⟨rfl,rfl⟩
  inspiration := ⟨rfl,rfl⟩
  credited _ _ _ h d := ⟨h.1,by have := d.2; omega⟩
  faithful _ _ _ step h := ⟨h.1,by have := h.2; omega⟩

end Logos.Articles
