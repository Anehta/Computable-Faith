import Logos.Articles

/-!
Study topics 01,03–10. No thesis here identifies a formal least element
with God in the actual world. The names are interpretation parameters.
A "world before creation" is an index satisfying an explicit predicate.
-/
namespace Logos.Articles
open Synthesis Derivation Communion Expression Convergence Attributes
variable (q : World)

/-- Topic 01. One necessary, perfect common ground. -/
theorem article01 : One q.divine := (from_generator q.b).1

/-- Topic 05. Exactly one begotten role, occupied by the identified Jesus. -/
theorem article05 :
    q.jesus = q.word ∧ q.divine.role q.jesus = .begotten ∧
    ∀ p, q.divine.role p = .begotten → p = q.jesus :=
  ⟨q.identities.1.symm,q.identities.2.2.1,
    fun _ h => q.role_unique (h.trans q.identities.2.2.1.symm)⟩

/-- Topic 08. Distinction and exhaustive enumeration live in P, identity in E. -/
theorem article08 :
    Distinct q.father q.jesus q.spirit ∧
    (∀ p, p = q.father ∨ p = q.jesus ∨ p = q.spirit) ∧
    (∀ p, q.b.essence p = q.root) ∧ Ground.Necessary q.b.real q.root ∧
    Modal.Perfect q.divine.positive q.root := by
  obtain ⟨e,⟨_,all,good,same⟩,_⟩ := article01 q
  have atRoot : q.root = e := same q.father
  have one : Ground.Necessary q.b.real q.root ∧ Modal.Perfect q.divine.positive q.root := by
    rw [atRoot]
    exact ⟨all,good⟩
  rw [← q.identities.1]
  exact ⟨q.apart,q.covers,q.same_bearer,one⟩

/-- The frame can have arbitrarily many worlds, observers, recipients, and
outcomes. The predicates for abilities are relative to this selected domain. -/
structure PowersOf where
  Observation : Type
  Outcome : Type
  see : q.E → q.W → Observation
  offer : q.E → q.I → Outcome → Prop
  image : q.P → q.W → Observation

variable {q} (a : PowersOf q)

def Comparison : Prop :=
  Separate a.see ∧ Merges (Facts a.see) ∧ Merges (Offers a.offer) ∧
  Unimproved (Facts a.see) q.root ∧ Unimproved (Offers a.offer) q.root

/-- Topic 03. An exact criterion rather than a pair of superlative labels. -/
theorem article03 : Comparison a ↔
    AllQuestions (a.see q.root) ∧ PreservesOpportunity a.offer q.root := by
  rw [knowledge,opportunity]
  exact ⟨fun ⟨s,f,m,k,v⟩ => ⟨⟨s,f,k⟩,m,v⟩,fun ⟨⟨s,f,k⟩,m,v⟩ => ⟨s,f,m,k,v⟩⟩

def FaithfulImage : Prop :=
  ∀ x y, a.image q.word x = a.image q.word y → a.see q.root x = a.see q.root y

/-- Topic 07. Reflecting a distinguishing source without losing information
is exactly what makes all of its world distinctions readable in the image.
No mechanism of generation is inferred from the metaphor alone. -/
theorem article07 (comp : Comparison a) :
    FaithfulImage a ↔ AllQuestions (a.image q.jesus) := by
  rw [← q.identities.1,all_answers_iff]
  have source := (all_answers_iff _).mp (((article03 a).mp comp).1)
  exact ⟨fun h x y e => source x y (h x y e),
    fun h x y e => congrArg (a.see q.root) (h x y e)⟩

/-- A distinct assumption relates the fixed personal roles to status
in other worlds. Necessary existence of the essence alone does not do so. -/
structure Prior (q : World) where
  before : q.W → Prop
  present : q.W → q.P → Prop
  byNature : ∀ w p, q.b.real w (q.b.essence p) → present w p
  glory : q.W → q.P → q.P → Prop
  shown : ∃ w, before w ∧ glory w q.father q.word

/-- Topic 06. The bearer of the filial role is present prior to the world
under this interpretation. One witness to shared glory is NOT turned into
an account of the mechanism of eternal generation. -/
theorem article06 (p : Prior q) :
    (∀ w, p.present w q.jesus) ∧
    (∃ w, p.before w ∧ p.present w q.father ∧ p.present w q.jesus ∧
      p.glory w q.father q.jesus) ∧
    ExactlyOne (fun x => q.divine.role x = .begotten) := by
  have all (w) (x) : p.present w x := by
    apply p.byNature
    rw [q.same_bearer x]
    exact (article08 q).2.2.2.1 w
  obtain ⟨w,pre,sharing⟩ := p.shown
  rw [q.identities.1] at sharing
  exact ⟨fun t => all t _,⟨w,pre,all w _,all w _,sharing⟩,
    q.jesus,(article05 q).2⟩

/-- The mediation of a work need only be given on its primary acts.
A rank prevents an infinite regress of entirely secondary causes. -/
structure Craft (q : World) where
  made : q.E → Prop
  visible : q.E → Prop
  first : q.E → Prop
  rank : q.E → Nat
  step : q.E → q.E → Prop
  through : q.P → q.E → Prop
  stages : ∀ x, made x → first x ∨ ∃ y, made y ∧ rank y < rank x ∧ step y x
  begun : ∀ x, first x → through q.word x
  retained : ∀ p y x, through p y → step y x → through p x
  noSelf : ∀ p, ¬ through p (q.b.essence p)
  witnessed : (∃ x, made x ∧ visible x) ∧ (∃ y, made y ∧ ¬ visible y)

variable (c : Craft q)

