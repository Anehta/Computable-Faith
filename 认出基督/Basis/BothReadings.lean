import Basis.SoleRecord

/-!
Two costs and a test of substitution for the ACTUAL name field.
Deny any remaining assumptions as well as omitting them. Each exact
response vector has a witness; all except sufficient vectors have a
pair of opposite answers. This remains true if the name is required
to have exactly one bearer. Such uniqueness is not used in the proof.
-/
namespace Basis.Named
open Applied
set_option maxHeartbeats 5200000
set_option maxRecDepth 5800

inductive Aim where
  | word | full
  deriving DecidableEq, Repr

def target : Aim → Hearing → Prop
  | .word => named
  | .full => combined

def price : Aim → List Key
  | .word => bareSet
  | .full => allSet

def supported (i) (v : Key → Prop) := ∀ k ∈ price i, v k

theorem prove (i) (h) (f : supported i (observe h)) : target i h := by
  cases i
  · exact title _ f
  · exact full _ (fun k => f _ (numbers.2.2.2.2.2 k))

def own (b : Case) (x : b.story.world.b.X) : Hearing := ⟨b,(· = x)⟩

theorem one (b x) : uniqueName (own b x) :=
  ⟨x,rfl,fun _ e => e⟩

theorem position (i b x) (d : x ≠ person b) : ¬target i (own b x) := by
  cases i with
  | word => exact fun g => d (Eq.symm g)
  | full => exact fun g => d (Eq.symm g.1)

theorem win (i b) (a : answer b) : target i (own b (person b)) := by
  cases i
  · rfl
  · exact ⟨rfl,a⟩

variable (v : Key → Prop)
abbrev rest := fun i => v (some i)
theorem complete :
    (pays (rest v) ∧ v none ↔ supported .word v) ∧
    ((∀ i, rest v i) ∧ v none ↔ supported .full v) := by
  constructor
  · simp [pays,rest,supported,price,bareSet,and_comm]
  · constructor
    · rintro ⟨h,n⟩ (_|i) _
      · exact n
      · exact h i
    · exact fun h => ⟨fun i => h _ (numbers.2.2.2.2.2 (some i)),h _ (.head _)⟩

theorem mark {h : Hearing} (g : see h.body = rest v) (e : transfer h ↔ v none) :
    observe h = v := by
  funext i
  cases i with
  | none => exact propext e
  | some i => exact congrFun g i

theorem unbound (i) (q : Prop) (no : ¬v none) :
    ∃ h, uniqueName h ∧ observe h = v ∧ (target i h ↔ q) := by
  obtain ⟨a,g,y,x,d,k⟩ := peer (rest v)
  by_cases u : q
  · have t : ¬transfer (own a (person a)) := fun r => d (r _ k)
    exact ⟨_,one _ _,mark _ (h := own a (person a)) g (iff_of_false t no),
      iff_of_true (win i a y) u⟩
  · have t : ¬transfer (own a x) := fun r => d (Eq.symm (r _ y.2))
    exact ⟨_,one _ _,mark _ (h := own a x) g (iff_of_false t no),
      iff_of_false (position i a x d) u⟩

theorem opposite (i) (g : ¬supported i v) (t : v none) :
    ∃ h, uniqueName h ∧ observe h = v ∧ ¬target i h := by
  obtain ⟨a,s,k,⟨x,d⟩,p,y⟩ := least (rest v)
  cases i with
  | word =>
    have no : ¬granted a (person a) := fun u => g ((complete _).1.mp ⟨p.mp u,t⟩)
    have zero : transfer (own a x) := by
      intro z f
      have eq := k z f
      exact (no (eq ▸ f)).elim
    exact ⟨_,one _ _,mark _ (h := own a x) s (iff_of_true zero t),position .word a x d⟩
  | full =>
    exact ⟨_,one _ _,mark _ (h := own a (person a)) s (iff_of_true k t),
      fun u => g ((complete _).2.mp ⟨y.mp u.2,t⟩)⟩

theorem paired (i) (q : Prop) :
    (∃ h, uniqueName h ∧ observe h = v ∧ (target i h ↔ q)) ↔
      (supported i v → q) := by
  constructor
  · rintro ⟨h,_,rfl,e⟩ g
    exact e.mp (prove _ _ g)
  · intro k
    by_cases t : v none
    · by_cases a : q
      · obtain ⟨w,s,y,n⟩ := positive (rest v)
        exact ⟨_,one _ _,mark _ (h := own w (person w)) s (iff_of_true n t),
          iff_of_true (win _ _ y) a⟩
      · obtain ⟨h,m,s,n⟩ := opposite v i (fun u => a (k u)) t
        exact ⟨h,m,s,iff_of_false n a⟩
    · exact unbound v i q t

theorem exact (i) (q : Prop) :
    (∃ h, observe h = v ∧ (target i h ↔ q)) ↔ (supported i v → q) := by
  constructor
  · rintro ⟨h,rfl,u⟩ g
    exact u.mp (prove _ _ g)
  · intro h
    obtain ⟨a,_,g,e⟩ := (paired v i q).mpr h
    exact ⟨a,g,e⟩

theorem alias (i) (background : (Key → Prop) → Prop) :
    (∃ m : (Key → Prop) → Prop, ∀ h, uniqueName h → background (observe h) →
       (m (observe h) ↔ target i h)) ↔
    (∀ x, background x → supported i x) := by
  constructor
  · rintro ⟨m,g⟩ x k
    apply Classical.byContradiction
    intro no
    obtain ⟨a,u,r,y⟩ := (paired x i True).mpr (fun _ => trivial)
    obtain ⟨b,w,s,z⟩ := (paired x i False).mpr no
    have h1 := (g a u (r.symm ▸ k)).mpr (y.mpr trivial)
    have h2 := g b w (s.symm ▸ k)
    rw [r] at h1
    rw [s] at h2
    exact z.mp (h2.mp h1)
  · exact fun h => ⟨fun _ => True, fun b _ k => iff_of_true trivial (prove _ b (h _ k))⟩

end Basis.Named
