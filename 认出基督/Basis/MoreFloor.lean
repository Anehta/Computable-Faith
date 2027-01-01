import Basis.OldFloor
namespace Basis.CompleteWork
open JointWitness
open Simeon (HearingRecord)
open Canon.Free Threefold
open Seven (World)
set_option maxHeartbeats 8000000
set_option maxRecDepth 9800

open Variant
open Appointment (son)

variable (i : Option Further)

abbrev stage : World where
  b := {
    v := base
    R := Bool
    m := fun _ => true
    X := Appointment.X
    person := some
    candidate := son
    other := fun _ _ => none
    authority := fun _ _ => i ≠ some .right
    reply := fun _ => False }
  david := true
  song := decide (i ≠ some .song)

abbrev story := match i with
  | some (.work j) => Supplement.omitted (stage i) j
  | _ => Supplement.everyone (stage i)

theorem world : (story i).world = stage i := by
  cases i with
  | none => rfl
  | some k => cases k <;> rfl

abbrev record (w : Threefold.Record) : HearingRecord :=
  ⟨⟨⟨w,fun _ _ => False,fun _ => False⟩,fun x => x = Threefold.jesus w⟩,some 2,fun _ _ => True⟩
abbrev file := record (story i)

theorem noMerging : distinct (file i) := by
  have x (w : Record) (g : w.world = stage i) : distinct (record w) := by
    change ∀ x y, w.world.b.person x = w.world.b.person y → x = y
    rw [g]
    exact fun _ _ => Option.some.inj
  exact x (story i) (world i)

theorem accepted (b : Bool) (j) : oldPay b (file i) j := by
  suffices f : ∀ w : Record, w.world = stage i → oldPay b (record w) j from f _ (world i)
  intro w e
  have a : extra (record w) .david := by
    change Seven.link w.world .oath
    rw [e]
    rfl
  have reg_eq : reg (record w) = base := by
    change w.world.b.v = base
    rw [e]
  have oldk (k) (h : j = .inl k) : oldPay b (record w) j := by
    subst j
    cases b
    · change CloseRead.check (reg (record w)) k
      rw [reg_eq]
      exact JointWitness.accepted k
    · change Plain.use (reg (record w)) k
      rw [reg_eq]
      exact All31.accepted k
  cases j with
  | inl k => exact oldk _ rfl
  | inr k =>
    suffices p : extra (record w) k by cases b <;> exact p
    have t : (reg (record w)).a.goal .t21 := by
      rw [reg_eq]
      exact (CloseRead.all base (fun x _ => JointWitness.accepted x)) .t21 (by decide)
    have l := (LastDay.steady _ _ (Appointment.throne w.world t a)).1
    cases k with
    | david => exact a
    | king =>
      intro x m
      exact (show x = Post.name w.world.b from m).symm ▸ l.1
    | later =>
      intro x m
      exact (show x = Post.name w.world.b from m).symm ▸ l.2
    | death => exact ⟨2,rfl⟩
    | assurance =>
      intro d u
      have q : 2 = d := Option.some.inj u
      subst d
      exact ⟨_,1,by decide,trivial,rfl⟩

theorem new (k) (m : i ≠ some k) : newPay (file i) k := by
  cases k with
  | song =>
    change Seven.link (story i).world .song
    rw [world]
    exact decide_eq_true m
  | right =>
    change Service.sacred (story i).world.b
    rw [world]
    exact fun _ _ _ _ => m
  | work k =>
    cases i with
    | none => exact Supplement.possible _ _
    | some j =>
      cases j with
      | work t => exact Supplement.left _ t k (by intro g;exact m (g ▸ rfl))
      | _ => exact Supplement.possible _ _

theorem fails (b k) : ¬goal b (file (some k)) := by
  intro g
  cases k with
  | work j => exact Supplement.lacks _ j g.2.1
  | right => exact g.2.2.2 i1 (.inr rfl) rfl
  | song =>
    obtain ⟨n,h⟩ := g.2.1.2.2
    have e := h n (Nat.le_refl _)
    change Fusion.roll (stage (some .song)).b false n = some son at e
    simp [Fusion.roll,stage] at e

end Basis.CompleteWork
