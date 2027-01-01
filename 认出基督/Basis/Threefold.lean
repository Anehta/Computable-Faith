import Basis.DirectLife
import Basis.Triptych

/-!
A functional comparison with three offices. It is intentionally narrower
than a full catechetical definition. No anointing or total-messianic-role
predicate is imposed on the candidate. A service includes a message, a
commission and an occasion. Treating different passages as identifying
that service is a real interpretive commitment.
-/
namespace Basis.Threefold
open Seven Fusion Post Diagram
set_option maxHeartbeats 5000000

structure Record where
  world : World
  Service : Type
  mission : Service
  empowered : world.b.X → Service → Prop
  mandated : world.b.X → Service → Prop
  delivered : world.b.X → Service → Prop
  priest : world.b.X → Nat → Prop

structure Five where
  power : Bool
  order : Bool
  sent : Bool
  entry : Bool
  keep : Bool
  deriving DecidableEq, Repr

variable (w : Record)
abbrev jesus := name w.world.b
abbrev day := w.world.b.v.a.ascent
abbrev lives := w.world.b.v.a.lives w.world.b.v.a.jesus

def voice (x : w.world.b.X) := ∃ m, w.empowered x m ∧ w.mandated x m ∧ w.delivered x m
def office (x : w.world.b.X) := ∃ t, ∀ n, t ≤ n → w.priest x n
def king (x : w.world.b.X) := Chain.finalHolder (roll w.world.b) w.world.song x
def fits (x : w.world.b.X) := voice w x ∧ office w x ∧ king w x
def found := fits w (jesus w)
def stays := ∀ n, day w ≤ n → w.priest (jesus w) n → lives w (n+1) →
  w.priest (jesus w) (n+1)

variable (a : Days) (s o : Bool) (b : Five)
def five :=
  (w.empowered (jesus w) w.mission ↔ b.power) ∧
  (w.mandated (jesus w) w.mission ↔ b.order) ∧
  (w.delivered (jesus w) w.mission ↔ b.sent) ∧
  (w.priest (jesus w) (day w) ↔ b.entry) ∧
  (stays w ↔ b.keep)

def depicted := profile a s o w.world ∧ five w b

def preaching := b.power = true ∧ b.order = true ∧ b.sent = true
def uninterrupted := a.b = true ∧ a.d = true ∧ b.entry = true ∧ b.keep = true
def enthroned := a.complete ∧ s = true ∧ o = true
def all := preaching b ∧ uninterrupted a b ∧ enthroned a s o

theorem by_word (h : five w b) (p : preaching b) : voice w (jesus w) :=
  ⟨_,h.1.mpr p.1,h.2.1.mpr p.2.1,h.2.2.1.mpr p.2.2⟩

theorem by_life (h : five w b) (d : dated a w.world.b.v) (p : uninterrupted a b) :
    ∀ n, day w ≤ n → w.priest (jesus w) n := by
  have go : Short.undying w.world.b.v := d.2.2.1.mpr p.2.1
  have keep := h.2.2.2.2.mpr p.2.2.2
  intro n later
  have r : lives w n ∧ w.priest (jesus w) n := by
    induction later with
    | refl => exact ⟨d.2.1.mpr p.1,h.2.2.2.1.mpr p.2.2.1⟩
    | step t ih =>
      have k := go _ t ih.1
      exact ⟨k,keep _ t ih.2 k⟩
  exact r.2

theorem by_office (h : profile a s o w.world) (p : enthroned a s o) : king w (jesus w) :=
  ((independent a (king w (jesus w)) s o).mp ⟨w.world,h,Iff.rfl⟩) p.1 p.2.1 p.2.2

theorem sufficient (h : depicted w a s o b) (p : all a s o b) : found w :=
  ⟨by_word _ _ h.2 p.1,⟨_,by_life w a b h.2 h.1.1 p.2.1⟩,by_office _ _ _ _ h.1 p.2.2⟩

theorem unique (h : found w) : ∀ y, fits w y → y = jesus w :=
  fun _ k => Warrant.eventually_one k.2.2 h.2.2

theorem also (h : depicted w a s o b) (p : all a s o b) :
    Triptych.announced ∧ Triptych.priesthood ∧ Triptych.pattern ∧
      found w ∧ ∀ y, fits w y → y = jesus w :=
  ⟨Triptych.recorded.1,Triptych.recorded.2.1,Triptych.recorded.2.2,sufficient _ _ _ _ _ h p,
    unique _ (sufficient _ _ _ _ _ h p)⟩

end Basis.Threefold
