import Basis.LocalFree

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

/- The same representative for all requirements. No personal names occur
in these lemmas. The finite list need only cover one test. -/
section
variable {X : Type} (r : X → Nat → Prop)

def allTests := ∃ x, ∀ n, r x n
def pool := ∃ k, ∃ xs : List X, ∀ x, r x k → x ∈ xs
def two := ∃ a b, ∀ x, r x 0 → x = a ∨ x = b
def triple := ∀ n m, ∃ x, r x 0 ∧ r x n ∧ r x m

theorem short (s : two r) (t : triple r) : allTests r := by
  obtain ⟨u,v,h⟩ := s
  by_cases a : ∀ i, r u i
  · exact ⟨u,a⟩
  have bad : ∃ i, ¬r u i := Classical.byContradiction
    (fun q => a fun i => Classical.byContradiction fun n => q ⟨i,n⟩)
  obtain ⟨j,b⟩ := bad
  refine ⟨v,fun i => ?_⟩
  obtain ⟨y,z,p,q⟩ := t j i
  rcases h _ z with e|e
  · exact (b (e ▸ p)).elim
  · exact e ▸ q

theorem limited (a : two r) : pool r := by
  obtain ⟨x,y,f⟩ := a
  exact ⟨0,[x,y],fun u g => by simp [f u g]⟩

theorem bound (xs : List X) (a : ¬ allTests r) :
    ∃ n, ∀ x ∈ xs, ∃ m, m ≤ n ∧ ¬r x m := by
  induction xs with
  | nil => exact ⟨0,fun _ h => by cases h⟩
  | cons x xs ih =>
    obtain ⟨n,h⟩ := ih
    obtain ⟨m,z⟩ : ∃ m, ¬r x m := Classical.byContradiction
      (fun q => a ⟨x,fun i => Classical.byContradiction fun t => q ⟨i,t⟩⟩)
    refine ⟨n+m,fun y b => ?_⟩
    rcases List.mem_cons.mp b with e|e
    · exact ⟨m,by omega,e.symm ▸ z⟩
    obtain ⟨k,p,f⟩ := h y e
    exact ⟨k,by omega,f⟩

theorem compact (s : pool r) (t : Finite.joint r) : allTests r := by
  obtain ⟨k,xs,h⟩ := s
  apply Classical.byContradiction
  intro f
  obtain ⟨n,b⟩ := bound r xs f
  obtain ⟨x,g⟩ := t (k+n)
  obtain ⟨m,w,l⟩ := b x (h x (g k (by omega)))
  exact l (g m (by omega))

theorem bounded (a : two r) : triple r ↔ Finite.joint r := by
  refine ⟨fun h => ?_,fun h i j => ?_⟩
  · obtain ⟨x,f⟩ := short r a h
    exact fun _ => ⟨x,fun i _ => f i⟩
  · obtain ⟨x,f⟩ := h (i+j)
    exact ⟨x,f 0 (by omega),f i (by omega),f j (by omega)⟩

theorem beyond (k : Nat) (w : ∀ x, r x k → ∃ n, ¬r x n)
    (h : Finite.joint r) : ¬pool r := by
  intro g
  obtain ⟨x,e⟩ := compact r g h
  obtain ⟨m,q⟩ := w x (e k)
  exact q (e m)
end

abbrev changing (x n : Nat) := n ≤ x
theorem moving : Finite.joint changing ∧ ¬allTests changing ∧ ¬pool changing := by
  have h : Finite.joint changing := fun n => ⟨n,fun _ a => a⟩
  have e : ¬allTests changing := by
    rintro ⟨x,f⟩
    exact Nat.not_succ_le_self x (f _)
  exact ⟨h,e,fun s => e (compact _ s h)⟩

/- Even arbitrarily many surviving candidates can be harmless.
Requiring one finite pool is sufficient, not necessary. -/
theorem allMany : allTests (fun (_ _ : Nat) => True) ∧
    ¬pool (fun (_ _ : Nat) => True) := by
  refine ⟨⟨0,fun _ => trivial⟩,?_⟩
  rintro ⟨k,xs,b⟩
  obtain ⟨n,f⟩ := bound changing xs moving.2.1
  obtain ⟨m,h,l⟩ := f n (b n trivial)
  exact l h

end Basis.Sonship
