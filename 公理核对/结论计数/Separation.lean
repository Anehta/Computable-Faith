import Consequences

/-! These examples test implication between outputs only. They are
deliberately not subject to the 122 premises. -/
namespace Basis.Inventory.Conclusions.Separate
open Canon.Free Canon.Free.Construct JointWitness
open Waiting (Scene)
open Hope Hope.History
open Claim
set_option maxHeartbeats 26000000
set_option maxRecDepth 18000
noncomputable section

variable (z : Claim)

def marking : Sheet := fun i => z ≠ .original i

theorem coherent (m : z ∈ basis) : Coherent (marking z) := by
  have r := ((inBasis _).mp m).2
  exact ⟨fun _ _ e => r (e ▸ (by decide : Claim.original .t05 ∈ redundant)),
    fun _ _ _ e => r (e ▸ (by decide : Claim.original .t09 ∈ redundant))⟩

abbrev test : Data := { sample (marking z) with
  lord := fun p => (p = J ∧ z ≠ .lord) ∨ (p ≠ J ∧ marking z .t22)
  welcomed := fun _ => z ≠ .welcome
  alive := fun _ _ => True
  tears := fun _ _ => ¬marking z .t31 }

theorem original22 : (test z).goal .t22 ↔ marking z .t22 := by
  have ne := wind_ne (marking z)
  constructor
  · intro a
    exact (a.2.1.resolve_left (fun t => ne t.1)).2
  · intro p
    refine ⟨.inr ⟨ne,p⟩,.inr ⟨ne,p⟩,ne,?_⟩
    rintro ⟨x,_,u⟩
    have f : (F : Pos) = x := u F (.inr ⟨(by decide : F ≠ J),p⟩)
    have t : (some true : Pos) = x := u (some true) (.inr ⟨(by decide : (some true : Pos) ≠ J),p⟩)
    exact (by decide : F ≠ (some true : Pos)) (f.trans t.symm)

theorem original31 : (test z).goal .t31 ↔ marking z .t31 := by
  constructor
  · intro h e
    have m : z ≠ .welcome := e ▸ (by decide : Claim.original .t31 ≠ Claim.welcome)
    exact (h.2.1 true m 5 (Nat.le_refl _)).2.2.1 (fun k => k e)
  · intro g
    exact ⟨(by decide : 4 ≤ 5),fun _ _ _ _ => ⟨trivial,trivial,fun n => n g,fun n => n⟩,
      false,fun _ _ => trivial⟩

theorem old (m : z ∈ basis) (i : Item) : (test z).goal i ↔ z ≠ .original i := by
  have a : (sample (marking z)).goal i ↔ marking z i := by
    rw [Construct.right _ (coherent z m)]
  cases i <;> first | exact a | exact original22 z | exact original31 z

abbrev record : Setting where
  a := test z
  depth _ := 0
  hand _ _ := False
  copy _ _ := False
  travel _ _ := False
  field := ()
  testimony _ _ := False

abbrev setting : Seven.World where
  b := {
    v := record z
    R := Bool
    X := Pos
    candidate := J
    m := fun _ => true
    person := id
    other := fun _ _ => if z = .king then none else some J
    authority := fun _ _ => z ≠ .authority
    reply := fun _ => False }
  david := false
  song := false

abbrev book : Threefold.Record where
  world := setting z
  Service := Unit
  mission := ()
  empowered _ _ := z ≠ .voice
  mandated _ _ := True
  delivered _ _ := True
  priest _ _ := z ≠ .priest

abbrev witness : Simeon.HearingRecord :=
  ⟨⟨⟨book z,fun _ _ => False,fun _ => False⟩,fun p => p = J ∧ z ≠ .christ⟩,
    some 2,fun _ _ => z ≠ .seen⟩

def now : Nat := if z = .past then 2 else if z = .future then 4 else 3

