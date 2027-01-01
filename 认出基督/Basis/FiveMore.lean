import Basis.Anchor88
namespace Basis.JointWitness
open Canon.Free Previous
open CloseRead (check)
set_option maxHeartbeats 9200000
set_option maxRecDepth 7200

open Variant
open Appointment (Fact X son past out peer)
open LastDay Seven
noncomputable section
open Classical

variable (u : Bonus → Prop) (q : Prop)

abbrev badge := Appointment.badge (baseInput u) q
def answer (i : Simeon.Query) := baseInput u (Simeon.index i)

abbrev file : Simeon.HearingRecord :=
  Simeon.code (answer u)
    ⟨⟨Supplement.everyone (scenario u q),fun _ _ => False,fun _ => False⟩,badge u q⟩

theorem king : royal (seat u q) (badge u q) ↔ u .king := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    exact excluded _ _ (g _ (.inr (.inr ⟨rfl,n⟩)))
  · rintro k x (⟨rfl,_⟩|⟨rfl,_⟩|⟨_,n⟩)
    · exact (steady _ _ (cutoff u q)).1.1
    · exact prior u q
    · exact (n k).elim

theorem later : continuing (seat u q) (badge u q) ↔ u .later := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    exact temporary _ _ (g _ (.inr (.inl ⟨rfl,n⟩)))
  · rintro k x (⟨rfl,_⟩|⟨_,n⟩|⟨rfl,_⟩)
    · exact (steady _ _ (cutoff u q)).1.2
    · exact (n k).elim
    · exact fun t h => (excluded u q ⟨t,h⟩).elim

def allowed := ¬u .death → u .assurance

theorem exactFile (d : allowed u) (p : (∀ i, u i) → q) : extra (file u q) = u := by
  funext i
  apply propext
  cases i with
  | david => exact decide_eq_true_iff
  | king => exact king u q
  | later => exact later u q
  | death => exact Simeon.dies_code _ _
  | assurance =>
    apply Simeon.assurance_code (answer u) (file u q).hearing d
    intro m a
    apply (Appointment.someName _ _).mpr
    intro c k l
    apply p
    intro j
    cases j with
    | david => exact (today u).mp c
    | king => exact k
    | later => exact l
    | death => exact m
    | assurance => exact a

theorem injective : distinct (file u q) := fun _ _ e => Option.some.inj e

theorem spectrum :
    (∃ w, reg w = base ∧ distinct w ∧ extra w = u ∧ (Simeon.goal w ↔ q)) ↔
      allowed u ∧ ((∀ i, u i) → q) := by
  constructor
  · rintro ⟨w,h,_,rfl,y⟩
    refine ⟨Simeon.vacant w,fun g => ?_⟩
    have f : fragment (reg w) := by rw [h]; exact CloseRead.all base (fun i _ => accepted i)
    exact y.mp (((force w f g).2.1 _).mpr rfl)
  · rintro ⟨a,d⟩
    exact ⟨_,rfl,injective u q,exactFile u q a d,Appointment.positive _ _⟩

theorem sharp (p : (Bonus → Prop) → Prop) (g : allowed u) (n : ¬∀ i, u i) :
    ¬∀ w, reg w = base → distinct w → extra w = u → (p (extra w) ↔ Simeon.goal w) := by
  obtain ⟨a,h,d,e,r⟩ := (spectrum u True).mpr ⟨g,fun _ => trivial⟩
  obtain ⟨b,l,t,m,k⟩ := (spectrum u False).mpr ⟨g,n⟩
  intro all
  have x := all a h d e
  have y := all b l t m
  rw [e] at x
  rw [m] at y
  exact k.mp (y.mp (x.mpr (r.mpr trivial)))

end
end Basis.JointWitness
