import Eidos.Names
import Eidos.Before

/-! Connecting finite observations to the abstract problem of naming the
second of three positions once the first is anchored. No role names in Eidos. -/
namespace Eidos.Identify
open Pairing Names Step Trace Again Restoration Size Window Evidence Diverge
variable {X Y S : Type} {x : X} {a b : Y} {k m n : Nat}

def Candidate (x : X) (P : X → Prop) (y : X) := y ≠ x ∧ P y
def Match (x : X) (a b : Y) (P : X → Prop) (p : Iso X Y) :=
  p.go x = a ∧ P (p.back b)

theorem source {p : Iso X Y} {P : X → Prop} (d : a ≠ b) (v : Match x a b P p) :
    Candidate x P (p.back b) := by
  refine ⟨fun eq => d ?_,v.2⟩
  exact v.1.symm.trans ((congrArg _ eq.symm).trans (p.right b))

theorem one_match (tx : Three X) (ty : Three Y) (ab : a ≠ b) (x : X) (P : X → Prop) :
    One (Match x a b P) ↔ One (Candidate x P) := by
  constructor
  · rintro ⟨p,h,u⟩
    refine ⟨_,source ab h,fun y v => ?_⟩
    obtain ⟨q,⟨r,s⟩,_⟩ := two_anchors tx ty (Ne.symm v.1) ab
    have e : q.back b = y := by rw [← s,q.left]
    have f := u q ⟨r,e.symm ▸ v.2⟩
    rw [← f,e]
  · rintro ⟨y,c,d⟩
    obtain ⟨p,⟨r,s⟩,u⟩ := two_anchors tx ty (Ne.symm c.1) ab
    have e : p.back b = y := by rw [← s,p.left]
    refine ⟨p,⟨r,e.symm ▸ c.2⟩,fun q h => u q ⟨h.1,?_⟩⟩
    rw [← d _ (source ab h),q.right]

structure Study (X S : Type) where
  f : S → S
  initial : X → S
  L : S → Prop

def log (T : Study X S) (y) := read T.f (T.initial y) T.L
def Pass (T : Study X S) (k m : Nat) (y : X) := Sample (log T y) k m
def Target (T : Study X S) (k : Nat) (y : X) := Pattern k (log T y)
def Small (T : Study X S) (n : Nat) := ∀ y, Bound T.f (T.initial y) n
def Together (T : Study X S) (x : X) (n : Nat) := ∀ y z, y ≠ x → z ≠ x →
  Joint T.f (T.initial y) (T.initial z) n

variable {T : Study X S}

theorem detect (tx : Three X) (ty : Three Y) (ab : a ≠ b)
    (mp : 0 < m) (size : Small T n) (le : n < k+m) (x : X) :
    One (Candidate x (Pass T k m)) ↔ One (Match x a b (Target T k)) := by
  have eq : Pass T k m = Target T k := by
    funext y
    exact propext ⟨fun s => guarantee s mp (size y) le,sample_of_pattern⟩
  rw [one_match tx ty ab,eq]

theorem known_source (kp : 0 < k) (mp : 0 < m) (bnd : Together T x n)
    (le : n < 2*k+m+2) (one : One (Candidate x (Target T k))) :
    One (Candidate x (Pass T k m)) := by
  obtain ⟨y,hy,u⟩ := one
  refine ⟨y,⟨hy.1,sample_of_pattern hy.2⟩,fun z hz => u z ⟨hz.1,?_⟩⟩
  exact Common.against_known kp mp le (bnd y z hy.1 hz.1) hy.2 hz.2

theorem zero_known (kp : 0 < k) (bnd : Together T x n) (le : n < k+4)
    (one : One (Candidate x (Target T k))) : One (Candidate x (Pass T k 0)) := by
  obtain ⟨y,hy,u⟩ := one
  refine ⟨y,⟨hy.1,sample_of_pattern hy.2⟩,fun z hz => u z ⟨hz.1,?_⟩⟩
  apply Classical.byContradiction
  exact fun fail => Nat.not_le_of_gt le (Before.cost kp ⟨hy.2,hz.2,fail⟩ (bnd y z hy.1 hz.1))

end Eidos.Identify
