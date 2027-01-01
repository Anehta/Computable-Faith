import Basis.PublicChoice

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

open Classical
noncomputable section
open Seal (Written heard)
abbrev Selection := Rule → Prop

def ready (v) (r : Written) (s : Selection) := heard v r ∧ ∀ i, s i

variable (v : Venue) (r : Written) (s : Selection) (q : Prop)
abbrev report := Seal.inquiry v r (fun _ => False) q
abbrev declarations := spoken (report v r False) v
abbrev truth := trueOf (named (report v r q)) (report v r q).d
abbrev sample : Forum Bool Topic where
  Signal := Bool
  point := false
  channel i := if s .access then i else false
  elsewhere _ _ := True
  facts _ _ := s .choice ∧ s .concern
  free _ := False
  prefer _ := False

abbrev p := policy (sample s) (declarations v r)
abbrev valAt := real (sample s) (truth v r q)
def allowed (a) := a = p v r s ∨
    (s .edit ∧ optionSet (p v r s) (port (sample s)) a)
def preferred (a) := s .concern ∧
    ∃ m : Prop, (ready v r s → m) ∧ better (p v r s) (valAt v r s m) a

abbrev form : Forum Bool Topic :=
  {sample s with free := allowed v r s, prefer := preferred v r s}

theorem matching : (named (report v r q) ↔ q) ∧
    (said (report v r q) v ↔ heard v r) ∧
    (∀ k ∈ history v, look (report v r q) k ↔ r k) := by
  refine ⟨⟨And.right,fun a => ⟨rfl,a⟩⟩,Seal.spoken v r,?_⟩
  intro k m
  rw [report,Seal.transfer]
  exact ⟨And.right,fun t => ⟨m,t⟩⟩

theorem ordinary (a : heard v r → q) (k) (u : declarations v r k) : truth v r q k := by
  cases k with
  | messiah => exact (matching v r q).1.mpr (a ((Seal.spoken v r).mp u))
  | ordinary => exact (by decide : Topic.ordinary ≠ Topic.rival)
  | witness => exact (by decide : Topic.witness ≠ Topic.rival)
  | rival => exact u.2.2.elim

theorem defended (h : ready v r s → q) (d : s .choice) (n : s .concern) :
    efficient (p v r s) (allowed v r s) (valAt v r s q) := by
  intro u a g
  rcases a with eq|⟨e,c⟩
  · obtain ⟨_,_,i,x,_,z⟩ := g
    exact z (eq.symm ▸ x)
  by_cases t : s .access
  · have all : heard v r → q := by
      intro b
      refine h ⟨b,?_⟩
      intro k; cases k <;> assumption
    obtain ⟨_,_,⟨i,k⟩,x,y,_⟩ := g
    cases i with
    | false =>
      exact y ((meaning _ _ k).mpr (ordinary _ _ _ all _ ((yes _ _ k).mp x)))
    | true =>
      apply y
      simp [valAt,real,sample,d,n]
  have y : efficient (p v r s) (optionSet (p v r s) (port (sample s))) (valAt v r s q) := by
    apply (compatible _ _ _).mpr
    rintro ⟨i,k⟩ _
    refine ⟨(true,k),?_,?_,?_⟩ <;> simp [port,sample,p,policy,real,valAt,d,n,t]
  exact y u c g

theorem checks (a : ready v r s → q) (i) (h : s i) :
    dispute (report v r q) v (form v r s) i := by
  cases i with
  | access =>
    intro u z g
    change (if s .access then u else false) = (if s .access then z else false) at g
    rw [if_pos h,if_pos h] at g
    exact congrArg _ g
  | edit => exact fun k => .inr ⟨h,.inr ⟨k,rfl⟩⟩
  | concern => exact fun _ b => ⟨h,q,a,b⟩
  | choice =>
    rintro u b ⟨n,m,g,h1⟩
    exact defended v r s m g h n u b h1

end
end Basis.Correction