theorem original_agent (x : q.E) (made : c.made x) : c.through q.word x := by
  suffices aux : ∀ n y, c.rank y ≤ n → c.made y → c.through q.word y from
    aux (c.rank x) x (Nat.le_refl _) made
  intro n
  induction n with
  | zero =>
    intro y small h
    rcases c.stages y h with early | ⟨z,_,lt,_⟩
    · exact c.begun y early
    · omega
  | succ n ih =>
    intro y small h
    rcases c.stages y h with early | ⟨z,hz,lt,step⟩
    · exact c.begun y early
    · exact c.retained _ _ _ (ih z (by omega) hz) step

/-- Topic 10. Includes secondary products of arbitrary finite rank. -/
theorem article10 : ∀ x, c.made x → c.through q.jesus x := by
  rw [← q.identities.1]
  exact original_agent c

/-- Topic 09. Begotten and not made. Here 'made' is a predicate on
the essence, not on the assumed human nature of the incarnate Son. -/
theorem article09 :
    q.divine.role q.jesus = .begotten ∧ ¬ c.made (q.b.essence q.jesus) :=
  ⟨(article05 q).2.1,fun h => c.noSelf _ (article10 c _ h)⟩

/-- Topic 04. Common source strictly prior to both ranges, not a vacuous
universal about two possibly empty lists. -/
theorem article04 :
    (∀ x, c.made x → q.b.order.before q.root x ∧ q.root ≠ x) ∧
    (∃ x, c.visible x ∧ c.made x ∧ c.through q.jesus x) ∧
    (∃ x, ¬ c.visible x ∧ c.made x ∧ c.through q.jesus x) := by
  obtain ⟨⟨x,hx,v⟩,y,hy,w⟩ := c.witnessed
  refine ⟨?_,⟨x,v,hx,article10 c _ hx⟩,y,w,hy,article10 c _ hy⟩
  intro z hz
  refine ⟨q.source_of_all z,fun eq => (article09 c).2 ?_⟩
  rw [q.same_bearer,eq]
  exact hz

structure Prayer (q : World) where
  address : q.I → q.P
  initial : q.I
  passes : q.I → q.I → Prop
  taught : q.divine.role (address initial) = .unoriginate
  received : ∀ i, Walk passes initial i
  kept : ∀ i j, passes i j → address i = address j

/-- Topic 02. 'Our' can be propagated through the transmission of a
prayer. Identifying the initial addressee is an explicit scriptural input. -/
theorem article02 (p : Prayer q) :
    (∀ i, p.address i = q.father) ∧ ExactlyOne (fun x => ∀ i, p.address i = x) := by
  have first : p.address p.initial = q.father :=
    q.role_unique (p.taught.trans q.identities.2.1.symm)
  have same (i) : p.address i = q.father :=
    Walk.transport (P := fun j => p.address j = q.father) (p.received i) first
      (fun x y hx edge => (p.kept x y edge).symm.trans hx)
  exact ⟨same,q.father,same,fun _ h => (h p.initial).symm.trans first⟩

/-- One interpretation tests every topic of the first two sections.
Visibility need not be shared, nor does a necessary ground force a
particular observation function. -/
noncomputable def prayerSample : Prayer sample where
  address _ := .unoriginate
  initial := false
  passes _ _ := True
  taught := sample.identities.2.1
  received _ := .step .stay trivial
  kept _ _ _ := rfl

noncomputable def powersSample (clear : Bool) : PowersOf sample where
  Observation := Bool
  Outcome := Bool
  see (e : Nat) (w : Bool) := if e = 0 then w else false
  offer (e : Nat) _ (x : Bool) := e = 0 ∨ x = false
  image _ (w : Bool) := if clear then w else false

theorem powersComparison (clear : Bool) : Comparison (powersSample clear) := by
  apply (article03 _).mpr
  constructor
  · apply (all_answers_iff _).mpr
    intro x y same
    exact same
  · rintro _ _ _ ⟨x,_,h⟩
    exact ⟨x,Or.inl rfl,h⟩

theorem image_test : FaithfulImage (powersSample true) ∧
    ¬ AllQuestions ((powersSample false).image sample.jesus) := by
  refine ⟨fun _ _ h => h,fun h => ?_⟩
  have wrong : (false : Bool) = true := (all_answers_iff _).mp h false true rfl
  contradiction

noncomputable def priorSample : Prior sample where
  before (w : Bool) := w = false
  present _ _ := True
  byNature _ _ _ := trivial
  glory (w : Bool) x y := w = false ∧ x = sample.father ∧ y = sample.word
  shown := ⟨false,rfl,rfl,rfl,rfl⟩

noncomputable def craftSample : Craft sample where
  made (x : Nat) := 0 < x
  visible (x : Nat) := x % 2 = 1
  first (x : Nat) := x = 1
  rank x := x
  step (x y : Nat) := x + 1 = y
  through (p : Profile) (x : Nat) := p = .begotten ∧ 0 < x
  stages := by
    intro x pos
    change Nat at x
    change 0 < x at pos
    by_cases e : x = 1
    · exact Or.inl e
    · exact Or.inr ⟨x-1,by omega,by change x-1 < x; omega,by omega⟩
  begun _ e := ⟨rfl,e.symm ▸ Nat.zero_lt_succ 0⟩
  retained := by
    intro _ y x h eq
    exact ⟨h.1,eq ▸ Nat.zero_lt_succ _⟩
  noSelf _ h := Nat.lt_irrefl 0 h.2
  witnessed := ⟨⟨(1 : Nat),by decide,rfl⟩,(2 : Nat),by decide,by decide⟩

end Logos.Articles
