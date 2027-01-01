import Logos.Expression

/-!
Ten readings need something beyond the local two or three sentences.
Each premise below is an interpretation or a bridge. No declaration
extends the kernel's stock of logical principles. The final example
realizes all ten sets of assumptions in one object.
-/
namespace Logos.Bridges
open Origin Generation Communion

/-- C05. Read keeping as an entrusted duty imposed on an agent.
At least one available destructive action defeats the entrusted end. -/
structure Stewardship where
  Action : Type
  entrusted : Prop
  protects : Action → Prop
  destructive : Action → Prop
  permitted : Action → Prop
  receives : entrusted
  charge : ∀ i, entrusted → permitted i → protects i
  risk : ∃ i, destructive i ∧ ¬ protects i

def C05 (s : Stewardship) := ∀ i, s.destructive i → s.permitted i

theorem limits (s : Stewardship) : ¬ C05 s := by
  obtain ⟨i,h,wrong⟩ := s.risk
  exact fun any => wrong (s.charge i s.receives (any _ h))

/-- C08 and T01. The mathematical structure has no belief or agency
predicate. Intention is attributed to the creator by a further reading.
A personal name is matched to each of three generated terms. -/
structure OriginReading where
  E : Type
  P : Type
  W : Type
  b : Expression.Basis E P W
  creator : E
  voluntary : E → Prop
  intended : voluntary creator
  prior : ∀ e, b.order.before creator e

def C08 (o : OriginReading) := ∀ x, Root o.b.order x → o.voluntary x

theorem will (o : OriginReading) : C08 o := by
  intro x hx
  have eq : x = o.creator := o.b.order.anti (hx o.creator) (o.prior _)
  exact eq.symm ▸ o.intended

def T01 (o : OriginReading) :=
  let g := o.b.algebra
  Distinct g.seed (other g) (together g) ∧
  Covers g.seed (other g) (together g) ∧
  ∃ e, Root o.b.order e ∧ ∀ p, o.b.essence p = e

theorem naming (o : OriginReading) : T01 o :=
  ⟨three_witnesses o.b.laws o.b.moved,
   fun p => (normal_forms o.b.laws p).mp (o.b.generated p),
   o.b.essence o.b.algebra.seed, Expression.root o.b _,
   fun p => Expression.one_essence o.b p _⟩

/-- V09. The claim concerns an enforceable wage for deeds of the law,
not every theological use of 'merit' or the value of obeying. -/
structure Wage where
  earned : Prop
  byLaw : Prop
  due : Prop
  enforceable : earned → due
  payment : due → byLaw
  excluded : ¬ byLaw

def V09 (w : Wage) := w.earned

theorem wage (w : Wage) : ¬ V09 w :=
  fun h => w.excluded (w.payment (w.enforceable h))

/-- P10. This option reads both descriptions as morally relevant
states with respect to the same wrong. It does not date the books. -/
structure City where
  Setting : Type
  first : Setting
  second : Setting
  leftEvil : Setting → Prop
  continuing : Setting → Prop
  turned : leftEvil first
  persists : continuing second
  contrast : ∀ t, leftEvil t → ¬ continuing t

def P10 (c : City) := c.first = c.second

theorem circumstances (c : City) : ¬ P10 c :=
  fun h => c.contrast _ c.turned (h.symm ▸ c.persists)

/-- R07. The scope of 'in the tombs' and fulfilment of the promise
are additional bridges. An existential instance is never generalized. -/
structure Gathering where
  Person : Type
  dead : Person → Prop
  addressed : Person → Prop
  hears : Person → Prop
  emerges : Person → Prop
  raised : Person → Prop
  someDead : ∃ i, dead i
  scope : ∀ i, dead i → addressed i
  call : ∀ i, addressed i → hears i
  comes : ∀ i, hears i → emerges i
  meaning : ∀ i, dead i → emerges i → raised i

def R07 (g : Gathering) := ∀ i, g.dead i → g.raised i

theorem summons (g : Gathering) : R07 g :=
  fun i h => g.meaning i h (g.comes i (g.call i (g.scope i h)))

theorem not_empty (g : Gathering) : ∃ i, g.dead i ∧ g.raised i := by
  obtain ⟨i,h⟩ := g.someDead
  exact ⟨i,h,summons g i h⟩

theorem not_one_scope :
    ∃ d a : Bool → Prop, (∃ i, d i ∧ a i) ∧ ¬ (∀ i, d i → a i) :=
  ⟨fun _ => True,fun i => i = true,⟨true,trivial,rfl⟩,
    fun all => Bool.false_ne_true (all false trivial)⟩

