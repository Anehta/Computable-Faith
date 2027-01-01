import Outputs144
/-! A simultaneous countermodel for each of the ten common record
entries in the two arguments for the title. In the test model the
occupant after the relevant date is not the person named Jesus. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace CoreTests
open Variant
def keys : List Key := [.namesake,.childWord,.report,.bodily,.permanent,
  .ascentRecord,.honor,.installation,.afterThird,.succession]

variable (z : Key)
abbrev who := if z = .namesake ∨ z = .childWord then F else J
abbrev start := if z = .afterThird then 3 else 6
abbrev placed := z ≠ .ascentRecord ∧ z ≠ .honor ∧ z ≠ .installation
abbrev days (p : Position) (t : Nat) :=
  p = who z ∧ z ≠ .report ∧ z ≠ .bodily ∧ 5 ≤ t ∧ (z ≠ .permanent ∨ t = 5)

abbrev v : Setting := {base with
  testimony := fun p t => z ≠ .report ∧ p = who z ∧ t = 5
  a := {base.a with
    jesus := who z
    named := fun _ => if z = .childWord then some F else some J
    mission := fun p q => p = who z ∧ q = S
    who := fun _ => some (who z)
    heals := fun _ _ => True
    livesAs := fun p n t => n = true ∨ days z p t
    ascent := start z
    ascends := fun p _ => p = J ∧ z ≠ .ascentRecord
    seat := fun p _ => p = J ∧ z ≠ .ascentRecord ∧ z ≠ .honor
    throne := fun t => if t = start z ∧ placed z then some J else some S
    judges := fun _ _ => True
    appears := fun _ _ => True }}

theorem other : who z ≠ S := by unfold who; split <;> decide

theorem lapse (m : z ∈ keys) (n : z ≠ Key.succession) (a : placed z) :
    ¬days z J (start z+1) := by
  simp only [keys,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals first | exact (n rfl).elim | exact ((by decide : ¬placed _) a).elim | decide

theorem retained (m : z ∈ keys) (i) (d : z ≠ i) : Role.check (v z) i := by
  have g := Role.every i
  by_cases u : i = .meet
  · subst i
    intro q r
    apply (show Source.four base from g) q
    cases r with
    | actual a => exact @Source.Test.actual base.a a
    | positive _ l => exact .positive _ l
    | discerns x y => exact @Source.Test.discerns base.a x y
    | offers x y => exact @Source.Test.offers base.a x y
  by_cases a1 : i = .namesake
  · subst i; change (if z = Key.childWord then some F else some J) = some (who z)
    by_cases c : z = Key.childWord <;> simp [who,c,d]
  by_cases a2 : i = .childWord
  · subst i; exact if_neg d
  by_cases a3 : i = .notOwnSender
  · subst i; exact fun e => other z e.2
  by_cases a4 : i = .relations
  · subst i; exact other z
  by_cases a5 : i = .sendHelp
  · subst i; exact ⟨rfl,rfl⟩
  by_cases a6 : i = .prisoner
  · subst i; exact rfl
  by_cases a7 : i = .sameVictim
  · subst i; exact fun _ _ _ => rfl
  by_cases a8 : i = .trulyDead
  · subst i; exact fun _ _ _ p => (by decide : ¬5 ≤ 3) ((p.resolve_left Bool.false_ne_true).2.2.2.1)
  by_cases a9 : i = .benefit
  · subst i; exact fun _ _ _ _ _ _ => trivial
  by_cases b1 : i = .report
  · subst i; exact ⟨5,(by decide : 3 < 5),Nat.le_refl _,d,rfl,rfl⟩
  by_cases b2 : i = .bodily
  · subst i; exact fun _ _ e => .inr ⟨e.2.1,e.1,d,Nat.le_of_eq e.2.2.symm,.inr e.2.2⟩
  by_cases b3 : i = .restDay
  · subst i; exact fun p => (by decide : ¬5 ≤ 4) ((p.resolve_left Bool.false_ne_true).2.2.2.1)
  by_cases b4 : i = .resurrection
  · subst i; exact fun _ _ _ => trivial
  by_cases b5 : i = .divineLife
  · subst i; exact fun _ _ _ => .inl rfl
  by_cases b6 : i = .permanent
  · subst i
    intro _ _ p
    have w := p.resolve_left Bool.false_ne_true
    exact .inr ⟨rfl,w.2.1,w.2.2.1,Nat.le.step w.2.2.2.1,.inl d⟩
  by_cases c1 : i = .ascentRecord
  · subst i; exact ⟨rfl,d⟩
  by_cases c2 : i = .honor
  · subst i; exact fun h => ⟨h.1,h.2,d⟩
  by_cases c3 : i = .installation
  · subst i
    intro h
    have a : placed z := ⟨h.2.1,h.2.2,d⟩
    exact (if_pos (And.intro rfl a)).trans (congrArg some h.1.symm)
  by_cases c4 : i = .returnPledge
  · subst i; exact fun _ => trivial
  by_cases c5 : i = .arrive
  · subst i; change start z ≤ 9; unfold start; split <;> decide
  by_cases c6 : i = .jurisdiction
  · subst i; exact fun _ _ _ _ => trivial
  by_cases c7 : i = .afterThird
  · subst i; change 5 ≤ start z; rw [start,if_neg d]; decide
  by_cases c8 : i = .succession
  · subst i
    intro p t l e a
    have r : days z p (t+1) := a.resolve_left Bool.false_ne_true
    change (if t = start z ∧ placed z then some J else some S) = some p at e
    split at e
    · rename_i ok
      obtain rfl := Option.some.inj e
      rw [ok.1] at r
      exact (lapse z m d ok.2 r).elim
    have eq : S = p := Option.some.inj e
    exact (other z (r.1.symm.trans eq.symm)).elim
  by_cases c9 : i = .praise
  · subst i; exact fun _ _ _ => .inr rfl
  cases i <;> rename_i b <;> cases b <;> first | exact g | contradiction

theorem occupied : ∀ t, start z + 1 ≤ t → (v z).a.throne t = some S :=
  by
    intro t l
    change (if t = start z ∧ placed z then some J else some S) = some S
    exact if_neg (fun q => Nat.ne_of_lt (show start z < t from l) q.1.symm)

end CoreTests
end Basis.Inventory.Edition
