import Basis.ChoiceRecord

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

open Classical
open Seal (Written heard)
noncomputable section
variable (v : Venue) (r : Written) (s : Selection) (q : Prop)

def rulesHold (w : Inquiry) (f : Voice w) :=
  (∀ i ∈ history v, r i → look w i) ∧ (∀ k, s k → dispute w v f k)
def background (w : Inquiry) := ∃ d, Seal.common ⟨w,d⟩
def possible := ∃ w f, background w ∧ rulesHold v r s w f ∧ (named w ↔ q)

theorem observed (a : ready v r s → q) : rulesHold v r s (report v r q) (form v r s) :=
  ⟨fun i m => ((matching v r q).2.2 i m).mpr,checks v r s q a⟩

theorem lower : background (report v r q) :=
  ⟨_,Seal.oldGaps _ _ _ _⟩

theorem exact : possible v r s q ↔ (ready v r s → q) := by
  constructor
  · rintro ⟨w,f,⟨_,a⟩,⟨h,c⟩,e⟩ ⟨b,g⟩
    exact e.mp (fromAnswer w v f (a.1.1 .t07)
      (fun i m => h i m (b i m)) (fun i => c i (g i)))
  exact fun h => ⟨_,_,lower _ _ _,observed v r s q h,(matching v r q).1⟩

theorem same (h : ¬ready v r s) :
    ∃ w t, ∃ f : Voice w, ∃ g : Voice t,
      background w ∧ background t ∧ rulesHold v r s w f ∧ rulesHold v r s t g ∧
      w.a.h.body = t.a.h.body ∧ HEq w.a.r t.a.r ∧ HEq w.d t.d ∧
      HEq f g ∧ named w ∧ ¬named t :=
  ⟨report v r True,report v r False,form v r s,form v r s,
    lower _ _ _,lower _ _ _,observed _ _ _ _ (fun _ => trivial),observed _ _ _ _ h,
    rfl,HEq.rfl,HEq.rfl,HEq.rfl,⟨rfl,trivial⟩,And.right⟩

theorem borrow (P : (w : Inquiry) → Voice w → Prop) :
    (∀ w f, background w → rulesHold v r s w f →
      (named w → P w f) → named w) ↔ ready v r s := by
  constructor
  · intro u
    apply Classical.byContradiction
    intro n
    obtain ⟨_,t,_,g,_,a,_,r',_,_,_,_,_,k⟩ := same _ _ _ n
    exact k (u t g a r' (fun e => (k e).elim))
  rintro ⟨a,b⟩ w f ⟨_,c⟩ ⟨y,k⟩ _
  exact fromAnswer w v f (c.1.1 .t07) (fun i m => y i m (a i m)) (fun i => k i (b i))

def miss (i : Rule) : Selection := fun k => k ≠ i
def point : Bool × Topic := (true,.ordinary)

theorem held : p v r s point := by
  simp [p,sample,point,policy]
theorem lapse (b : ¬(s .choice ∧ s .concern)) :
    ¬valAt v r s q point := by
  simp [valAt,real,sample,point,b]

theorem failed (k) : ¬dispute (report v r q) v (form v r (miss k)) k := by
  intro h
  cases k with
  | access =>
    have u := h false true (by simp [form,sample,miss])
    exact Bool.false_ne_true u
  | edit =>
    have e := h (port (sample (miss .edit)) point)
    have d : withdraw (p v r (miss .edit)) (port (sample (miss .edit)))
        (port (sample (miss .edit)) point) = p v r (miss .edit) :=
      e.resolve_right (fun j => j.1 rfl)
    have w := held v r (miss .edit)
    exact (show withdraw (p v r (miss .edit)) (port (sample (miss .edit)))
      (port (sample (miss .edit)) point) point from d.symm ▸ w).2 rfl
  | concern =>
    have e := cut (p v r (miss .concern)) point _ (held _ _ _)
      (lapse v r (miss .concern) q (fun b => b.2 rfl))
    exact (h _ e).1 rfl
  | choice =>
    let u := miss .choice
    have e := cut (p v r u) point _ (held _ _ _) (lapse v r u q (fun b => b.1 rfl))
    have j : individual (p v r u) (port (sample u)) point := by
      rintro ⟨a,t⟩ _ d
      simp [port,sample,point,u,miss] at d
      exact Prod.ext d.1 d.2
    have o := (possibleEdit _ _ point (held v r u)).mpr j
    have t : ready v r u → q := fun a => (a.2 .choice rfl).elim
    exact h _ (.inr ⟨by unfold miss; decide,o⟩) ⟨by unfold miss; decide,q,t,e⟩

theorem twoAnswers (i) :
    ∃ w f, background w ∧ rulesHold v Seal.allR (miss i) w f ∧
      ¬dispute w v f i ∧ (named w ↔ q) :=
  ⟨_,_,lower _ _ _,observed _ _ _ _ (fun a => (a.2 i rfl).elim),failed _ _ _ i,(matching _ _ _).1⟩

end
end Basis.Correction
