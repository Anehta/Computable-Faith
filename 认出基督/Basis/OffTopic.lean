import Basis.ReportAudit

/-! Add any collection of disjoint source checks, including an
infinite one. Only the two general rules talk about the new portion.
This result does not cover evidence linked to the actual speaker,
referent or occurrence by a further constraint. -/
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

section
variable {Y Z : Type} (r : Report Y) (s : Report Z) (p : Y → Prop) (q : Z → Prop)

def plus {A B C : Type} (u : A → C) (v : B → C) : Sum A B → C
  | .inl a => u a
  | .inr b => v b

def left {A B : Type} (c : Claim A) : Claim (Sum A B) := (c.1,.inl c.2)
def right {A B : Type} (c : Claim B) : Claim (Sum A B) := (c.1,.inr c.2)

def join : Report (Sum Y Z) where
  Speech := Sum r.Speech s.Speech
  first := .inl r.first
  repeated := .inl r.repeated
  term := plus r.term s.term
  about := plus (fun a => .inl (r.about a)) (fun a => .inr (s.about a))
  found := .inl r.found
  eighth := .inl r.eighth
  meaning := plus r.meaning s.meaning
  heard := plus (fun a => left (r.heard a)) (fun a => right (s.heard a))
  entrusted := plus (fun a => left (r.entrusted a)) (fun a => right (s.entrusted a))
  occurs := plus r.occurs s.occurs
  commissioned := plus r.commissioned s.commissioned
  rejects a := plus (fun y => r.rejects (a.1,y)) (fun z => s.rejects (a.1,z)) a.2
  office := plus r.office s.office
  born := plus r.born s.born

theorem hearBoth : sincere (join r s) ↔ sincere r ∧ sincere s := by
  refine ⟨fun g => ⟨fun a => g (.inl a),fun b => g (.inr b)⟩,?_⟩
  rintro ⟨g,h⟩ (i|j)
  · exact g i
  exact h j

theorem reflectL (c : Claim Y) : actual (plus p q) (join r s) (left c) ↔ actual p r c := by
  rcases c with ⟨k,_⟩
  cases k <;> rfl

theorem reflectR (c : Claim Z) : actual (plus p q) (join r s) (right c) ↔ actual q s c := by
  rcases c with ⟨k,_⟩
  cases k <;> rfl

theorem seeBoth : clear (plus p q) (join r s) ↔ clear p r ∧ clear q s := by
  constructor
  · intro g
    exact ⟨fun c n => g (left c) (mt (reflectL _ _ _ _ _).mp n),
      fun c n => g (right c) (mt (reflectR _ _ _ _ _).mp n)⟩
  rintro ⟨g,h⟩ ⟨k,a|b⟩ n
  · exact g (k,a) (mt (reflectL r s p q _).mpr n)
  exact h (k,b) (mt (reflectR r s p q _).mpr n)

theorem reflect {A B : Type} (a b : Claim A) :
    left (B := B) a = left b ↔ a = b :=
  ⟨fun e => by
    have u := congrArg Prod.fst e
    have v := congrArg Prod.snd e
    exact Prod.ext u (Sum.inl.inj v),congrArg left⟩

theorem stable (hon : sincere s) (inf : clear q s) (x) (i) :
    test (.inl x) (plus p q) (join r s) i ↔ test x p r i := by
  cases i with
  | word => rfl
  | retold => exact ⟨Sum.inl.inj,congrArg Sum.inl⟩
  | pointing => exact ⟨Sum.inl.inj,congrArg Sum.inl⟩
  | child => exact ⟨Sum.inl.inj,congrArg Sum.inl⟩
  | naming => exact ⟨Sum.inl.inj,congrArg Sum.inl⟩
  | sense => rfl
  | event => rfl
  | commission => rfl
  | copy => exact reflect (B := Z) (writes r r.first) _
  | delivery => exact reflect (B := Z) (r.heard r.first) _
  | honest => exact (hearBoth r s).trans ⟨And.left,fun h => ⟨h,hon⟩⟩
  | knowledge => exact (seeBoth r s p q).trans ⟨And.left,fun h => ⟨h,inf⟩⟩

end

noncomputable section
open Classical
open JointWitness (base)
variable {Y : Type} (s : Report Y) (q : Y → Prop)

abbrev extendedWorld (Y : Type) : Seven.World where
  b := {
    v := base
    R := Bool
    m := fun _ => true
    X := Sum X Y
    person := fun p => .inl (some p)
    candidate := .inl son
    other := fun _ _ => none
    authority := fun _ _ => False
    reply := fun _ => False }
  david := true
  song := false

abbrev addChecks (r : Report X) (p : X → Prop) : Archive :=
  ⟨⟨(UseTogether.recordW (extendedWorld Y)).hearing.body,plus p q⟩,join r s⟩

theorem carry (hon : sincere s) (inf : clear q s) (k : Test) (v : Prop) :
    ∃ (r : Report X) (p : X → Prop), let w := addChecks s q r p
    (civil w).a.Full ∧ (named w ↔ v) ∧ ¬marked w k ∧ ∀ i, i ≠ k → marked w i := by
  have t (r : Report X) (p : X → Prop) (u : named (bld p r) ↔ v)
      (d : ¬marked (bld p r) k) (g : ∀ i, i ≠ k → marked (bld p r) i) :
      (civil (addChecks s q r p)).a.Full ∧ (named (addChecks s q r p) ↔ v) ∧
        ¬marked (addChecks s q r p) k ∧ ∀ i, i ≠ k → marked (addChecks s q r p) i :=
    ⟨all31 p r,u,mt (stable r s p q hon inf son k).mp d,fun i e =>
      (stable r s p q hon inf son i).mpr (g i e)⟩
  rcases List.mem_append.mp (shape.2.2.2.2 k) with e|e
  · obtain ⟨a,_,b,c⟩ := moveSource k e v
    exact ⟨_,_,t (exampleAt son (near v) son k) (near v) a b c⟩
  obtain ⟨a,_,b,c⟩ := movePerson k e v
  exact ⟨_,_,t (exampleAt son (far v) past k) (far v) a b c⟩

end
end Basis.Bethlehem
