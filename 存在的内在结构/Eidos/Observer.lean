import Eidos.Trace

/-! Discard invisible distinctions by recording all future outputs. -/
namespace Eidos.Observer
open Step Trace
universe u v w
variable {X : Type u} {Y : Type v} {Z : Type w}

structure Machine (X : Type u) where
  step : X → X
  lamp : X → Prop
  first : X

def seq (M : Machine X) (x : X) : Log := read M.step x M.lamp
def stream (M : Machine X) := seq M M.first
def follow (M : Machine X) (t) := it M.step M.first t
def Reachable (M : Machine X) := Onto (follow M)
def Clear (M : Machine X) := Inj (seq M)
def Reduced (M : Machine X) := Reachable M ∧ Clear M
def tail (a : Log) (n : Nat) : Log := fun t => a (n+t)
def Carries (M : Machine X) (N : Machine Y) (p : X → Y) :=
  p M.first = N.first ∧ Map M.step N.step p ∧ ∀ x, M.lamp x ↔ N.lamp (p x)
def Equivalent (M : Machine X) (N : Machine Y) (e : Iso X Y) := Carries M N e.go

variable {M : Machine X} {N : Machine Y} {P : Machine Z}

theorem suffix (M : Machine X) (n) : seq M (follow M n) = tail (stream M) n := by
  funext t
  unfold stream seq follow tail Trace.read
  rw [add]

theorem shift (M : Machine X) (x) : seq M (M.step x) = tail (seq M x) 1 := by
  funext t
  simp only [tail,seq,Trace.read]
  rw [add]
  rfl

theorem preserves {p : X → Y} (h : Carries M N p) (x) : seq M x = seq N (p x) := by
  funext t
  unfold seq Trace.read
  rw [← push h.2.1]
  exact propext (h.2.2 _)

theorem agreement {p : X → Y} (h : Carries M N p) : stream M = stream N := by
  unfold stream
  rw [preserves h,h.1]

theorem route {p : X → Y} (h : Carries M N p) (n) : p (follow M n) = follow N n := by
  unfold follow
  rw [push h.2.1,h.1]

theorem one_route (r : Reachable M) {p q : X → Y}
    (a : Carries M N p) (b : Carries M N q) : p = q := by
  funext x
  obtain ⟨n,rfl⟩ := r x
  rw [route a,route b]

theorem into_reduced (r : Reachable M) (n : Reachable N) (c : Clear N) (eq : stream M = stream N) :
    One (fun p => Carries M N p ∧ Onto p) := by
  have choice (x) : ∃ y, seq M x = seq N y := by
    obtain ⟨n,rfl⟩ := r x
    exact ⟨follow N n,by rw [suffix,suffix,eq]⟩
  let p := fun x => Classical.choose (choice x)
  have s (x) : seq M x = seq N (p x) := Classical.choose_spec (choice x)
  have h : Carries M N p := by
    refine ⟨c ((s _).symm.trans eq),fun x => c ?_,fun x => Iff.of_eq (congrFun (s x) 0)⟩
    rw [← s,shift,shift,s]
  refine ⟨p,⟨h,?_⟩,fun _ a => one_route r a.1 h⟩
  intro y
  obtain ⟨i,rfl⟩ := n y
  exact ⟨follow M i,route h i⟩

end Eidos.Observer
