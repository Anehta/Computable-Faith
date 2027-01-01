import Basis.Migrate101
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open JointWitness (base)
open Variant

def costs (k : Key) := ∃ w, ¬w.a.Full ∧ ∀ j, j ≠ k → check w j

abbrev links (z t : Position) (o m : Position → Prop) : Setting :=
  {base with a := {base.a with
    spirit := z
    helper := t
    origin := fun p q => p = F ∧ o q
    mission := fun p q => p = J ∧ m q
    source := fun _ => t
    dwells := fun _ _ => True
    revives := fun _ _ _ => True
    moved := fun _ _ => True
    behind := fun _ _ => True } }

theorem localLinks (z t o m) (j) (x : j = Key.relations → J ≠ z)
    (y : j = Key.sourceSpirit → F ≠ z) (a1 : j = Key.notOwnSource → ¬o F)
    (a2 : j = Key.notOwnSender → ¬m J) (a3 : j = Key.sourceHelp → o t)
    (a4 : j = Key.sendHelp → m t) (q : j = Key.justOne → ∀ x y, o x → o y → x = y) : check (links z t o m) j := by
  have h := every j
  by_cases a : j = .meet
  · subst j
    intro q i
    apply (show Source.four base from h) q
    cases i with
    | actual t => exact @Source.Test.actual base.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns base.a x y
    | offers x y => exact @Source.Test.offers base.a x y
  by_cases b : j = .chainText
  · subst j
    exact Transport.change (show Transport.record base from h) (fun _ _ e => ⟨e.1,fun _ _ => trivial⟩)
  by_cases r : j = .justOne
  · subst j; exact fun _ _ p e => q rfl _ _ p.2 e.2
  by_cases g : j = .praise
  · subst j; exact fun _ _ _ => .inr rfl
  cases j <;> rename_i w <;> cases w <;> first
    | exact h
    | contradiction
    | exact x rfl
    | exact y rfl
    | exact ⟨rfl,a3 rfl⟩
    | exact ⟨rfl,a4 rfl⟩
    | exact fun f => a1 rfl f.2
    | exact fun f => a2 rfl f.2
    | rfl
    | exact True.intro
    | exact fun _ _ => True.intro
    | exact fun _ _ _ => True.intro
    | exact fun _ _ _ _ => True.intro
    | exact fun _ _ _ _ _ => True.intro

theorem lostLinks (k : Key) (z t o m) (u : ¬(links z t o m).a.Full)
    (x : k ≠ Key.relations → J ≠ z) (y : k ≠ Key.sourceSpirit → F ≠ z)
    (a1 : k ≠ Key.notOwnSource → ¬o F) (a2 : k ≠ Key.notOwnSender → ¬m J)
    (a3 : k ≠ Key.sourceHelp → o t) (a4 : k ≠ Key.sendHelp → m t) (r : ∀ x y, o x → o y → x = y) : costs k := by
  refine ⟨_,u,fun j d => localLinks _ _ _ _ j ?_ ?_ ?_ ?_ ?_ ?_ (fun _ => r)⟩
  · rintro rfl; exact x (Ne.symm d)
  · rintro rfl; exact y (Ne.symm d)
  · rintro rfl; exact a1 (Ne.symm d)
  · rintro rfl; exact a2 (Ne.symm d)
  · rintro rfl; exact a3 (Ne.symm d)
  · rintro rfl; exact a4 (Ne.symm d)

theorem sourceVsHelp : costs .notOwnSource := by
  apply lostLinks _ S F (· = F) (· = F) (fun b => (by decide : F ≠ S) (b .t24).1) <;> first | decide | exact fun _ _ a b => a.trans b.symm | exact fun _ _ a => a.elim

theorem senderVsHelp : costs .notOwnSender := by
  apply lostLinks _ S J (· = J) (· = J) (fun b => (by decide : J ≠ S) (b .t24).1) <;> first | decide | exact fun _ _ a b => a.trans b.symm | exact fun _ _ a => a.elim

theorem sonVsSpirit : costs .relations := by
  apply lostLinks _ J S (· = S) (· = S) (fun b => (b .t08).1.2.2 rfl) <;> first | decide | exact fun _ _ a b => a.trans b.symm | exact fun _ _ a => a.elim

theorem fatherVsSpirit : costs .sourceSpirit := by
  apply lostLinks _ F S (· = S) (· = S) (fun b => (b .t08).1.2.1 rfl) <;> first | decide | exact fun _ _ a b => a.trans b.symm | exact fun _ _ a => a.elim

theorem sourceOfHelp : costs .sourceHelp := by
  apply lostLinks _ S S (fun _ => False) (· = S) (fun b => (b .t24).2.1.2) <;> first | decide | exact fun _ _ a b => a.trans b.symm | exact fun _ _ a => a.elim

theorem senderOfHelp : costs .sendHelp := by
  apply lostLinks _ S S (· = S) (fun _ => False) (fun b => (b .t24).2.2.1.2) <;> first | decide | exact fun _ _ a b => a.trans b.symm | exact fun _ _ a => a.elim

theorem missedOrigin : ∃ w, accept w menu ∧ ¬asks w .justOne := by
  refine ⟨links S S (· ≠ F) (· = S),?_,?_⟩
  · intro j e
    apply localLinks <;> try exact fun _ => by decide
    rintro rfl; exact absurd e (by decide)
  · intro e
    exact (by decide : J ≠ S) (e J S ⟨rfl,by decide⟩ ⟨rfl,by decide⟩)

end Basis.Role
