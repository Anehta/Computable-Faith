import Basis.SimeonRows
namespace Basis.Simeon
open LastDay Named
open Appointment (Fact seven nine tests)
set_option maxHeartbeats 5700000
set_option maxRecDepth 6400

open Canon.Existence

theorem missing (i) : admissible (fun j => j ≠ i) :=
  fun h g => h (by rw [←g];decide)

theorem exactPrice (xs) : Canon.Enough answers goal xs ↔ list ⊆ xs := by
  constructor
  · intro g i _
    apply Classical.byContradiction
    intro n
    obtain ⟨w,h,e⟩ := (spectrum (fun j => j ≠ i) False).mpr
      ⟨missing i,fun s => s i rfl⟩
    exact e.mp (g w (by rw [h];exact fun j m c => n (c ▸ m)))
  · exact fun u w h => (all w (fun i => h i (u (inventory.2.2 _)))).1

theorem predicts (xs) : Canon.Enough answers result xs ↔ list ⊆ xs :=
  ⟨fun g => (exactPrice xs).mp (fun w h => ((g w h).1 _).mpr rfl),
   fun u w h => (all w (fun i => h i (u (inventory.2.2 _)))).2⟩

theorem count :
    Canon.Enough (law answers) (actual result) (includeA0 list) ∧
    (includeA0 list).length = 12 ∧
    ∀ xs, Canon.Enough (law answers) (actual goal) xs → 12 ≤ xs.length := by
  refine ⟨(normal _ _ _).mpr ((predicts _).mpr (fun _ t => t)),rfl,?_⟩
  exact (minimum ((exactPrice list).mpr (fun _ t => t))
    (fun _ h => (Canon.compare inventory.2.1 ((exactPrice _).mp h)).1)).2.2

theorem rows : 3 * 2 ^ first.length = 1536 ∧ 2 * (3 * 2 ^ first.length) - 1 = 3071 :=
  ⟨rfl,rfl⟩

/-- The comparison also holds when two other people are seen by
the witness. No argument that the witness only ever saw Jesus. -/
def crowd (w : HearingRecord) := ∃ x y, x ≠ y ∧ x ≠ who w ∧ y ≠ who w ∧ met w x ∧ met w y

open Appointment (son past out)
noncomputable section
def initial : Fact → Prop := fun j => j ≠ .promise
abbrev sample (q r : Prop) : HearingRecord :=
  ⟨(Appointment.trial initial q).hearing, some 2,fun x t => t = 1 ∧ (x ≠ son ∨ r)⟩

theorem cases4 (q r : Prop) :
    ∃ w, given w ∧ dies w ∧ crowd w ∧ (goal w ↔ q) ∧ (prediction w ↔ r) ∧
      (assurance w ↔ q ∧ r) := by
  let w := sample q r
  have g : given w := by
    have s := Appointment.response initial q (fun u => (u .promise rfl).elim)
    intro i m
    obtain ⟨k,h,rfl⟩ := List.mem_map.mp m
    have obs : Appointment.tells (Appointment.trial initial q) k := by
      rw [s]
      exact fun e => (by decide : Fact.promise ∉ nine) (e ▸ h)
    cases k <;> first | exact obs | exact absurd h (by decide)
  have d : dies w := ⟨2,rfl⟩
  have c : crowd w :=
    ⟨past,out,(by decide : past ≠ out),(by decide : past ≠ son),(by decide : out ≠ son),
     ⟨2,1,rfl,by decide,rfl,.inl (by decide : past ≠ son)⟩,
      2,1,rfl,by decide,rfl,.inl (by decide : out ≠ son)⟩
  have a : goal w ↔ q := Appointment.positive _ _
  have b : prediction w ↔ r := by
    constructor
    · rintro ⟨_,_,_,_,_,h⟩
      exact h.resolve_left (fun u => u rfl)
    · exact fun p => ⟨2,1,rfl,by decide,rfl,.inr p⟩
  exact ⟨w,g,d,c,a,b,(exact _ g d).trans (and_congr a b)⟩

theorem original (w : HearingRecord) (a : ∀ i, answers w i)
    (I : Type) (scope : I → Prop)
    (judges aim right : w.hearing.body.story.world.b.X → I → Prop)
    (lord : w.hearing.body.story.world.b.X → Prop) (assents : I → Prop) :
    let c := court w.hearing I scope judges aim right lord assents
    c.christ c.jesus ∧ (∀ x, c.christ x → x = c.jesus) :=
  ⟨(all w a).1,fun x => ((all w a).2.1 x).mp⟩

end
end Basis.Simeon
