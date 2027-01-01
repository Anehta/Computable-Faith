import Eidos.Observer
import Eidos.Wheel
import Eidos.Shift

namespace Eidos.Minimal
open Step Trace Observer Size Restoration
universe u v
variable {X : Type u} {Y : Type v} {M : Machine X} {N : Machine Y}

theorem reconstruction (m : Reduced M) (n : Reduced N) :
    stream M = stream N ↔ One (Equivalent M N) := by
  constructor
  · intro eq
    obtain ⟨p,⟨a,_⟩,_⟩ := into_reduced m.1 n.1 n.2 eq
    obtain ⟨q,⟨b,_⟩,_⟩ := into_reduced n.1 m.1 m.2 eq.symm
    have r (x) : q (p x) = x := m.2 ((preserves b _).symm.trans (preserves a x).symm)
    have s (y) : p (q y) = y := n.2 ((preserves a _).symm.trans (preserves b y).symm)
    exact ⟨⟨p,q,r,s⟩,a,fun e h => Iso.same e _ (congrFun (one_route m.1 h a))⟩
  · rintro ⟨_,h,_⟩
    exact agreement h

abbrev States (a : Log) := {b : Log // ∃ i, tail a i = b}

def after (a : Log) (i : Nat) : States a := ⟨tail a i,i,rfl⟩
def next {a : Log} (b : States a) : States a :=
  ⟨tail b.val 1,by
    obtain ⟨i,h⟩ := b.property
    refine ⟨i+1,?_⟩
    rw [← h]
    funext t
    simp [tail,Nat.add_assoc]⟩
def canonical (a : Log) : Machine (States a) := ⟨next,fun b => b.val 0,after a 0⟩

theorem path (a : Log) (n) : follow (canonical a) n = after a n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change next (follow (canonical a) n) = _
    rw [ih]
    apply Subtype.ext
    funext t
    simp [next,after,tail,Nat.add_assoc]

theorem actual (a : Log) : stream (canonical a) = a := by
  funext t
  change (follow (canonical a) t).val 0 = a t
  rw [path]
  rfl

theorem reduced (a : Log) : Reduced (canonical a) := by
  have r : Reachable (canonical a) := by
    rintro ⟨_,i,rfl⟩
    exact ⟨i,path a i⟩
  refine ⟨r,?_⟩
  intro x y h
  obtain ⟨i,rfl⟩ := r x
  obtain ⟨j,rfl⟩ := r y
  rw [suffix,suffix,actual] at h
  rw [path,path]
  exact Subtype.ext h

theorem compress (r : Reachable M) : One (fun p => Carries M (canonical (stream M)) p ∧ Onto p) :=
  into_reduced r (reduced _).1 (reduced _).2 (actual _).symm

def Needs (a : Log) (n : Nat) := Bound (canonical a).step (canonical a).first n

theorem tails (a : Log) (n) :
    Needs a n ↔ ∃ i j, i < j ∧ j ≤ n ∧ tail a i = tail a j := by
  unfold Needs
  rw [exact_cap]
  have e (i) : it (canonical a).step (canonical a).first i = after a i := path a i
  simp only [e,after,Subtype.mk.injEq]

theorem lower (M : Machine X) {n} (b : Bound M.step M.first n) : Needs (stream M) n := by
  obtain ⟨i,j,lt,le,eq⟩ := collision b
  apply (tails _ _).mpr
  exact ⟨i,j,lt,le,by rw [← suffix,← suffix]; exact congrArg (seq M) eq⟩

theorem exact_memory (a : Log) (n) :
    Needs a n ↔ ∃ (X : Type) (M : Machine X), stream M = a ∧ Bound M.step M.first n := by
  constructor
  · exact fun h => ⟨_,canonical a,actual _,h⟩
  · rintro ⟨_,M,rfl,h⟩
    exact lower M h

theorem price {k n} (pos : 0 < k) : Needs (Template k) n ↔ k+2 ≤ n := by
  rw [exact_memory]
  constructor
  · rintro ⟨_,M,r,h⟩
    exact Size.minimum h pos ⟨M.lamp,fun t => Iff.of_eq (congrFun r t)⟩
  · intro le
    exact ⟨Nat,⟨Wheel.hold k,Template k,0⟩,funext fun t => propext (Wheel.lasts k t),
      grow (Wheel.hold_size _) le⟩

theorem invisible (k) :
    (∀ t, read Shift.tick 0 (Shift.alarm k) t ↔ Template k t) ∧
      Needs (Template k) (k+2) ∧ (∀ n, ¬ Bound Shift.tick 0 n) :=
  ⟨Shift.template _,(exact_memory _ _).mpr
    ⟨Nat,⟨Wheel.hold k,Template k,0⟩,funext fun t => propext (Wheel.lasts k t),
      Wheel.hold_size _⟩,Shift.unbounded⟩

end Eidos.Minimal
