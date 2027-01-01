import Basis.Supplement
import Basis.FolioCost

/-! Link the three functions to the earlier 31, the old 22 and the
literary version. The question of personal assent remains open. -/
namespace Basis.Supplement
open Seven Threefold
set_option maxHeartbeats 7000000
set_option maxRecDepth 7000

variable (r : Record)

noncomputable abbrev dossier : Warrant.Dossier :=
  {Fusion.record r.world.b with title := fits r}

noncomputable abbrev inquiry : Join.Inquiry :=
  {Fusion.test r.world.b with d := dossier r}

def complete (w : World × Unit) := Mixed.goal .eighteen w.1
def former (w : World × Unit) := Casebook.goal .lord .eighteen w.1
def bound (w : World × Unit) := Dues.pay w.1
def limited (w : World × Unit) := Casebook.pay w.1

theorem returns :
    wants complete (r,()) ↔ Join.result (inquiry r) := by
  constructor
  · rintro ⟨⟨f,⟨_,q⟩,d⟩,u⟩
    exact ⟨f,⟨u,q⟩,d⟩
  · rintro ⟨f,⟨u,q⟩,d⟩
    have h : found r := u
    exact ⟨⟨f,⟨h.2.2,q⟩,d⟩,h⟩

theorem from107 (v : Setting) (s : Plain.assumeAll v) : life v := by
  have h := Short.cheaper v (fun i m => s i ((Previous.entry _).mp m).1)
  exact ⟨h .report (by rw [Short.member]; decide) ((Short.enough v h .t19 (by decide)).1),
    h .permanent (by rw [Short.member]; decide)⟩

theorem completeCost : priced bound complete 116 (Mixed.bill .eighteen) := by
  apply price
  · rintro ⟨w,_⟩ h
    have e := (Dues.optimal .eighteen).1 w.world h
    refine ⟨e,e.2.1.1,from107 _ ?_⟩
    exact fun i a => h (.assumption i) (by simp [Mixed.bill,Mixed.take,Plain.mem,a])
  · refine ⟨(Casebook.embed Variant.good,()),?_⟩
    intro i
    cases i with
    | assumption j => exact Price113.already _ (Basis.Test.witness False) j
    | edge j =>
      cases j with
      | old k => cases k <;> rfl
      | _ => rfl
    | person => rfl
    | right => exact fun _ _ _ _ => trivial
  · exact fun xs ok => ((Dues.optimal _).2 xs (fun w => ok (w,()))).1

def main := Folio.body true ++ (Seven.first .eighteen).map Casebook.Fee.edge

theorem short : Canon.Enough Casebook.pay (Casebook.goal .lord .eighteen) main :=
  (Casebook.routes _ _ _).mpr ⟨_,Folio.selected true,_,first_in _,fun _ u => u⟩

theorem partialCost : priced limited former 100 main := by
  apply price
  · rintro ⟨w,_⟩ h
    have f := short w.world h
    have up : Nine.up w.world.b.v := f.2.1 .t19 (by decide) |>.1
    exact ⟨f,f.1,h (.assumption .report) (by decide) up,
      h (.assumption .permanent) (by decide)⟩
  · refine ⟨(Casebook.embed Variant.good,()),?_⟩
    intro i
    cases i with
    | assumption j => exact Casebook.allKeys j
    | edge j =>
      cases j with
      | old k => cases k <;> rfl
      | _ => rfl
    | person => rfl
    | point => exact ⟨rfl,rfl⟩
    | right => exact fun _ _ _ _ => trivial
  · exact fun xs ok => (Casebook.optimal .lord .eighteen).2.2 xs (fun w => ok (w,()))

theorem pageCost : priced Folio.pay (Folio.want true .eighteen) 91
    (Folio.take true .eighteen) := by
  apply price
  · rintro ⟨w,c⟩ h
    have f := (Folio.optimal true .eighteen).1 (w.world,c) h
    have up : Nine.up w.world.b.v := (f.2.1 .t19 (by decide)).1
    have u : Short.breath w.world.b.v := h (.key (.assumption .report)) (by decide)
      (by unfold Passion.external; decide)
    have k : Short.undying w.world.b.v := h (.key (.assumption .permanent)) (by decide)
      (by unfold Passion.external; decide)
    exact ⟨f,f.1,u up,k⟩
  · refine ⟨(Casebook.embed Variant.good,Passion.accepted),?_⟩
    intro i
    cases i with
    | key j => exact Folio.able _ _ Passion.base ⟨rfl,rfl⟩ j
    | loss => exact fun h => h.elim Bool.false_ne_true (fun v => v.2.2.1 rfl)
    | _ => rfl
  · exact (Folio.optimal _ _).2

end Basis.Supplement
