import Minimum
import Canon.Witnesses

/-!
An audit of the *output* in the 122-entry theorem, independent of
the minimisation problem for the inputs. Keep the 31 original questions
intact, split the offices and the five conjuncts of Waiting.returns.
-/
namespace Basis.Inventory.Conclusions
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene pay)
open Hope Hope.History
set_option maxHeartbeats 18000000
set_option maxRecDepth 12000

inductive Claim
  | original (i : Item)
  | christ | seen | voice | priest | king | lord | authority
  | past | future | opening | appears | finalOne | welcome
  deriving DecidableEq, Repr

def list : List Claim := items.map Claim.original ++
  [.christ,.seen,.voice,.priest,.king,.lord,.authority,
   .past,.future,.opening,.appears,.finalOne,.welcome]

def direct : List Claim := [.past,.welcome]
def omitted : List Claim := [.past,.welcome,.appears]
def consequences := list.filter (fun i => decide (i ∉ omitted))
def redundant : List Claim := [.original .t05,.original .t09,.finalOne]
def small := consequences.filter (fun i => decide (i ∉ redundant))
def basis := small ++ direct

theorem numbers : items.length = 31 ∧ list.length = 44 ∧ consequences.length = 41 ∧
    small.length = 38 ∧ basis.length = 40 ∧ list.Nodup ∧ consequences.Nodup ∧
    small.Nodup ∧ basis.Nodup := by
  exact ⟨rfl,rfl,rfl,rfl,rfl,by decide,by decide,by decide,by decide⟩

theorem inList (i : Claim) : i ∈ list := by
  cases i with
  | original j => cases j <;> decide
  | _ => decide

theorem inConsequences (i : Claim) : i ∈ consequences ↔ i ∉ omitted := by
  simp [consequences,inList]

theorem inSmall (i : Claim) : i ∈ small ↔ i ∈ consequences ∧ i ∉ redundant := by
  simp [small]

theorem inBasis (i : Claim) : i ∈ basis ↔ i ≠ .appears ∧ i ∉ redundant := by
  cases i with
  | original j => cases j <;> decide
  | _ => decide

abbrev data (s : Scene) := (reg s.w).a
abbrev story (s : Scene) := s.w.hearing.body.story
abbrev history (s : Scene) := applyTo (data s) s.x

def holds (s : Scene) : Claim → Prop
  | .original i => (data s).goal i
  | .christ => Simeon.unique s.w
  | .seen => Simeon.prediction s.w
  | .voice => Threefold.voice (story s) (Threefold.jesus (story s))
  | .priest => Threefold.office (story s) (Threefold.jesus (story s))
  | .king => Threefold.king (story s) (Threefold.jesus (story s))
  | .lord => (data s).lord (data s).jesus
  | .authority => Service.person (Appointment.world s.w.hearing).b
  | .past => (data s).ascent ≤ s.x.today
  | .future => s.x.today < (data s).coming
  | .opening => (history s).opening (data s).coming
  | .appears => (data s).appears (data s).jesus (data s).coming
  | .finalOne => Logos.ExactlyOne (fun p => (data s).Universal (some p) ∧
      ∃ t, s.x.today < t ∧ (history s).finalAt p t)
  | .welcome => ∃ i, (data s).welcomed i

def agrees (s : Scene) (xs : List Claim) := ∀ i ∈ xs, holds s i
abbrev inputs := includeA0 (Scope.menu true)

theorem unfoldTarget (s : Scene) : Scope.purpose true s ↔ agrees s list := by
  constructor
  · rintro ⟨⟨⟨⟨a,b,c⟩,⟨d,e,f⟩,g,h⟩,j,k,l,m,n⟩,v⟩ i _
    cases i with
    | original i => exact a i
    | christ => exact b
    | seen => exact c
    | voice => exact d
    | priest => exact e
    | king => exact f
    | lord => exact g
    | authority => exact h
    | past => exact j
    | future => exact k
    | opening => exact l
    | appears => exact m
    | finalOne => exact n
    | welcome => exact v rfl
  · intro a
    have q (i) := a i (inList i)
    exact ⟨⟨⟨⟨fun i => q (.original i),q .christ,q .seen⟩,
      ⟨q .voice,q .priest,q .king⟩,q .lord,q .authority⟩,q .past,q .future,q .opening,
      q .appears,q .finalOne⟩,fun _ => q .welcome⟩

theorem from122 : inputs.length = 122 ∧
    Canon.Enough (law pay) (actual (fun s => agrees s list)) inputs := by
  refine ⟨Scope.positive.2.1,fun w h => ?_⟩
  obtain ⟨z,p⟩ := Scope.positive.1 w h
  exact ⟨z,(unfoldTarget _).mp p⟩

theorem eachFrom122 (i : Claim) :
    Canon.Enough (law pay) (actual (fun s => holds s i)) inputs := by
  intro w h
  obtain ⟨z,p⟩ := from122.2 w h
  exact ⟨z,p i (inList i)⟩

theorem references (s : Scene) :
    (holds s .past ↔ pay s (Scope.f .past)) ∧
    (holds s .welcome ↔ pay s (Scope.k .received)) ∧
    (holds s (.original .t19) → holds s .appears) :=
  ⟨Iff.rfl,Iff.rfl,fun h => h.2.2.2⟩

theorem oneAtEnd (s : Scene) (m : holds s (.original .t14))
    (d : holds s .future) (v : holds s .opening) : holds s .finalOne := by
  refine ⟨(data s).jesus,⟨m.1,_,d,v.1⟩,?_⟩
  intro p t
  exact Option.some.inj (m.2.1 (some p) t.1)

theorem restore (s : Scene) (a : agrees s small) : agrees s consequences := by
  intro i j
  by_cases e : i ∈ redundant
  · simp only [redundant,List.mem_cons,List.not_mem_nil,or_false] at e
    rcases e with rfl | rfl | rfl
    · exact Canon.Free.fifth (data s) (a (.original .t06) (by decide)) (a (.original .t13) (by decide))
    · exact Canon.Free.ninth (data s) (a (.original .t04) (by decide))
        (.inr (a (.original .t08) (by decide))) (.inr (a (.original .t13) (by decide)))
    · exact oneAtEnd s (a (.original .t14) (by decide))
        (a .future (by decide)) (a .opening (by decide))
  exact a i ((inSmall _).mpr ⟨j,e⟩)

theorem rebuild (s : Scene) (a : agrees s basis) : agrees s list := by
  have b := restore s (fun _ m => a _ (List.mem_append.mpr (.inl m)))
  intro i _
  by_cases e : i ∈ omitted
  · simp only [omitted,List.mem_cons,List.not_mem_nil,or_false] at e
    rcases e with rfl | rfl | rfl
    · exact a .past (by decide)
    · exact a .welcome (by decide)
    · exact (references s).2.2 (b (.original .t19) (by decide))
  exact b i ((inConsequences _).mpr e)

/-- One consequence for every natural number, with different dates.
These are instances of T21, not additional topics. -/
theorem allDays (s : Scene) (h : Scope.paid s (Scope.menu true)) (n : Nat) :
    (data s).throne ((data s).ascent + n) = some (data s).jesus :=
  ((Scope.high true s h).1.1.1.1 .t21) _ (Nat.le_add_right _ _)

end Basis.Inventory.Conclusions
