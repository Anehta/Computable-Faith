import Eidos.Trace

/-!
Time 0 is the last positive observation before the interruption.
At each time 1,...,k the reading is negative. We ask about later readings
for exactly the same test. "Positive" need not mean life in applications.
-/
namespace Eidos.Again
open Step Trace
universe u
variable {X : Type u} {f : X → X} {x : X} {k : Nat}

def Gap (a : Log) (k : Nat) := a 0 ∧ ∀ i, 0 < i → i ≤ k → ¬ a i
def Delay (f : X → X) (x : X) (k : Nat) :=
  ∀ i, 0 < i → i ≤ k → it f x i ≠ x
def Reappears (a : Log) (k : Nat) := ∃ t, k < t ∧ a t
def Often (a : Log) := ∀ b, ∃ t, b < t ∧ a t
def Lasting (a : Log) := ∃ b, ∀ t, b ≤ t → a t
def start (x : X) (y : X) := y = x
def PossibleGap (f : X → X) (x : X) (k : Nat) := ∃ L, Gap (read f x L) k
def Forces (f : X → X) (x : X) (k : Nat) (C : Log → Prop) :=
  ∀ L, Gap (read f x L) k → C (read f x L)

theorem earliest {L : X → Prop} (h : Gap (read f x L) k) : Delay f x k := by
  intro i pos b e
  apply h.2 _ pos b
  unfold Trace.read
  rw [e]
  exact h.1

theorem minimal (d : Delay f x k) : Gap (read f x (start x)) k := ⟨rfl,d⟩

theorem admissible : PossibleGap f x k ↔ Delay f x k := by
  constructor
  · rintro ⟨_,h⟩; exact earliest h
  · exact fun d => ⟨_,minimal d⟩

theorem at_time (d : Delay f x k) (n : Nat) :
    Forces f x k (fun a => a n) ↔ it f x n = x := by
  constructor
  · exact fun h => h _ (minimal d)
  · intro eq L g
    unfold Trace.read
    rw [eq]
    exact g.1

theorem infinitely {L : X → Prop} (h : L x) (r : Returns f x) : Often (read f x L) := by
  intro b
  obtain ⟨t,lt,e⟩ := far r b
  exact ⟨t,lt,by unfold Trace.read; rw [e]; exact h⟩

theorem weak (d : Delay f x k) :
    Forces f x k (fun a => Reappears a k) ↔ Returns f x := by
  constructor
  · intro h
    obtain ⟨t,lt,e⟩ := h _ (minimal d)
    exact ⟨t,by omega,e⟩
  · exact fun r _ g => infinitely (x := x) g.1 r k

theorem often_iff (d : Delay f x k) : Forces f x k Often ↔ Returns f x := by
  constructor
  · exact fun h => (weak d).mp fun L g => h L g k
  · exact fun r _ g => infinitely (x := x) g.1 r

theorem after_loss :
    (∀ L : X → Prop, L x → ¬ L (f x) → ∃ n, 1 < n ∧ L (it f x n)) ↔ Returns f x := by
  constructor
  · intro h
    by_cases e : f x = x
    · exact ⟨1,by decide,e⟩
    · obtain ⟨n,hn,eq⟩ := h (start x) rfl e
      exact ⟨n,by omega,eq⟩
  · exact fun r _ a _ => infinitely a r 1

theorem relapse {L : X → Prop} (pos : 0 < k) (g : Gap (read f x L) k)
    (r : Returns f x) : Often (fun t => ¬ read f x L t) := by
  intro b
  obtain ⟨t,lt,e⟩ := far r b
  refine ⟨t+1,by omega,?_⟩
  unfold Trace.read
  change ¬ L (f (it f x t))
  rw [e]
  exact g.2 1 (by decide) pos

theorem incompatible {a : Log} (o : Often (fun t => ¬ a t)) : ¬ Lasting a := by
  rintro ⟨b,h⟩
  obtain ⟨t,lt,d⟩ := o b
  exact d (h t (by omega))

theorem no_law (pos : 0 < k) (d : Delay f x k) : ¬ Forces f x k Lasting := by
  intro h
  have u := h _ (minimal d)
  obtain ⟨b,hb⟩ := u
  have r : Returns f x := ⟨b+1,by omega,hb (b+1) (by omega)⟩
  exact incompatible (relapse pos (minimal d) r) ⟨b,hb⟩

theorem split (pos : 0 < k) (d : Delay f x k) :
    (Forces f x k Often ∧ Forces f x k (fun a => ¬ Lasting a)) ∨
    (∃ L, Gap (read f x L) k ∧ ¬ Reappears (read f x L) k) := by
  by_cases r : Returns f x
  · exact .inl ⟨(often_iff d).mpr r,fun _ g => incompatible (relapse pos g r)⟩
  · refine .inr ⟨_,minimal d,?_⟩
    rintro ⟨t,lt,e⟩
    exact r ⟨t,by omega,e⟩

end Eidos.Again
