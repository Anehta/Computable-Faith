import Recognition144
/-! Exact incremental costs over the original 122. Each definition is
a list of earlier rule identifiers, not an additional rule. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

abbrev extraFacts (s : Scene) := extra s.w .david ∧ Role.check (reg s.w) .everyone

/-- These are hypotheses of a lemma. Their witnesses are constructed
from the old route below, even when the ordering of 'today' is omitted. -/
structure Background (s : Scene) : Prop where
  source : target s.w
  opening : (history s).opening (day s)
  approved : ∃ i, received s i

theorem priorData {s} (p : Scope.purpose true s) : Background s :=
  ⟨p.1.1,p.1.2.2.2.1,p.2 rfl⟩

attribute [local instance] memToken memTicket memOpt

namespace Detail
open Rule
def called := [summons,book,gather]
def bodies := called ++ [departed,living]
def safeBody := bodies ++ [clothing,Rule.keep]
def kin := [book,indwelling,lamb]
def work := safeBody ++ [lamb,adoption,inherit,worship,enduring]
def needs : Topic → List Rule
  | .credentials => [descent,covenant,Rule.title]
  | .meeting => called ++ [face,place]
  | .renewal => bodies ++ [passage]
  | .lasting => safeBody
  | .family => kin ++ [adoption,inherit]
  | .judgement => kin ++ [advocate,verdict]
  | .service => work
  | .charity => work ++ [love]

def meetOnly := called ++ [face]
def withOld (xs : List Rule) := (Scope.menu true).map old ++ xs.map add
def implies (q : Topic) (xs : List Rule) :=
  sufficient (fun m => answer m.s m.r q) (includeA0 (withOld xs))
abbrev reads (s : Scene) (r : Record s) (xs : List Rule) := ∀ i ∈ xs, test s r i
theorem parts (m : Model) (xs) : satisfies m (withOld xs) ↔
    Scope.paid m.s (Scope.menu true) ∧ reads m.s m.r xs := by
  constructor
  · intro a
    exact ⟨fun i j => a _ (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,j,rfl⟩))),
      fun i j => a _ (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨i,j,rfl⟩)))⟩
  rintro ⟨u,v⟩ i t
  rcases List.mem_append.mp t with p|p
  · obtain ⟨i,g,rfl⟩ := List.mem_map.mp p
    exact u i g
  obtain ⟨i,g,rfl⟩ := List.mem_map.mp p
  exact v i g

variable (s : Scene) (r : Record s) (w : Background s)
  (e : Role.check (reg s.w) .everyone)
theorem restrict {s : Scene} {r : Record s} {xs ys : List Rule}
    (g : reads s r xs) (u : ys ⊆ xs) : reads s r ys := fun _ m => g _ (u m)

include w in
theorem callAt (g : reads s r called) (i) (m : received s i) : r.attends i (day s) :=
  g .gather (by decide) i _ (g .book (by decide) i m) (g .summons (by decide) _ w.opening.1)

include w e in
theorem bodyAt (g : reads s r bodies) (i) (m : received s i) : r.changed i (day s) := by
  have a := callAt s r w (restrict g (by decide)) i m
  rcases e i with l|d
  · exact g .living (by decide) _ _ l a
  exact g .departed (by decide) _ _ d (((w.source.1.1 .t30).2 i d).2.2) a

include w e in
theorem keepAt (g : reads s r safeBody) : answer s r .lasting := by
  intro i m t l
  obtain ⟨_,_,_,a⟩ := w.opening.1
  induction l with
  | refl => exact g .clothing (by decide) _ _ (bodyAt s r w e (restrict g (by decide)) i m)
  | step u ih => exact g .keep (by decide) _ _ ih (a _ (Nat.le.step u)).2

theorem inFamily (g : reads s r kin) (i) (m : relevantPerson s i) : r.belongs i :=
  m.elim (g .indwelling (by decide) _) (fun a => g .lamb (by decide) _ (g .book (by decide) _ a))

include w e in
theorem act (g : reads s r work) : answer s r .service := by
  intro i m t l
  have u := g .lamb (by decide) _ (g .book (by decide) _ m)
  have a := g .adoption (by decide) _ u (w.source.1.1 .t24).2.2.1
  induction l with
  | refl =>
    exact g .worship (by decide) _ _ (g .inherit (by decide) _ a)
      (callAt s r w (restrict g (by decide)) _ m)
  | step p ih =>
    exact g .enduring (by decide) _ _ ih
      (keepAt s r w e (restrict g (by decide)) i m _ (Nat.le.step p))

include w e in
theorem upper (d : extra s.w .david) (q : Topic) (g : reads s r (needs q)) :
    answer s r q := by
  cases q with
  | credentials =>
    have u := w.source
    obtain ⟨t,v⟩ := Appointment.throne (Appointment.world s.w.hearing) (u.1.1 .t21) d
    have a : ministry s (name s) :=
      ⟨u.2.1.1,u.2.1.2.1,t,fun n l => (v n l _).mpr rfl⟩
    exact Recognition.credentials _ _ ⟨g .descent (by decide),g .covenant (by decide) _ a⟩
      (g .title (by decide)) u.1.2.1
  | meeting =>
    refine ⟨w.approved,?_⟩
    intro i m
    have a := callAt s r w (restrict g (by decide)) i m
    exact ⟨a,g .place (by decide) _ _ a,g .face (by decide) _ _ a⟩
  | renewal =>
    intro i m
    have a := bodyAt s r w e (restrict g (by decide)) i m
    refine ⟨a,?_⟩
    intro t l
    rcases Nat.le_total t (data s).beginning with u|u
    · exact g .passage (by decide) _ _ a _ l u
    exact ((w.source.1.1 .t31).2.1 i m t u).1
  | lasting => exact keepAt _ _ w e g
  | family =>
    intro i m
    have a := g .adoption (by decide) i (inFamily _ r (restrict g (by decide)) i m)
      (w.source.1.1 .t24).2.2.1
    exact ⟨a,g .inherit (by decide) i a⟩
  | judgement =>
    intro i m
    have a := g .advocate (by decide) i (inFamily _ r (restrict g (by decide)) i m)
      w.source.2.1.2.1
    have u := w.source.1.1
    obtain ⟨_,_,_,sin,_⟩ := u .t16
    exact ⟨a,g .verdict (by decide) i a ((u .t20).1 i) sin (u .t17).1⟩
  | service => exact act _ _ w e g
  | charity =>
    intro i j n u v t l
    have a := act s r w e (restrict g (by decide))
    exact ⟨g .love (by decide) _ _ _ n (a i u t l) (g .book (by decide) j v),
      g .love (by decide) _ _ _ (Ne.symm n) (a j v t l) (g .book (by decide) i u)⟩

theorem enough (q xs) (u : needs q ⊆ xs) : implies q xs := by
  apply (normal _ _ _).mpr
  intro m t
  obtain ⟨p,v⟩ := (parts _ _).mp t
  exact upper _ _ (priorData (Scope.high true _ p)) (Scope.basePaid p .everyone (by decide))
    (p (Scope.b .david) (by decide)) q (restrict v u)

end Detail
end Basis.Inventory.Edition
