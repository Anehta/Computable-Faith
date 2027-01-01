import Arche.Calendar

/-!
What, exactly, about a life history follows from the full internal
record and the rule that a personal output requires life? A sharp
answer by construction of the least compatible life history.
-/
namespace Arche.Coverage
open History

universe u v w z
variable {X : Type u} {W : Type v} {V : Type w} {P : Type z}

def Speaks (d : System X W V) (o : X → P) : Life P :=
  fun p n => ∃ x, d.human x ∧ o x = p ∧ ∃ a, d.state x a n ≠ none

def Extends (A L : Life P) := ∀ i n, A i n → L i n
def Allowed (d : System X W V) (o : X → P) (lower upper L : Life P) :=
  InPerson d o L ∧ Extends lower L ∧ Extends L upper

def least (d : System X W V) (o : X → P) (lower : Life P) : Life P :=
  fun p n => lower p n ∨ Speaks d o p n

variable {d : System X W V} {o : X → P} {A B L : Life P}

theorem sound : InPerson d o L ↔ Extends (Speaks d o) L := by
  constructor
  · rintro law p n ⟨x,h,rfl,w,v⟩; exact law x h n w v
  · exact fun h x m n a v => h _ n ⟨x,m,rfl,a,v⟩

theorem range : Allowed d o A B L ↔ Extends (least d o A) L ∧ Extends L B := by
  constructor
  · rintro ⟨h,l,u⟩
    exact ⟨fun p n r => r.elim (l p n) (sound.mp h p n),u⟩
  · rintro ⟨a,b⟩
    exact ⟨sound.mpr (fun p n v => a p n (Or.inr v)),fun p n v => a p n (Or.inl v),b⟩

theorem extremes (ok : ∃ L, Allowed d o A B L) :
    Allowed d o A B (least d o A) ∧ Allowed d o A B B := by
  obtain ⟨L,h⟩ := ok
  obtain ⟨l,r⟩ := range.mp h
  have sub : Extends (least d o A) B := fun i n x => r i n (l i n x)
  exact ⟨range.mpr ⟨fun _ _ x => x,sub⟩,range.mpr ⟨sub,fun _ _ x => x⟩⟩

/-- The full classification for all proposed lists of dates, including
infinite lists. The two bounds may coincide or disagree. -/
theorem complete (ok : ∃ L, Allowed d o A B L) (pos neg : Life P) :
    (∀ L, Allowed d o A B L → Extends pos L ∧ Extends L neg) ↔
    Extends pos (least d o A) ∧ Extends B neg := by
  obtain ⟨l,r⟩ := extremes ok
  constructor
  · intro all; exact ⟨(all _ l).1,(all _ r).2⟩
  · rintro ⟨lo,hi⟩ L h
    obtain ⟨a,b⟩ := range.mp h
    exact ⟨fun i n x => a i n (lo i n x),fun i n x => hi i n (b i n x)⟩

theorem forced (ok : ∃ L, Allowed d o A B L) (p : P) (n : Nat) :
    (∀ L, Allowed d o A B L → L p n) ↔ A p n ∨ Speaks d o p n :=
  ⟨fun h => h _ (extremes ok).1,fun h _ l => (range.mp l).1 p n h⟩

theorem excluded (ok : ∃ L, Allowed d o A B L) (p : P) (n : Nat) :
    (∀ L, Allowed d o A B L → ¬L p n) ↔ ¬B p n :=
  ⟨fun h => h _ (extremes ok).2,fun h _ l v => h (l.2.2 p n v)⟩

theorem after_iff (ok : ∃ L, Allowed d o A B L) (p : P) (n : Nat) :
    (∀ L, Allowed d o A B L → After L p n) ↔
    ∃ k, n < k ∧ (A p k ∨ Speaks d o p k) := by
  constructor
  · exact fun h => h _ (extremes ok).1
  · rintro ⟨k,lt,b⟩ L h; exact ⟨k,lt,(range.mp h).1 p k b⟩

/-- No finite set of guaranteed personal times can force perpetual
future life by itself. The proof keeps every available signal fixed. -/
theorem finite_limit (ok : ∃ L, Allowed d o A B L) (p : P) (last : Nat)
    (finished : ∀ i, last < i → ¬A p i ∧ ¬Speaks d o p i) (start : Nat) :
    ∃ L, Allowed d o A B L ∧ ∃ i, start ≤ i ∧ ¬ L p i := by
  let k := max last start + 1
  obtain ⟨u,v⟩ := finished k (by unfold k; omega)
  exact ⟨_,(extremes ok).1,k,by unfold k; omega,fun h => h.elim u v⟩

end Arche.Coverage
