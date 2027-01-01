import Results144
/-! Extending an arbitrary old record for the lower bound. We do not
assume that every 122-model satisfies the new conclusions unchanged.
Saturating the encounter relation preserves the old date of opening.
Enlarging the title field preserves the two necessary conditions on it.
The old positive witness for that name is recovered separately via B04. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

def safe (s : Scene) := ∀ i t, received s i → finalDay s t →
  ∀ u, t ≤ u → u ≤ (data s).beginning → (data s).alive i u

namespace Extend
variable (s : Scene)

abbrev crown (x : candidates s) := entitled s x ∨ ministry s x
abbrev expandedData (v : Setting) : Setting :=
  {v with a := {v.a with appears := fun p t => v.a.appears p t ∨ p ≠ v.a.jesus}}

abbrev copy : Simeon.HearingRecord :=
  let w := (story s).world
  let u := {w with b := {w.b with v := expandedData (reg s.w)}}
  let a := {story s with world := u}
  ⟨⟨⟨a,s.w.hearing.body.facts,s.w.hearing.body.usage⟩,crown s⟩,s.w.departure,s.w.saw⟩

abbrev attend (i : men s) (t : Nat) := received s i ∧ finalDay s t

abbrev addition : Extra (data s) := {s.x with
  land := fun i t => s.x.land i t ∨ attend s i t
  personal := fun p i t => s.x.personal p i t ∨ (p = (data s).jesus ∧ attend s i t)}

abbrev expand : Scene := ⟨copy s,addition s⟩

theorem appearance (t) :
    (data (expand s)).appears (data s).jesus t ↔ (data s).appears (data s).jesus t :=
  or_iff_left (fun e => e rfl)

theorem stable (t) : finalDay (expand s) t ↔ finalDay s t := by
  constructor
  · rintro ⟨i,l,p,a⟩
    rcases l with old|new
    · rcases p with oldP|newP
      · exact ⟨i,old,oldP,a⟩
      exact newP.2.2
    exact new.2
  · rintro ⟨i,l,p,a⟩
    exact ⟨i,.inl l,.inl p,a⟩

theorem opening (t) : (history (expand s)).opening t ↔ (history s).opening t := by
  constructor
  · rintro ⟨f,q⟩
    exact ⟨(stable s t).mp f,fun u g => q u ((stable s u).mpr g)⟩
  · rintro ⟨f,q⟩
    exact ⟨(stable s t).mpr f,fun u g => q u ((stable s u).mp g)⟩

theorem front (v : Setting) (i) (h : Role.check v i) :
    Role.check (expandedData v) i := by
  by_cases u : i = .meet
  · subst i
    intro q m
    apply (show Source.four v from h) q
    cases m with
    | actual a => exact @Source.Test.actual v.a a
    | positive _ l => exact .positive _ l
    | discerns x y => exact @Source.Test.discerns v.a x y
    | offers x y => exact @Source.Test.offers v.a x y
  by_cases v' : i = .returnPledge
  · subst i; exact fun a => .inl (h a)
  cases i <;> rename_i z <;> cases z <;> first | exact h | contradiction

theorem eligible (x : candidates s) (m : ministry s x) : LastDay.eligible (chair s) x := by
  obtain ⟨n,h⟩ := m.2.2
  apply (LastDay.criterion _ _).mpr
  exact fun t => ⟨n+t,by omega,h _ (by omega)⟩

theorem names (j) (h : extra s.w j) : extra (copy s) j := by
  cases j with
  | david => exact h
  | death => exact h
  | assurance =>
    intro d e
    obtain ⟨x,t,l,w,q⟩ := h d e
    exact ⟨x,t,l,w,.inl q⟩
  | king => exact fun x g => Or.elim g (h x) (fun p => (eligible s x p).1)
  | later => exact fun x g => Or.elim g (h x) (fun p => (eligible s x p).2)

