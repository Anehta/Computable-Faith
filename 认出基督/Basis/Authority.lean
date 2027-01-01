import Basis.References

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

/- A single hypothesis language. The sender tests and the appointment
record can each be partly available. We must check combinations,
rather than assume the two ways do not interact. -/
noncomputable section
variable (v : Venue) (r : Seal.Written) (s : Seal.Choice) (t : Plan)
def common := Seal.heard v r ∧ ∀ i, required i → s i
def sufficient := common v r s ∧ ((s .honest ∧ s .recognize) ∨ ∀ i, t i)
def data (c : Seal.Case) (a : Register (Jordan.C c.1)) := Seal.evidence v r s c ∧
  ∀ j, t j → test a c.1.a.r c.1.a.h.christ j

theorem unavoidable (d : sufficient v r s t)
    (c : Seal.Case) (a) (u : data v r s t c a) : Seal.holdsHere c := by
  obtain ⟨⟨b,g⟩,h⟩ := d
  have p : claims v c := ⟨fun i m _ => u.1.1 i m (b i m),fun i y => u.1.2 i (g i y)⟩
  rcases h with ⟨z,w⟩|h
  · exact Seal.sender _ (seals v c p).2 (u.1.2 .honest z) (u.1.2 .recognize w)
  exact christ v c a p (fun j _ => u.2 _ (h j))

theorem amount : Seal.complete v r s ↔ common v r s ∧ s .honest ∧ s .recognize := by
  constructor
  · rintro ⟨b,h⟩
    exact ⟨⟨b,fun i _ => h _ ((Seal.size v).2.2.1 i)⟩,h _ (by decide),h _ (by decide)⟩
  rintro ⟨⟨b,k⟩,a,e⟩
  refine ⟨b,fun i _ => ?_⟩
  by_cases l : i = .honest
  · exact l.symm ▸ a
  by_cases y : i = .recognize
  · exact y.symm ▸ e
  exact k _ ⟨l,y⟩

theorem filing (p) (h : Seal.filed v r s p) : p = son ∧ common v r s := by
  have e := Seal.only v r s p h
  subst p
  obtain ⟨d,a,b,g,k⟩ := h
  obtain ⟨u,z⟩ := (Seal.atTime _ _).mp a
  refine ⟨rfl,(Seal.spoken _ _).mp g,?_⟩
  intro i w
  have f := ((by decide : ∀ x ∈ Seal.stages, x ∈ Seal.act ∨ x ∈ Seal.scope ∨
     x = Seal.Part.fidelity ∨ x = .honest ∨ x = .recognize) i ((Seal.size v).2.2.1 i))
  rcases f with l|l|l|l|l
  · exact Seal.head v s d i l
  · simp [Seal.scope] at l
    rcases l with rfl|rfl|rfl <;> assumption
  · exact l.symm ▸ k
  · exact (w.1 l).elim
  · exact (w.2 l).elim

abbrev files := {Seal.records v r s with office := fun y => y = son}
abbrev person (q : Prop) : Inquiry :=
  ⟨Bethlehem.bld (marked q) (files v r s),Samples.scene (Seal.paper v r)⟩
abbrev world (q : Prop) : Seal.Case := ⟨person v r s q, Seal.model v s⟩

theorem uniform (a) (h : issued (files v r s) a) :
    a = (Kind.finalKing,son) ∧ common v r s := by
  obtain ⟨n,i,u,k,e⟩ := h
  change Option (Claim X) at i
  cases i with
  | none => exact (u rfl).elim
  | some b =>
    change b = a at e
    subst a
    rcases k with ⟨c,_⟩|⟨m,p⟩
    · exact (n (congrArg Prod.fst c)).elim
    obtain ⟨g,l⟩ := filing _ _ _ _ p
    exact ⟨Prod.ext m g,l⟩

variable (q : Prop)
theorem agrees (h : Seal.complete v r s → q) :
    Seal.evidence v r s (world v r s q) ∧ (Seal.holdsHere (world v r s q) ↔ q) ∧
      Independence.history (person v r s q) := by
  have d : look (person v r s q) = Seal.paper v r :=
    Samples.allSteps _ _ (fun g => (Seal.absent _ _ g).elim)
  refine ⟨⟨fun i m f => Eq.mpr (congrFun d i) ⟨m,f⟩,?_⟩,
    ⟨fun g => (g.resolve_left (by decide : son ≠ past)).2,fun g => .inr ⟨rfl,g⟩⟩,
    ⟨Bethlehem.all31 _ _,fun _ _ u => Option.some.inj u,Rooted.anchor,Role.every⟩⟩
  intro i f
  have p := Seal.matchOffice _ _ _ _ h i f
  cases i <;> try exact p
  intro a z n
  refine .inr ⟨f,z,?_⟩
  rintro ⟨e,g⟩
  apply n
  rcases a with ⟨k,y⟩
  change k = Kind.finalKing at e
  subst k
  exact .inr ⟨g.1,h g.2⟩

theorem applyTest (a : (∀ i, t i) → q) (i) (u : t i) :
    test (register t) (files v r s) (marked q) i := by
  have g := verifies t v q a i u
  cases i <;> try exact g
  exact fun x m => ⟨true,⟨u,.inl rfl⟩,(earlierRecord t).trans (uniform _ _ _ _ m).1.symm⟩

abbrev blank : Register X := register (fun _ => False)
theorem noop (d : ¬common v r s) (i) : test blank (files v r s) (marked q) i := by
  cases i with
  | onFile => exact fun a h => (d (uniform _ _ _ a h).2).elim
  | source => exact fun _ a => a.1.elim
  | earlier | samePerson | samePost => exact fun _ _ h => h.1.1.elim
  | authority | performance => exact fun _ h => h.1.1.elim
  | effect => exact fun _ h _ => h.1.1.1.elim

end

end Basis.Deed