/-- D04. This concerns the use of a word, not a denial of divine love. -/
structure Affections where
  Act : Type
  calledLove : Act → Prop
  divine : Act → Prop
  fromFather : Act → Prop
  worldly : Act → Prop
  anAct : ∃ a, calledLove a ∧ worldly a
  source : ∀ a, divine a → fromFather a
  distinction : ∀ a, worldly a → ¬ fromFather a

def D04 (l : Affections) := ∀ a, l.calledLove a → l.divine a

theorem word (l : Affections) : ¬ D04 l := by
  obtain ⟨a,h,world⟩ := l.anAct
  exact fun rule => l.distinction a world (l.source a (rule a h))

/-- L03. One act received and valued defeats a universal dismissal. -/
structure Service where
  Act : Type
  practical : Act → Prop
  toSmall : Act → Prop
  toLord : Act → Prop
  valuable : Act → Prop
  food : ∃ a, practical a ∧ toSmall a
  reckons : ∀ a, toSmall a → toLord a
  commends : ∀ a, toLord a → valuable a

def L03 (s : Service) := ∀ a, s.practical a → ¬ s.valuable a

theorem one_meal (s : Service) : ¬ L03 s := by
  obtain ⟨a,service,small⟩ := s.food
  exact fun none => none a service (s.commends a (s.reckons a small))

/-- A06. Reading the hardness as non-assent on precisely this question
is optional. Silence by itself has no implication in the proof. -/
structure Audience where
  Person : Type
  present : Person → Prop
  silent : Person → Prop
  hard : Person → Prop
  assents : Person → Prop
  silence : ∀ p, present p → silent p
  sameGroup : ∃ p, present p ∧ hard p
  reading : ∀ p, hard p → ¬ assents p

def A06 (a : Audience) := ∀ p, a.present p → a.assents p

theorem no_unanimity (a : Audience) : ¬ A06 a := by
  obtain ⟨p,inGroup,h⟩ := a.sameGroup
  exact fun yes => a.reading p h (yes p inGroup)

/-- A18. For a single named woman common to the accounts, assume
that the later report concerns this same matter. No long ending is used. -/
structure Message where
  Person : Type
  leaves : Nat
  tellsAt : Nat
  fromTomb : Person → Prop
  reports : Person → Nat → Prop
  silent : ∀ p, fromTomb p → ¬ reports p leaves
  common : ∃ p, fromTomb p ∧ reports p tellsAt
  order : leaves ≤ tellsAt

def A18 (m : Message) := ∀ p, m.fromTomb p → ∀ t, m.leaves < t → ¬ m.reports p t

theorem later (m : Message) : m.leaves < m.tellsAt ∧ ¬ A18 m := by
  obtain ⟨p,was,said⟩ := m.common
  have earlier := Nat.lt_of_le_of_ne m.order (fun e => m.silent p was (e.symm ▸ said))
  exact ⟨earlier,fun never => never p was _ earlier said⟩

structure Collection where
  garden : Stewardship
  origin : OriginReading
  work : Wage
  city : City
  gathering : Gathering
  love : Affections
  service : Service
  crowd : Audience
  message : Message

def sample : Collection where
  garden := ⟨Bool,True,(· = true),(· = false),(· = true),trivial,fun _ _ h => h,
    false,rfl,by decide⟩
  origin := ⟨Nat,Profile,Bool,Expression.exampleBasis,0,(· = 0),rfl,Nat.zero_le⟩
  work := ⟨False,False,False,id,id,id⟩
  city := ⟨Bool,true,false,(· = true),(· = false),rfl,rfl,
    fun _ a b => Bool.false_ne_true (b.symm.trans a)⟩
  gathering := ⟨Bool,fun _ => True,fun _ => True,fun _ => True,fun _ => True,fun _ => True,
    ⟨true,trivial⟩,fun _ => id,fun _ => id,fun _ => id,fun _ _ => id⟩
  love := ⟨Bool,fun _ => True,(· = true),(· = true),(· = false),⟨false,trivial,rfl⟩,
    fun _ => id,fun _ a b => Bool.false_ne_true (a.symm.trans b)⟩
  service := ⟨Bool,fun _ => True,(· = true),(· = true),(· = true),
    ⟨true,trivial,rfl⟩,fun _ => id,fun _ => id⟩
  crowd := ⟨Bool,fun _ => True,fun _ => True,(· = false),(· = true),
    fun _ => id,⟨false,trivial,rfl⟩,fun _ a b => Bool.false_ne_true (a.symm.trans b)⟩
  message := ⟨Bool,0,1,fun _ => True,fun _ t => t = 1,fun _ _ => Nat.zero_ne_one,
    ⟨true,trivial,rfl⟩,by decide⟩

theorem realized : Nonempty Collection := ⟨sample⟩

end Logos.Bridges
