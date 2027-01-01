import Logos.Custody
import Logos.Bridges

/-!
Topics 19–21 and 30. A model of promised succession and judgment. Distinguish
a life-tenure premise from an assertion of permanent kingship. The witnesses
for ascent and return are not inferences from physics.
-/
namespace Logos.Articles
variable {q : World}

structure Accession (n : Narrative q) where
  bearer : q.P
  ascends : q.P → Nat → Prop
  seat : q.P → Nat → Prop
  appears : q.P → Nat → Prop
  throne : Nat → Option q.P
  ascent : Nat
  coming : Nat
  link : n.who n.grave = some bearer
  ascension : ascends bearer ascent
  placed : ∀ p t, ascends p t → seat p t
  installed : ∀ p t, seat p t → throne t = some p
  after : q.third ≤ ascent
  later : ascent < coming
  announced : ∀ p, ascends p ascent → appears p coming

variable {n : Narrative q} (a : Accession n)

/-- Topic 19. The same bearer, with a royal rather than spatial reading of
the seat. A personal return is an explicit proclamation in this model. -/
theorem article19 :
    a.ascends q.jesus a.ascent ∧ a.seat q.jesus a.ascent ∧
    a.throne a.ascent = some q.jesus ∧ a.appears q.jesus a.coming := by
  have tomb : n.who n.grave = some q.word := (article15 n).1.2.2.2.2
  have who : a.bearer = q.jesus :=
    (Option.some.inj (a.link.symm.trans tomb)).trans q.identities.1
  have asc := a.ascension
  rw [who] at asc
  have seat := a.placed _ _ asc
  exact ⟨asc,seat,a.installed _ _ seat,a.announced _ asc⟩

variable (k : Calendar q)

def Tenure : Prop := ∀ p t, a.ascent ≤ t → a.throne t = some p → a.throne (t+1) ≠ some p →
    ¬ q.lives p t ∨ ¬ q.lives p (t+1)

/-- Topic 21. Every later date, not just a final date in a finite table. -/
theorem article21 (rule : Tenure a) (observed : q.Observed) (credible : q.Credible)
    (rest : AtRest k) (byThen : ByVisit k) :
    ∀ t, a.ascent ≤ t → a.throne t = some q.jesus := by
  have living := (article18 k observed credible rest byThen).2
  intro t h
  induction t with
  | zero =>
    have same := Nat.eq_zero_of_le_zero h
    rw [← same]
    exact (article19 a).2.2.1
  | succ t ih =>
    by_cases same : a.ascent = t+1
    · rw [← same]
      exact (article19 a).2.2.1
    have le : a.ascent ≤ t := by omega
    have low := Nat.le_trans a.after le
    apply Classical.byContradiction
    intro removed
    rcases rule q.jesus t le (ih le) removed with gone|gone
    · exact gone (living t low).2
    · exact gone (living _ (Nat.le.step low)).2

/-- A chart of addressees, not an empirical claim that transmission
among human agents can bring about resurrection. -/
structure Summons (q : World) where
  live : q.I → Prop
  dead : q.I → Prop
  covers : ∀ i, live i ∨ dead i
  separate : ∀ i, live i → ¬ dead i
  aliveOne : ∃ i, live i
  deadOne : ∃ i, dead i
  hears : q.I → Prop
  emerges : q.I → Prop
  raised : q.I → Prop
  Address : Type
  first : Address
  place : q.I → Address
  extendsTo : Address → Address → Prop
  declared : Address → Prop
  start : declared first
  propagate : ∀ a b, declared a → extendsTo a b → declared b
  includes : ∀ i, dead i → Walk extendsTo first (place i)
  response : ∀ i, dead i → declared (place i) → hears i
  comes : ∀ i, hears i → emerges i
  meaning : ∀ i, dead i → emerges i → raised i

variable (s : Summons q)

def assembly : Bridges.Gathering where
  Person := q.I
  dead := s.dead
  addressed i := s.dead i ∧ s.declared (s.place i)
  hears := s.hears
  emerges := s.emerges
  raised := s.raised
  someDead := s.deadOne
  scope i h := ⟨h,Walk.transport (s.includes i h) s.start s.propagate⟩
  call i h := s.response i h.1 h.2
  comes := s.comes
  meaning := s.meaning

/-- Topic 30. The range of the summons, not inference from just one case. -/
theorem article30 :
    (∃ i, s.dead i ∧ s.raised i) ∧
    ∀ i, s.dead i → s.hears i ∧ s.emerges i ∧ s.raised i := by
  refine ⟨Bridges.not_empty (assembly s),?_⟩
  intro i h
  have heard := (assembly s).call i ((assembly s).scope i h)
  exact ⟨heard,s.comes i heard,Bridges.summons (assembly s) i h⟩

