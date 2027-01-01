import Basis.Duration

/-!
Compare never losing a place with eventually remaining in it. A dynasty
can last without even one permanent incumbent. "Until" has no built-in
consequence about what follows. A shared throne changes the uniqueness
question, even if every selected text is left untouched.
-/
namespace Basis.Tenure
open Duration

variable {X : Type} (seat : Nat → Option X) (p : X)
def often := ∀ n, ∃ t, n ≤ t ∧ seat t = some p
def settles := ∃ n, ∀ t, n ≤ t → seat t = some p → seat (t+1) = some p

theorem split :
    Warrant.tenure seat p ↔ often seat p ∧ settles seat p := by
  constructor
  · rintro ⟨m,h⟩
    exact ⟨fun n => ⟨n+m,by omega,h _ (by omega)⟩,m,fun _ l _ => h _ (Nat.le.step l)⟩
  · rintro ⟨r,n,stable⟩
    obtain ⟨t,l,start⟩ := r n
    refine ⟨t,?_⟩
    intro j later
    induction later with
    | refl => exact start
    | step q ih => exact stable _ (Nat.le_trans l q) ih

def dynasty := ∀ t, ∃ x, seat t = some x

def turn (t : Nat) := some (decide (t%2 = 0))

theorem alternating :
    dynasty turn ∧ (∀ x, often turn x) ∧ (∀ x, ¬ Warrant.tenure turn x) := by
  refine ⟨fun _ => ⟨_,rfl⟩,?_,?_⟩
  · intro x n
    cases x
    · exact ⟨n+n+1,by omega,by simp [turn]; omega⟩
    · exact ⟨n+n,by omega,by simp [turn]; omega⟩
  · rintro x ⟨n,h⟩
    have eq := Option.some.inj ((h (n+n) (by omega)).trans (h (n+n+1) (by omega)).symm)
    simp [turn] at eq
    omega

variable (c : Case)

/-- Does not require daily tenure. In particular a suspension is allowed.
This is tested as a hypothesis, not attributed to an ancient constitution. -/
def weaker :=
  ∀ p t, c.seat t = some p → (∀ u, t ≤ u → c.alive p (u+1)) →
    often c.seat p ∧ settles c.seat p

theorem relax (h : ask c .keep) : weaker c := by
  intro q n own always
  apply (split _ _).mp
  refine ⟨n,?_⟩
  intro t le
  induction le with
  | refl => exact own
  | step r ih => exact h _ _ ih (always _ r)

def six : List Item := [.up,.later,.living,.undying,.honor,.install]

theorem still (h : assent c six) (w : weaker c) : Warrant.tenure c.seat c.x := by
  have up := h .up (by decide)
  have life : ∀ t, c.raised ≤ t → c.alive c.x t := by
    intro t le
    induction le with
    | refl => exact h .living (by decide) _ up
    | step r ih =>
      exact h .undying (by decide) _ (Nat.lt_of_lt_of_le (h .later (by decide)) r) ih
  have crown := h .install (by decide) _ (h .honor (by decide) _ up)
  exact (split _ _).mpr (w _ _ crown (fun _ r => life _ (Nat.le.step r)))

abbrev record (f : Nat → Option Bool) : Case :=
  ⟨Bool,true,0,2,fun x _ => x = true,fun x _ => x = true,fun _ _ => True,f⟩

theorem basic (f : Nat → Option Bool) (h : f 2 = some true) :
    assent (record f) six := by
  intro k m
  cases k with
  | up => exact rfl
  | later => exact (by decide : 0 < 2)
  | living => exact fun _ _ => trivial
  | undying => exact fun _ _ _ => trivial
  | honor => exact fun _ h => h
  | install => exact fun _ eq => h.trans (congrArg some eq.symm)
  | keep => simp [six] at m

def breakAt3 (t : Nat) := if t = 3 then none else some true

theorem strict : assent (record breakAt3) six ∧ weaker (record breakAt3) ∧
    ¬ask (record breakAt3) .keep := by
  refine ⟨basic _ rfl,?_,?_⟩
  · intro p t e _
    have same : true = p := by
      change breakAt3 t = some p at e
      unfold breakAt3 at e
      split at e <;> simp_all
    apply (split _ _).mp
    refine ⟨4,fun i le => ?_⟩
    have ne : i ≠ 3 := by omega
    simp [record,breakAt3,ne,same]
  · intro k
    have z := k true 2 rfl trivial
    cases z

theorem living_dynasty :
    assent (record turn) six ∧ dynasty turn ∧ often turn true ∧
    ¬Warrant.tenure turn true :=
  ⟨basic _ rfl,alternating.1,alternating.2.1 _,alternating.2.2 _⟩

def bounded (n : Nat) (f : Nat → Option Bool) := ∀ t, t ≤ n → f t = some true

theorem boundary (n : Nat) (y : Prop) :
    ∃ f, bounded n f ∧ dynasty f ∧ (Warrant.tenure f true ↔ y) := by
  classical
  let f := fun t => some (decide (t ≤ n ∨ y))
  refine ⟨f,fun _ l => by simp [f,l],fun _ => ⟨_,rfl⟩,?_⟩
  constructor
  · rintro ⟨j,h⟩
    have no : ¬n+j+1 ≤ n := by omega
    simpa [f,no] using h (n+j+1) (by omega)
  · exact fun h => ⟨0,fun _ _ => by simp [f,h]⟩

end Basis.Tenure