theorem future (j) (h : Waiting.asks (reg s.w) s.x j) :
    Waiting.asks (reg (copy s)) (addition s) j := by
  cases j with
  | home => exact fun e i d u t l => .inl (h e i d u t l)
  | meeting =>
    intro p i d f g
    obtain ⟨t,l,m⟩ := h p i d f g
    exact ⟨t,l,.inl m⟩
  | date => exact fun t a => h t ((opening s t).mp a)
  | observation =>
    intro p t q
    by_cases e : p = (data s).jesus
    · subst p
      apply Or.inl
      obtain ⟨i,l,m⟩ := q
      rcases l with l|l
      · rcases m with m|m
        · exact h _ _ ⟨i,l,m⟩
        exact h _ _ ((history s).view m.2.2)
      exact h _ _ ((history s).view l.2)
    exact .inr e
  | _ => exact h

theorem preserves (j) (h : Waiting.pay s j) : Waiting.pay (expand s) j := by
  rcases j with ((k|b)|c)|f
  · exact front _ k h
  · exact names s b h
  · cases c with
    | work d => cases d <;> exact h
    | _ => exact h
  exact future s f h

/-- An interpretation witnessing relative satisfiability. Terms below
are free interpretations, not part of the syntax of the 22 tests. -/
abbrev generous : Record s where
  rests x := x = name s
  covenant x := ministry s x
  call t := finalDay s t
  written i := received s i
  attends i t := attend s i t
  changed i t := attend s i t
  clothed _ _ := True
  belongs _ := True
  adopted _ := True
  heir _ := True
  pleads _ := True
  condemned _ := False
  serves _ _ := True
  loves _ _ _ := True

abbrev exampleOf : Model := ⟨expand s,generous s⟩

theorem free (a : safe s) : allNew (expand s) (generous s) := by
  intro k
  cases k with
  | descent => rfl
  | covenant => exact fun _ => id
  | title => exact fun _ p => .inr p.2
  | summons => exact fun t => (stable s t).mp
  | book => exact fun _ => id
  | gather => exact fun _ _ a b => ⟨a,b⟩
  | face => exact fun _ _ g => .inr ⟨rfl,g⟩
  | place => exact fun _ _ g => .inr g
  | departed => exact fun _ _ _ _ => id
  | living => exact fun _ _ _ => id
  | passage => exact fun i t u => a i t u.1 u.2
  | verdict => exact fun _ _ _ _ _ => id
  | _ => simp [test,generous]

theorem backOriginal (i) : (data (expand s)).goal i → (data s).goal i := by
  cases i <;> try exact id
  case t19 => exact fun h => ⟨h.1,h.2.1,h.2.2.1,(appearance s _).mp h.2.2.2⟩

theorem backTitle (u : Simeon.assurance s.w) (n : Simeon.unique (copy s))
    (p : Simeon.prediction (copy s)) : Simeon.unique s.w := by
  obtain ⟨d,_,e,_⟩ := p
  obtain ⟨x,_,_,_,t⟩ := u d e
  have b : ∀ y, entitled s y → y = name s := fun y g => (n y).mp (.inl g)
  intro y
  refine ⟨b y,?_⟩
  intro a
  have eq : x = y := (b x t).trans a.symm
  exact eq ▸ t

theorem back (u : Simeon.assurance s.w)
    (h : Conclusions.agrees (expand s) Conclusions.consequences) :
    Conclusions.agrees s Conclusions.consequences := by
  have a (i) := backOriginal s i (h (.original i) ((Conclusions.inConsequences _).mpr
    (by simp [Conclusions.omitted])))
  have o : holds s .opening := (opening s _).mp (h .opening (by decide))
  intro i t
  have g := h i t
  cases i with
  | original j => exact a j
  | christ => exact backTitle s u g (h .seen (by decide))
  | opening => exact o
  | appears => exact (appearance s _).mp g
  | finalOne => exact Conclusions.oneAtEnd s (a .t14) (h .future (by decide)) o
  | _ => exact g

end Extend
end Basis.Inventory.Edition