abbrev dates : Extra (test z) where
  today := now z
  plan _ _ := False
  earnest _ _ := False
  settled _ _ _ := False
  land _ _ := True
  personal _ _ t := 4 ≤ t ∧ (z = .opening → 5 ≤ t)

abbrev exampleFor : Scene := ⟨witness z,dates z⟩

theorem time : (holds (exampleFor z) .past ↔ z ≠ .past) ∧
    (holds (exampleFor z) .future ↔ z ≠ .future) ∧ now z < 5 := by
  change (3 ≤ now z ↔ _) ∧ (now z < 4 ↔ _) ∧ _
  by_cases d : z = .past
  · subst z
    decide
  by_cases f : z = .future
  · subst z
    decide
  simp [now,d,f]

theorem firstDay : holds (exampleFor z) .opening ↔ z ≠ .opening := by
  constructor
  · intro h e
    obtain ⟨_,_,k,_⟩ := h.1
    exact (by decide : ¬5 ≤ 4) (k.2 e)
  · intro e
    refine ⟨⟨true,trivial,⟨Nat.le_refl _,fun q => (e q).elim⟩,?_⟩,?_⟩
    · exact fun _ _ => ⟨trivial,fun ⟨_,a⟩ => a⟩
    · rintro _ ⟨_,_,t,_⟩
      exact t.1

theorem uniqueOne : holds (exampleFor z) .finalOne := by
  refine ⟨J,⟨fun _ => ⟨rfl,trivial⟩,5,(time z).2.2,?_,?_⟩,?_⟩
  · exact true
  · exact ⟨trivial,⟨by decide,fun _ => Nat.le_refl _⟩,fun _ _ => ⟨trivial,fun ⟨_,g⟩ => g⟩⟩
  · intro p h
    exact Option.some.inj (show some p = some J from (h.1 0).1)

theorem throne (t) :
    Fusion.roll (setting z).b (setting z).song t = (if z = .king then none else some J) := by
  rw [Fusion.roll,if_neg (by decide : (false : Bool) ≠ true)]

theorem each (m : z ∈ basis) (i : Claim) :
    holds (exampleFor z) i ↔ z ≠ i := by
  cases i with
  | original j => exact old z m j
  | christ => exact ⟨fun h => ((h J).mpr rfl).2,fun d _ => ⟨fun a => a.1,fun e => ⟨e,d⟩⟩⟩
  | seen => exact ⟨fun ⟨_,_,_,_,g⟩ => g,fun d => ⟨2,1,rfl,by decide,d⟩⟩
  | voice => exact ⟨fun ⟨_,g,_⟩ => g,fun d => ⟨(),d,trivial,trivial⟩⟩
  | priest => exact ⟨fun ⟨t,g⟩ => g t (Nat.le_refl _),fun d => ⟨0,fun _ _ => d⟩⟩
  | king =>
    constructor
    · rintro ⟨t,g⟩ d
      have a : Fusion.roll (setting z).b (setting z).song t = some J := g t (Nat.le_refl _)
      rw [throne,if_pos d] at a
      contradiction
    · intro d
      exact ⟨0,fun n _ => (throne z n).trans (if_neg d)⟩
  | lord => exact ⟨fun a => (a.resolve_right (fun q => q.1 rfl)).2,fun d => .inl ⟨rfl,d⟩⟩
  | authority => exact ⟨fun h => h true (.inl rfl),fun a _ _ => a⟩
  | past => exact (time z).1
  | future => exact (time z).2.1
  | opening => exact firstDay z
  | appears => exact ⟨fun _ => ((inBasis _).mp m).1,fun _ => trivial⟩
  | finalOne => exact ⟨fun _ e => ((inBasis _).mp m).2
      (e ▸ (by decide : Claim.finalOne ∈ redundant)),fun _ => uniqueOne z⟩
  | welcome => exact ⟨fun ⟨_,e⟩ => e,fun e => ⟨true,e⟩⟩

end
end Basis.Inventory.Conclusions.Separate
