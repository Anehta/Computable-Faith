import Basis.Price101
import Basis.Trials

/-!
For the chosen 100 accompanying conditions, classify every possible
family of tests, including infinite tests. The result changes when the
restrictions on the other two representatives are weakened.
-/
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open JointWitness (base)
open Variant

open Trials (Family asksFor)

def detects (f : Family) :=
  ∀ i j k l, ∃ s, f s ∧ s i ∧ s j ∧ s k ∧ s l
def others (v : Setting) := ∀ k ∈ menu, k ≠ Key.supply → check v k
def trio : Family := fun s => ∃ i j k, ∀ t, s t ↔ t = i ∨ t = j ∨ t = k
def quartet : Family := fun s => ∃ i j k l, ∀ t, s t ↔ t = i ∨ t = j ∨ t = k ∨ t = l

theorem otherCount : (menu.filter (fun i => decide (i ≠ Key.supply))).length = 100 := rfl

theorem fourTest : detects quartet := by
  intro i j k l
  exact ⟨fun t => t = i ∨ t = j ∨ t = k ∨ t = l,⟨i,j,k,l,fun _ => Iff.rfl⟩,.inl rfl,
    .inr (.inl rfl),.inr (.inr (.inl rfl)),.inr (.inr (.inr rfl))⟩

theorem holds (f : Family) (d : detects f) (v) (h : others v) :
    asksFor f v ↔ v.a.goal .t14 := by
  constructor
  · intro e
    refine all v ?_ .t14
    intro a m
    by_cases eq : a = .supply
    · subst a
      intro i j k l
      obtain ⟨s,u,p,q,r,t⟩ := d i j k l
      obtain ⟨x,g⟩ := e _ u
      exact ⟨x,g _ p,g _ q,g _ r,g _ t⟩
    exact h _ m eq
  · exact fun b _ _ => ⟨_,fun _ _ => b.1 _⟩

def missing (i j k l : Nat) : Option Position → Nat
  | none => i
  | some none => j
  | some (some false) => k
  | some (some true) => l
abbrev gap (i j k l) := tasks J (fun p t => t ≠ missing i j k l p)

theorem holdsRest (i j k l) : others (gap i j k l) := by
  intro t g e
  exact tasksOK J (by decide) _ ⟨i,fun d => d rfl⟩
    (fun p _ => ⟨missing i j k l (some p),fun d => d rfl⟩) _
    (fun _ => rfl) (fun _ => rfl) (fun y => (e y).elim)
    (by rintro rfl; exact absurd g (by decide))

theorem unanswered (i j k l) : ¬∃ x, (gap i j k l).a.Universal x := by
  rintro ⟨x,h⟩
  exact (h (missing i j k l x)).1 rfl

theorem failed (i j k l) : ¬(gap i j k l).a.goal .t14 :=
  fun h => unanswered _ _ _ _ ⟨_,h.1⟩

theorem tryOthers (f : Family) (i j k l)
    (no : ¬∃ s, f s ∧ s i ∧ s j ∧ s k ∧ s l) : asksFor f (gap i j k l) := by
  intro s h
  by_cases a : s i
  · by_cases b : s j
    · by_cases c : s k
      · exact ⟨some S,fun _ m => ⟨fun e => no ⟨s,h,a,b,c,(show _ = l from e) ▸ m⟩,trivial⟩⟩
      · exact ⟨some J,fun _ m => ⟨fun e => c ((show _ = k from e) ▸ m),trivial⟩⟩
    · exact ⟨some F,fun _ m => ⟨fun e => b ((show _ = j from e) ▸ m),trivial⟩⟩
  · exact ⟨none,fun _ m => ⟨fun e => a ((show _ = i from e) ▸ m),trivial⟩⟩

theorem classification (f : Family) :
    (∀ v, others v → asksFor f v → v.a.Full) ↔ detects f := by
  constructor
  · intro h i j k l
    apply Classical.byContradiction
    intro n
    exact failed i j k l (h _ (holdsRest _ _ _ _) (tryOthers f i j k l n) .t14)
  · intro d v p h
    refine all v ?_
    intro a m
    by_cases t : a = .supply
    · subst a
      have b := ((holds f d v p).mp h).1
      exact fun i j k l => ⟨_,b i,b j,b k,b l⟩
    exact p a m t

theorem sharp : (∀ v, others v → asksFor quartet v → v.a.Full) ∧
    ∃ v, others v ∧ asksFor trio v ∧ ¬∃ x, v.a.Universal x := by
  refine ⟨(classification _).mpr fourTest,gap 0 1 2 3,holdsRest 0 1 2 3,tryOthers _ 0 1 2 3 ?_,unanswered 0 1 2 3⟩
  rintro ⟨s,⟨i,j,k,c⟩,a,b,d,e⟩
  have h0 := (c _).mp a
  have h1 := (c _).mp b
  have h2 := (c _).mp d
  have h3 := (c _).mp e
  omega

end Basis.Role
