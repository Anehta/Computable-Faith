import Arche.Equality

/-! Total decision procedure, with a proved test bound. The tests are
exhaustive only for closed first-order sentences over equality alone. -/
namespace Arche.Equality

universe u
variable {n m : Nat}

def someIndex : (m : Nat) → (Fin m → Bool) → Bool
  | 0, _ => false
  | m+1, p => p 0 || someIndex m (fun i => p i.succ)

theorem someIndex_true (p : Fin m → Bool) :
    someIndex m p = true ↔ ∃ i, p i = true := by
  induction m with
  | zero =>
    constructor
    · intro h; cases h
    · rintro ⟨i,_⟩; exact Fin.elim0 i
  | succ m ih =>
    rw [someIndex,Bool.or_eq_true,ih,Fin.exists_fin_succ]

def test {n : Nat} (a : Fin n → Fin m) : Form n → Bool
  | .bottom => false
  | .same i j => decide (a i = a j)
  | .both p q => test a p && test a q
  | .deny p => !(test a p)
  | .seek p => someIndex m fun x => test (put x a) p

theorem test_true (p : Form n) (a : Fin n → Fin m) :
    test a p = true ↔ eval a p := by
  induction p with
  | bottom => simp [test,eval]
  | same i j => simp [test,eval]
  | both p q ip iq => simp [test,eval,ip,iq]
  | deny p ih =>
    simp only [test,eval,Bool.not_eq_true',← ih,Bool.not_eq_true]
  | seek p ih => simp only [test,eval,someIndex_true,ih]

def onSize (p : Sentence) (k : Nat) := test (m := k) Fin.elim0 p

theorem onSize_true (p : Sentence) (k : Nat) :
    onSize p k = true ↔ Holds (Fin k) p := test_true p _

def valid (p : Sentence) :=
  !(someIndex (bound p) fun i => !(onSize p (i.val+1)))

theorem valid_iff (p : Sentence) :
    valid p = true ↔ ∀ k, 1 ≤ k → k ≤ bound p → Holds (Fin k) p := by
  have h : valid p = true ↔
      ¬∃ i : Fin (bound p), ¬Holds (Fin (i.val+1)) p := by
    simp only [valid,Bool.not_eq_true',← Bool.not_eq_true,someIndex_true,onSize_true]
  rw [h]
  constructor
  · intro no k pos le
    cases k with
    | zero => omega
    | succ k =>
      exact Classical.byContradiction fun h => no ⟨⟨k,by omega⟩,h⟩
  · rintro all ⟨i,h⟩
    exact h (all _ (by omega) i.isLt)

theorem sound {p : Sentence} (v : valid p = true) (X : Type u) (ne : Nonempty X) :
    Holds X p := by
  apply Classical.byContradiction
  intro bad
  obtain ⟨k,l,t,f⟩ := small_failure ne bad
  exact f ((valid_iff _).mp v k l t)

theorem decision (p : Sentence) :
    valid p = true ↔ ∀ X : Type, Nonempty X → Holds X p := by
  refine ⟨fun v => sound v,fun all => (valid_iff p).mpr ?_⟩
  intro k pos _
  exact all (Fin k) ⟨⟨0,pos⟩⟩

/-- This is also a decision procedure for entailment from an
additional sentence written in exactly this restricted language. -/
def follows (p q : Sentence) := valid (.deny (.both p (.deny q)))

theorem consequence (p q : Sentence) :
    follows p q = true ↔ ∀ X : Type, Nonempty X → Holds X p → Holds X q := by
  rw [follows,decision]
  constructor
  · intro all X n hp
    exact Classical.byContradiction fun h => all X n ⟨hp,h⟩
  · rintro all X n ⟨hp,hq⟩
    exact hq (all X n hp)

def existsSomething : Sentence := .seek (.same 0 0)
def atLeastTwo : Sentence := .seek (.seek (.deny (.same 0 1)))
def atLeastThree : Sentence :=
  .seek (.seek (.seek (.both (.deny (.same 0 1))
     (.both (.deny (.same 0 2)) (.deny (.same 1 2))))))

theorem examples :
    valid existsSomething = true ∧
    follows existsSomething atLeastTwo = false ∧
    follows existsSomething (.deny atLeastTwo) = false ∧
    follows atLeastThree atLeastTwo = true ∧
    follows atLeastTwo atLeastThree = false ∧
    onSize atLeastThree 2 = false ∧ onSize atLeastThree 3 = true := by decide

end Arche.Equality
