import Outputs144
/-! An explicit single world for the zero baseline. Two individuals
are marked welcomed to prevent vacuous truth in every new universal
assertion. In another world all the old tests pass and all eight new
answers still fail together. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Zero
open Outputs (questions result)
noncomputable section
abbrev blank (s : Scene) : Record s where
  rests _ := False
  covenant _ := False
  call _ := False
  written _ := False
  attends _ _ := False
  changed _ _ := False
  clothed _ _ := False
  belongs _ := False
  adopted _ := False
  heir _ := False
  pleads _ := False
  condemned _ := True
  serves _ _ := False
  loves _ _ _ := False

theorem lost (s : Scene) (i j) (n : i ≠ j) (u : received s i) (v : received s j) (q) :
    ¬answer s (blank s) q := by
  intro h
  cases q with
  | credentials => exact ((h (name s)).mpr rfl).1
  | meeting => exact (h.2 i u).1
  | renewal => exact (h i u).1
  | lasting => exact h i u _ (Nat.le_refl _)
  | family => exact (h i (.inr u)).1
  | judgement => exact (h i (.inr u)).1
  | service => exact h i u _ (Nat.le_refl _)
  | charity => exact (h i j n u v _ (Nat.le_refl _)).1

theorem allEightAbsent : ∃ m : Model, (∀ j, pay m (old j)) ∧
    (∀ q, ¬answer m.s m.r q) := by
  obtain ⟨i,j,n,u,v,_⟩ := Trials.twoPeople.2
  exact ⟨⟨Outputs.whole,blank _⟩,Trials.good none,lost _ i j n u v⟩

open Canon.Free.Construct
open Conclusions
namespace Counter
abbrev worldData : Data := {sample Bare.blank with
  welcomed := fun _ => True
  appears := fun _ _ => False
  coming := 2 }

theorem noneOf31 (i) : ¬worldData.goal i := by
  have h : ¬(sample Bare.blank).goal i := by
    rw [Construct.right _ (by exact ⟨fun p _ => p,fun p _ _ => p⟩)]
    exact id
  cases i <;> first
    | exact h
    | exact fun a => a.2.2.2
    | exact fun a => a.2.2.elim (fun _ r => r _ (Nat.le_refl _))

abbrev counterSetting : Setting := {Separate.record .christ with a := worldData}
abbrev counterThrone : Seven.World where
  b := {
    v := counterSetting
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
  world := counterThrone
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

theorem prior (i) (g : i ≠ Claim.welcome) : ¬holds scene i := by
  cases i with
  | original j => exact noneOf31 j
  | christ => exact fun h => (h J).mpr rfl
  | seen => rintro ⟨_,_,_,_,g⟩; exact g
  | voice => rintro ⟨_,g,_⟩; exact g
  | priest => rintro ⟨t,g⟩; exact g t (Nat.le_refl _)
  | king =>
    rintro ⟨t,g⟩
    have a : Fusion.roll counterThrone.b counterThrone.song t = some J := g t (Nat.le_refl _)
    rw [Fusion.roll,if_neg (by decide : (false : Bool) ≠ true)] at a
    contradiction
  | lord => exact id
  | authority => exact fun h => h true (.inl rfl)
  | past => exact (by decide : ¬3 ≤ 2)
  | future => exact (by decide : ¬2 < 2)
  | opening => rintro ⟨⟨_,g,_⟩,_⟩; exact g
  | appears => exact id
  | finalOne => rintro ⟨_,⟨_,_,_,_,g,_⟩,_⟩; exact g
  | welcome => exact (g rfl).elim

end Counter
abbrev example0 : Model := ⟨Counter.scene,blank _⟩
theorem zero (q) (t : q ∈ questions) : ¬result example0 q := by
  rcases q with i|i
  · apply Counter.prior i
    rintro rfl
    have q : Claim.welcome ∈ Conclusions.consequences := by
      rcases List.mem_append.mp t with h|h
      · obtain ⟨x,p,e⟩ := List.mem_map.mp h
        exact (show x = Claim.welcome from Sum.inl.inj e) ▸ p
      obtain ⟨x,_,e⟩ := List.mem_map.mp h
      contradiction
    exact (by decide : Claim.welcome ∉ Conclusions.consequences) q
  exact lost Counter.scene true false (by decide : true ≠ false) trivial trivial i

theorem simultaneous : ∃ w : Frame Model, A0 w ∧
    ∀ q ∈ questions, ¬actual (fun m => result m q) w :=
  ⟨point example0,⟨()⟩,fun q t ⟨_,g⟩ => zero q t g⟩

theorem noConclusion (q) (t : q ∈ questions) :
    ¬sufficient (fun m => result m q) [none] := by
  obtain ⟨w,n,r⟩ := simultaneous
  intro h
  apply r q t
  apply h w
  intro i m
  obtain rfl := List.mem_singleton.mp m
  exact n

end
end Zero
end Basis.Inventory.Edition