structure Judgment (a : Accession n) (s : Summons q) where
  sentFor : q.I → Prop
  judges : q.P → q.I → Prop
  present : ∀ i, s.live i → sentFor i
  recalled : ∀ i, s.raised i → sentFor i
  court : ∀ p i, a.appears p a.coming → a.throne a.coming = some p → sentFor i → judges p i

/-- Topic 20. Nonempty classes of the living and the dead and a common
judge. The verdict for an individual is deliberately left unspecified. -/
theorem article20 (j : Judgment a s) (rule : Tenure a) (observed : q.Observed) (credible : q.Credible)
    (rest : AtRest k) (byThen : ByVisit k) :
    (∀ i, j.judges q.jesus i) ∧
    ∃ i l, i ≠ l ∧ s.dead i ∧ s.live l ∧ j.judges q.jesus i ∧ j.judges q.jesus l := by
  have judge (i) : j.judges q.jesus i := by
    have seat := article21 a k rule observed credible rest byThen _ (Nat.le_of_lt a.later)
    apply j.court _ _ (article19 a).2.2.2 seat
    rcases s.covers i with now|thenDead
    · exact j.present i now
    · exact j.recalled i ((article30 s).2 i thenDead).2.2
  obtain ⟨i,hi⟩ := s.deadOne
  obtain ⟨l,hl⟩ := s.aliveOne
  exact ⟨judge,i,l,fun same => s.separate l hl (same ▸ hi),hi,hl,judge i,judge l⟩

/-- On the post-accession interval this transfer rule is also necessary.
Given the continued life of the subject, it is correspondingly strong. -/
theorem tenure_exact (observed : q.Observed) (credible : q.Credible)
    (rest : AtRest k) (byThen : ByVisit k) :
    Tenure a ↔ ∀ t, a.ascent ≤ t → a.throne t = some q.jesus := by
  refine ⟨fun h => article21 a k h observed credible rest byThen,?_⟩
  intro h p t hle on removed
  exact False.elim (removed ((h (t+1) (Nat.le.step hle)).trans ((h t hle).symm.trans on)))

noncomputable def throneSample (keep : Prop) (delay : Nat) : Accession passionSample := by
  classical
  exact {
    bearer := sample.jesus
    ascends := fun p t => p = sample.jesus ∧ t = 5
    seat := fun p t => p = sample.jesus ∧ t = 5
    appears := fun p t => p = sample.jesus ∧ t = 6+delay
    throne := fun t => if t = 5 ∨ (keep ∧ 5 ≤ t) then some sample.jesus else none
    ascent := 5
    coming := 6+delay
    link := rfl
    ascension := ⟨rfl,rfl⟩
    placed := fun _ _ h => h
    installed := by rintro p t ⟨rfl,rfl⟩; simp
    after := by decide
    later := by omega
    announced := fun _ h => ⟨h.1,rfl⟩
  }

theorem tenureSample (delay : Nat) : Tenure (throneSample True delay) := by
  refine (tenure_exact _ dates believeSample.1 believeSample.2 within_dates.1 within_dates.2).mpr ?_
  intro t h
  change 5 ≤ t at h
  simp [throneSample,h]

theorem throne_can_end : ¬ Tenure (throneSample False 0) ∧
    (throneSample False 0).throne 6 ≠ some sample.jesus := by
  have last : (throneSample False 0).throne 6 ≠ some sample.jesus := by simp [throneSample]
  exact ⟨fun h => last (article21 _ dates h believeSample.1 believeSample.2
    within_dates.1 within_dates.2 6 (by decide)),last⟩

theorem unbounded_date (n : Nat) :
    Tenure (throneSample True n) ∧ n < (throneSample True n).coming ∧
    (throneSample True n).throne = (throneSample True 0).throne := by
  exact ⟨tenureSample _,by change n < 6+n; omega,rfl⟩

noncomputable def assemblySample : Summons sample where
  live (i : Bool) := i = false
  dead (i : Bool) := i = true
  covers i := by change Bool at i; cases i <;> simp
  separate _ a b := Bool.false_ne_true (a.symm.trans b)
  aliveOne := ⟨false,rfl⟩
  deadOne := ⟨true,rfl⟩
  hears (i : Bool) := i = true
  emerges (i : Bool) := i = true
  raised (i : Bool) := i = true
  Address := Nat
  first := 0
  place _ := 2
  extendsTo i j := j = i+1
  declared _ := True
  start := trivial
  propagate _ _ _ _ := trivial
  includes _ _ := .step (.step .stay rfl) rfl
  response _ h _ := h
  comes _ h := h
  meaning _ h _ := h

noncomputable def judgmentSample (delay : Nat) :
    Judgment (throneSample True delay) assemblySample where
  sentFor _ := True
  judges p _ := p = sample.jesus
  present _ _ := trivial
  recalled _ _ := trivial
  court _ _ a _ _ := a.1

end Logos.Articles
