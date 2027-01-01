import Basis.Verdict
namespace Basis.Verdict
set_option maxHeartbeats 5500000
set_option maxRecDepth 5800

theorem refl (a) : atLeast a a := ⟨0,fun _ _ => id⟩
theorem trans {a b c} (p : atLeast a b) (q : atLeast b c) : atLeast a c := by
  obtain ⟨i,v⟩ := p
  obtain ⟨j,w⟩ := q
  exact ⟨i+j,fun t d g => w _ (by omega) (v _ (by omega) g)⟩

theorem preserve {a b} (p : atLeast a b) (h : returns a) : returns b := by
  obtain ⟨n,u⟩ := p
  intro m
  obtain ⟨t,e,g⟩ := h (m+n)
  exact ⟨t,by omega,u t (by omega) g⟩

variable {X : Type}
def narrow : Rule X := fun _ a => lasts a
def broad : Rule X := fun _ a => returns a
def test (a : Calendar) : Rule X := fun _ b => atLeast a b
def overlap (f : Rule X) := ∀ x y a b, f x a → f y b → ∃ t, a t ∧ b t
def forced (x : X) a := ∀ f : Rule X, standard f → f x a
def permitted (x : X) a := ∃ f : Rule X, standard f ∧ f x a
def one (r : X → Calendar) := ∀ t x y, r x t → r y t → x = y

theorem validNarrow (x : X) : standard (narrow : Rule X) := by
  apply (characterize _ x).mpr
  refine ⟨?_,⟨0,fun _ _ => trivial⟩,fun ⟨n,g⟩ => g n (Nat.le_refl n)⟩
  rintro i j a b ⟨n,u⟩ ⟨m,h⟩
  exact ⟨n+m,fun t g => u _ (by omega) (h _ (by omega))⟩

theorem validBroad (x : X) : standard (broad : Rule X) := by
  apply (characterize _ x).mpr
  exact ⟨fun _ _ _ _ => preserve,fun n => ⟨n,Nat.le_refl _,trivial⟩,
    fun h => by obtain ⟨_,_,z⟩ := h 0; exact z⟩

theorem intersects : overlap (narrow : Rule X) := by
  rintro _ _ _ _ ⟨n,p⟩ ⟨m,q⟩
  exact ⟨n+m,p _ (by omega),q _ (by omega)⟩

theorem witness (x : X) (a) (s : returns a) :
    standard (test a : Rule X) ∧ overlap (test a : Rule X) ∧ test a x a := by
  refine ⟨(characterize _ x).mpr ⟨fun _ _ _ _ u h => trans h u,⟨0,fun _ _ _ => trivial⟩,?_⟩,?_,refl _⟩
  · rintro ⟨i,h⟩
    obtain ⟨t,n,g⟩ := s i
    exact h t n g
  · rintro _ _ _ _ ⟨i,h⟩ ⟨j,k⟩
    obtain ⟨t,n,g⟩ := s (i+j)
    exact ⟨t,h t (by omega) g,k t (by omega) g⟩

theorem limits (x : X) (a) : (forced x a ↔ lasts a) ∧ (permitted x a ↔ returns a) :=
  ⟨⟨fun s => s narrow (validNarrow x),fun h _ p => must _ p _ _ h⟩,
   ⟨fun ⟨_,p,h⟩ => can _ p _ _ h,fun h => ⟨broad,validBroad x,h⟩⟩⟩

theorem exclusive (x : X) (a) :
    ((∀ f : Rule X, standard f → overlap f → f x a) ↔ lasts a) ∧
    ((∃ f : Rule X, standard f ∧ overlap f ∧ f x a) ↔ returns a) :=
  ⟨⟨fun h => h _ (validNarrow x) intersects,fun h _ p _ => must _ p _ _ h⟩,
    ⟨fun ⟨_,s,_,p⟩ => can _ s _ _ p,fun h => ⟨_,witness x a h⟩⟩⟩

theorem exclusiveName (r : X → Calendar) (k : one r) (f : Rule X) (g : overlap f)
    (x y) (a : f x (r x)) (b : f y (r y)) : x = y := by
  obtain ⟨t,u,v⟩ := g _ _ _ _ a b
  exact k t x y u v

def stripe : Calendar := fun t => t % 2 = 0
theorem sides : returns stripe ∧ ¬ lasts stripe := by
  refine ⟨fun n => ⟨2*n,by omega,by unfold stripe; omega⟩,?_⟩
  rintro ⟨n,h⟩
  have e := h (2*n+1) (by omega)
  unfold stripe at e
  omega

theorem disagreement (x : X) :
    ∃ f g : Rule X, standard f ∧ standard g ∧ overlap f ∧ overlap g ∧ f x stripe ∧ ¬g x stripe := by
  obtain ⟨u,v,k⟩ := witness x stripe sides.1
  exact ⟨_,_,u,validNarrow x,v,intersects,k,sides.2⟩

end Basis.Verdict
