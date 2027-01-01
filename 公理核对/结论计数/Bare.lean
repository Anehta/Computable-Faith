import Price

/-! A single nonempty interpretation falsifies all 44 entries. This
separates the bare existence hypothesis A0 from the theological premises.
The model is a logical test, not a historical claim. -/
namespace Basis.Inventory.Conclusions.Bare
open Canon.Free Canon.Free.Construct Canon.Existence
open Waiting (Scene pay)
open Hope Hope.History
set_option maxHeartbeats 18000000
set_option maxRecDepth 14000
noncomputable section

def blank : Sheet := fun _ => False
abbrev worldData : Data := {sample blank with
  welcomed := fun _ => False
  appears := fun _ _ => False
  coming := 2 }

theorem noneOf31 (i) : ¬worldData.goal i := by
  have h : ¬(sample blank).goal i := by
    rw [Construct.right _ (by exact ⟨fun p _ => p,fun p _ _ => p⟩)]
    exact id
  cases i <;> first
    | exact h
    | exact fun a => a.2.2.2
    | exact fun a => a.2.2.elim (fun _ r => r _ (Nat.le_refl _))

abbrev register : Setting := {Separate.record .christ with a := worldData}
abbrev throneRecord : Seven.World where
  b := {
    v := register
    R := Bool
    X := Pos
    candidate := J
    m := fun _ => true
    person := id
    other := fun _ _ => none
    authority := fun _ _ => False
    reply := fun _ => False }
  david := false
  song := false
abbrev speech : Threefold.Record where
  world := throneRecord
  Service := Unit
  mission := ()
  empowered _ _ := False
  mandated _ _ := False
  delivered _ _ := False
  priest _ _ := False
abbrev witness : Simeon.HearingRecord :=
  ⟨⟨⟨speech,fun _ _ => False,fun _ => False⟩,fun _ => False⟩,
    none,fun _ _ => False⟩
abbrev dates : Extra worldData where
  today := 2
  plan _ _ := False
  earnest _ _ := False
  settled _ _ _ := False
  land _ _ := False
  personal _ _ _ := False
abbrev scene : Scene := ⟨witness,dates⟩

theorem noClaim (i) : ¬holds scene i := by
  cases i with
  | original j => exact noneOf31 j
  | christ => exact fun h => (h J).mpr rfl
  | seen => rintro ⟨_,_,_,_,g⟩; exact g
  | voice => rintro ⟨_,g,_⟩; exact g
  | priest => rintro ⟨t,g⟩; exact g t (Nat.le_refl _)
  | king =>
    rintro ⟨t,g⟩
    have a : Fusion.roll throneRecord.b throneRecord.song t = some J := g t (Nat.le_refl _)
    rw [Fusion.roll,if_neg (by decide : (false : Bool) ≠ true)] at a
    contradiction
  | lord => exact id
  | authority => exact fun h => h true (.inl rfl)
  | past => exact (by decide : ¬3 ≤ 2)
  | future => exact (by decide : ¬2 < 2)
  | opening => rintro ⟨⟨_,g,_⟩,_⟩; exact g
  | appears => exact id
  | finalOne => rintro ⟨_,⟨_,_,_,_,g,_⟩,_⟩; exact g
  | welcome => rintro ⟨_,g⟩; exact g

theorem singleModel :
    ∃ w : Frame Scene, A0 w ∧ ∀ i, ¬actual (fun s => holds s i) w :=
  ⟨point scene,⟨()⟩,fun i ⟨_,a⟩ => noClaim i a⟩

theorem a0Only (i) :
    ¬Canon.Enough (law pay) (actual (fun s => holds s i)) [none] := by
  obtain ⟨w,t,n⟩ := singleModel
  intro g
  apply n i
  apply g w
  intro j m
  obtain rfl := List.mem_singleton.mp m
  exact t

end
end Basis.Inventory.Conclusions.Bare
