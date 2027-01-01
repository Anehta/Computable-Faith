import Logos.Union

/-!
Extend each eligible OLD valuation. We can keep even the ascension date
fixed while varying the coming, an extra relation of origin, and the
extent of the final welcome. The numbers on this clock are arbitrary.
-/
namespace Logos.Variants
open Logic Joint Articles Adaptation Extension Creed Requirements

variable {q : World} (r : Room q)

def sending (q : World) (extra : Prop) : Sending q where
  helper := q.spirit
  origin x y := (x = q.father ∨ (x = q.jesus ∧ extra)) ∧ y = q.spirit
  mission x y := x ≠ y
  fromFather := ⟨Or.inl rfl,rfl⟩
  bySon := (article08 q).1.2.2
  differentSource := by
    rintro x ⟨h,rfl⟩
    exact h.elim (Ne.symm q.apart.2.1) (fun e => (article08 q).1.2.2 e.1.symm)
  another := fun _ h => h rfl

def birth (q : World) (extra : Prop) : Nativity (sending q extra) :=
  ⟨Unit,Unit,(),fun _ => (),fun _ => some q.jesus,fun _ => q.spirit,
    fun _ => True,fun _ _ => True,(),(),rfl,rfl,trivial,trivial,Eq,fun _ _ h => h,.stay,rfl⟩

def promise (extra : Prop) : Promise (sending q extra) :=
  let p := hope r
  ⟨p.dwells,p.hasGuest,p.belongs,p.withChrist,p.pledged,p.share,p.revivesThrough,p.fulfill⟩

def oracle (extra : Prop) : Prophecy (sending q extra) :=
  let p := prophet r
  ⟨p.Text,p.prophet,p.first,p.last,p.copied,p.transmission,p.moved,p.speaks,p.behind,
   p.human,p.inspiration,p.credited,p.faithful⟩

def crown (d : Nat) : Accession (Adaptation.text q) :=
  {reign r true with
   coming := r.date + 1 + d
   later := by change r.date < r.date + 1 + d; omega
   appears := fun p t => p = q.jesus ∧ t = r.date + 1 + d
   announced := fun _ h => ⟨h.1,rfl⟩}

noncomputable def court (d : Nat) : Judgment (crown r d) (gathering r) :=
  ⟨fun _ => True,fun p _ => p = q.jesus,fun _ _ => trivial,
    fun _ _ => trivial,fun _ _ h _ _ => h.1⟩

def renewed (d : Nat) (guests : Prop) : Renewal (crown r d) where
  beginning := r.date + 1 + d
  future := Nat.le_refl _
  welcomed i := i = r.j ∨ guests
  home i _ := i = r.j ∨ guests
  old _ _ := False
  tears _ _ := False
  perishes _ _ := False
  alive i _ := i = r.j ∨ guests
  guests := ⟨r.j,Or.inl rfl⟩
  dwell := fun _ h => h
  stays := fun _ _ _ h => h
  passes := fun _ _ _ h => h
  grief := fun _ _ h => h
  death := fun _ _ h => h
  enter := fun _ h => h
  continuity := fun _ _ h _ => h

noncomputable def modelFrom (extra guests : Prop) (d : Nat) : Interpretation where
  q := q
  prayer := worshipper r
  ability := faculties r true true
  works := work r
  prior := before r
  charge := commission r
  sending := sending q extra
  birth := birth q extra
  account := Adaptation.text q
  servant := reading r
  days := dayBook q
  crown := crown r d
  summons := gathering r
  court := court r d
  lord := title q true
  promise := promise r extra
  honor := honoring q true
  oracle := oracle r extra
  assembly := members r
  outreach := Adaptation.sending r
  wash := receipt r
  future := renewed r d guests

theorem source (extra guests : Prop) (d : Nat) :
    AdditionalSource (modelFrom r extra guests d) ↔ extra := by
  constructor
  · intro h
    exact (h.1.resolve_left (Ne.symm (article08 q).1.1)).2
  · exact fun h => ⟨Or.inr ⟨rfl,h⟩,rfl⟩

theorem guest (extra guests : Prop) (d : Nat) :
    EveryoneWelcomed (modelFrom r extra guests d) ↔ guests :=
  ⟨fun h => (h r.i).resolve_left r.pair,fun h _ => Or.inr h⟩

variable {v : Meaning}

theorem laws (ok : Bench v) (yes : Risen v) (extra guests : Prop) (d : Nat) :
    Premises (modelFrom (supply yes) extra guests d) := by
  have p := base ok yes
  exact ⟨p.comp,p.faithful,p.observed,p.trusted,p.rest,p.byThen,p.tenure,p.title,p.sense,p.worship⟩

theorem freedom (good : Main v) (extra guests : Prop) (d : Nat) :
    ∃ m, m.q.v = v ∧ Target m ∧ Conforms m ∧
      (AdditionalSource m ↔ extra) ∧ (EveryoneWelcomed m ↔ guests) ∧
      m.crown.ascent = 5 ∧ m.crown.coming = 6 + d := by
  obtain ⟨ok,yes⟩ := reduces good
  have p := laws ok yes extra guests d
  exact ⟨_,rfl,sufficient _ (checked _ p),⟨p,good,together _ p⟩,source _ _ _ _,guest _ _ _ _,rfl,rfl⟩

end Logos.Variants
