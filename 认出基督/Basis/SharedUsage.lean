import Std
/-! The cases can be uses in texts, concrete people, or both.
Only positive evidence is ordered. First isolate the cost of applying
one meaning across two domains. No title or person occurs here. -/
namespace Basis.Transfer
set_option maxHeartbeats 6200000
set_option maxRecDepth 6500

abbrev Profile (F : Type) := F → Prop
variable {F I : Type}
def incl (a b : Profile F) := ∀ s, a s → b s
def upward (m : Profile F → Prop) := ∀ a b, incl a b → m a → m b

theorem reflexive (a : Profile F) : incl a a := fun _ => id
theorem extend {a b c : Profile F} (p : incl a b) (q : incl b c) :
    incl a c := fun i u => q i (p i u)

variable (p : I → Profile F) (scope label : I → Prop)
def transport := ∀ i j, scope i → scope j → label i → incl (p i) (p j) → label j
def shared := ∃ m : Profile F → Prop, upward m ∧ ∀ i, scope i → (label i ↔ m (p i))
def closure (a : Profile F) := ∃ i, scope i ∧ label i ∧ incl (p i) a

theorem more : upward (closure p scope label) := by
  rintro _ _ ab ⟨i,s,y,h⟩
  exact ⟨i,s,y,extend h ab⟩

theorem meaning : transport p scope label ↔ shared p scope label := by
  constructor
  · intro h
    refine ⟨_,more p scope label,?_⟩
    exact fun i s => ⟨fun y => ⟨i,s,y,reflexive _⟩,fun ⟨j,a,b,u⟩ => h _ _ a s b u⟩
  · rintro ⟨m,u,h⟩ i j a b y k
    exact (h j b).mpr (u _ _ k ((h i a).mp y))

def source (p : I → Profile F) (a : Profile F) (s : I → Prop) :=
  ∀ m : Profile F → Prop, upward m → (∀ i, s i → m (p i)) → m a

theorem known (a : Profile F) :
    source p a label ↔ ∃ i, label i ∧ incl (p i) a := by
  constructor
  · intro g
    obtain ⟨i,_,z,h⟩ := g _ (more p (fun _ => True) label)
      (fun i h => ⟨i,trivial,h,reflexive _⟩)
    exact ⟨i,z,h⟩
  · rintro ⟨i,z,h⟩ m u g
    exact u _ _ h (g i z)

/- Open records. Lower and upper bounds for each side are
independent. Being unreported never by itself proves absence. -/
variable (q : I → Profile F) (a b : Profile F)
def inside (u v : Profile F) (x : Profile F) := incl u x ∧ incl x v
def completions (p q : I → Profile F) (r : I → Profile F) :=
  ∀ i, inside (p i) (q i) (r i)

theorem allCompletions (g : ∀ i, incl (p i) (q i)) (k : incl a b) :
    (∀ r x, completions p q r → inside a b x → source r x label) ↔
      ∃ i, label i ∧ incl (q i) a := by
  constructor
  · exact fun h => (known _ _ _).mp
      (h q a (fun i => ⟨g i,reflexive _⟩) ⟨reflexive _,k⟩)
  · rintro ⟨i,t,u⟩ r x s e
    exact (known _ _ _).mpr ⟨i,t,extend (s i).2 (extend u e.1)⟩

theorem someCompletion (g : ∀ i, incl (p i) (q i)) (k : incl a b) :
    (∃ r x, completions p q r ∧ inside a b x ∧ source r x label) ↔
      ∃ i, label i ∧ incl (p i) b := by
  constructor
  · rintro ⟨r,x,t,u,e⟩
    obtain ⟨i,z,l⟩ := (known _ _ _).mp e
    exact ⟨i,z,extend (t i).1 (extend l u.2)⟩
  · exact fun y => ⟨p,b,fun i => ⟨reflexive _,g i⟩,⟨k,reflexive _⟩,(known _ _ _).mpr y⟩

end Basis.Transfer
