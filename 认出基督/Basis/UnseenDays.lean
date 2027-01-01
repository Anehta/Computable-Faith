import Basis.CalendarTests
namespace Basis.Verdict
set_option maxHeartbeats 5500000
set_option maxRecDepth 5800

variable {X : Type}

def sameUntil (a b : Calendar) (n : Nat) := ∀ t, t ≤ n → (a t ↔ b t)
def extend (a : Calendar) (n : Nat) (b : Calendar) : Calendar :=
  fun t => if t ≤ n then a t else b t

theorem hidden (a n) :
    ∃ b c, sameUntil a b n ∧ sameUntil a c n ∧ lasts b ∧ bounded c := by
  refine ⟨extend a n full,extend a n blank,
    fun t g => by simp [extend,g],fun t g => by simp [extend,g],⟨n+1,?_⟩,⟨n+1,?_⟩⟩
  · intro t h
    simp [extend,show ¬ t ≤ n by omega,full]
  · intro t h
    simp [extend,show ¬ t ≤ n by omega,blank]

theorem neverSettles (a n) (x : X) :
    ∃ b c, sameUntil a b n ∧ sameUntil a c n ∧
      ∀ f : Rule X, standard f → f x b ∧ ¬ f x c := by
  obtain ⟨b,c,p,q,h,g⟩ := hidden a n
  exact ⟨b,c,p,q,fun f e => ⟨must f e x _ h,(refusal f e.1 x c g).mp e.2.2⟩⟩

theorem notDecidableByDates (f : Rule X) (h : standard f) (x : X) (a : Calendar) :
    ¬ ∃ n, ∀ b, sameUntil a b n → (f x a ↔ f x b) := by
  rintro ⟨n,d⟩
  obtain ⟨b,c,p,q,e⟩ := neverSettles a n x
  exact (e f h).2 ((d c q).mp ((d b p).mpr (e f h).1))

theorem manyPeople (r : X → Calendar) (n : Nat) (x y : X) (d : x ≠ y) (o : one r) :
    ∃ a b : X → Calendar, one a ∧ one b ∧
      (∀ u, sameUntil (r u) (a u) n ∧ sameUntil (r u) (b u) n) ∧
      LastDay.alone a x ∧ LastDay.alone b y ∧
      (∀ f : Rule X, standard f → f x (a x) ∧ ¬f x (b x)) := by
  let w := fun (z u : X) => extend (r u) n (fun _ => u = z)
  have k (z) : one (w z) := by
    intro t i j p q
    by_cases l : t ≤ n
    · exact o t i j (by simpa [w,extend,l] using p) (by simpa [w,extend,l] using q)
    · simp only [w,extend,if_neg l] at p q
      exact p.trans q.symm
  have u (z) : LastDay.alone (w z) z :=
    ⟨n+1,fun t m i => by simp [w,extend,show ¬t ≤ n by omega]⟩
  refine ⟨w x,w y,k x,k y,fun i => ⟨fun t m => by simp [w,extend,m],
    fun t m => by simp [w,extend,m]⟩,u x,u y,?_⟩
  intro f h
  have a : lasts (w x x) := ⟨n+1,fun t m => by simp [w,extend,show ¬t ≤ n by omega]⟩
  have b : bounded (w y x) := ⟨n+1,fun t m => by simp [w,extend,show ¬t ≤ n by omega,d]⟩
  exact ⟨must _ h _ _ a,(refusal _ h.1 _ _ b).mp h.2.2⟩

end Basis.Verdict
