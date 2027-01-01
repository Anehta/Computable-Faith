import Std

/-!
Induction from usage, with a precise restriction on the possible meanings.
A profile is a set of attributed features. An unknown reading is represented
by the set of tests it requires, fixed without consulting a candidate.
An empty criterion is allowed, but never influences the universal answer.
A "missing" attribution in one report is not a denial about the world.
-/
namespace Basis.Criteria

abbrev Profile (F : Type) := F → Prop
variable {F I J : Type}
def below (x y : Profile F) := ∀ f, x f → y f
def meet (p q : Profile F) : Profile F := fun f => p f ∧ q f
def core (p : I → Profile F) : Profile F := fun f => ∀ i, p i f
def fits (p : I → Profile F) (rule : Profile F) := ∀ i, below rule (p i)
def robust (p : I → Profile F) (candidate : Profile F) :=
  ∀ rule, fits p rule → below rule candidate

theorem sufficient (p : I → Profile F) : fits p (core p) :=
  fun i _ h => h i

theorem boundary (p : I → Profile F) (x : Profile F) :
    robust p x ↔ below (core p) x :=
  ⟨fun h => h _ (sufficient p),fun h _ ok f a => h _ (fun i => ok i f a)⟩

/-- A failure has a one-feature certificate. -/
theorem objection (p : I → Profile F) (x : Profile F) :
    ¬ robust p x ↔ ∃ f, (∀ i, p i f) ∧ ¬x f := by
  rw [boundary]
  constructor
  · intro n
    apply Classical.byContradiction
    intro no
    exact n (fun f h => Classical.byContradiction (fun bad => no ⟨f,h,bad⟩))
  · rintro ⟨f,h,bad⟩ cover
    exact bad (cover f h)

def survives (p : I → Profile F) (neg : J → Profile F) (r : Profile F) :=
  fits p r ∧ ∀ j, ¬ below r (neg j)

theorem countertests (p : I → Profile F) (neg : J → Profile F)
    (ok : ∃ r, survives p neg r) : survives p neg (core p) := by
  obtain ⟨r,h,n⟩ := ok
  exact ⟨sufficient p, fun j inc => n j (fun f a => inc f (fun i => h i f a))⟩

/-- Compatible negative labels constrain particular rules but cannot force
an extra positive on top of the most restrictive fitting conjunction. -/
theorem negatives (p : I → Profile F) (neg : J → Profile F)
    (ok : ∃ r, survives p neg r) (x : Profile F) :
    (∀ r, survives p neg r → below r x) ↔ robust p x :=
  ⟨fun g => (boundary p x).mpr (g _ (countertests p neg ok)),fun h r k => h r k.1⟩

def unrestricted (p : I → Profile F) (x : Profile F) :=
  ∀ word : Profile F → Prop, (∀ i, word (p i)) → word x

theorem arbitrary (p : I → Profile F) (x : Profile F) :
    unrestricted p x ↔ ∃ i, p i = x := by
  constructor
  · exact fun h => h (fun a => ∃ i, p i = a) (fun i => ⟨i,rfl⟩)
  · rintro ⟨i,rfl⟩ _ h
    exact h i

def upward (word : Profile F → Prop) :=
  ∀ {u v}, below u v → word u → word v
def together (word : Profile F → Prop) :=
  ∀ {u v}, word u → word v → word (meet u v)

/-- Without preservation under intersections the sharp criterion changes. -/
theorem monotone (p : I → Profile F) (x : Profile F) :
    (∀ word, upward word → (∀ i, word (p i)) → word x) ↔ ∃ i, below (p i) x := by
  constructor
  · intro h
    refine h (fun a => ∃ i, below (p i) a) ?_ (fun i => ⟨i,fun _ f => f⟩)
    rintro u v uv ⟨i,m⟩
    exact ⟨i,fun f a => uv f (m f a)⟩
  · rintro ⟨i,m⟩ word h g
    exact h m (g i)

theorem two (p q x : Profile F) :
    (∀ word, upward word → together word → word p → word q → word x) ↔
      below (meet p q) x := by
  constructor
  · intro g
    exact g (below (meet p q)) (fun {_ _} uv h i m => uv i (h i m))
      (fun {_ _} i j f k => ⟨i f k,j f k⟩) (fun _ h => h.1) (fun _ h => h.2)
  · exact fun m _ up both a b => up m (both a b)

def both (p q : Profile F) : Bool → Profile F
  | false => p
  | true => q

theorem meet_pair (p q : Profile F) (f : F) :
    core (both p q) f ↔ meet p q f := by
  constructor
  · exact fun h => ⟨h false,h true⟩
  · rintro ⟨a,b⟩ i
    cases i
    · exact a
    · exact b

/-- Release an unknown in any of the three ports. Pessimistic completion
of the examples is to add every possible common demand. A candidate has
to meet it with its guaranteed features alone. -/
def between (lo hi x : Profile F) := below lo x ∧ below x hi

def stable (lo hi : I → Profile F) (yes maybe : Profile F) :=
  ∀ (p : I → Profile F) (x : Profile F), (∀ i, between (lo i) (hi i) (p i)) →
    between yes maybe x → robust p x

theorem uncertain (lo hi : I → Profile F) (yes maybe : Profile F)
    (bounds : ∀ i, below (lo i) (hi i)) (honest : below yes maybe) :
    stable lo hi yes maybe ↔ below (core hi) yes := by
  constructor
  · intro h
    exact (boundary _ _).mp <| h hi yes (fun i => ⟨bounds i,fun _ a => a⟩)
      ⟨fun _ a => a,honest⟩
  · intro cover p x b h
    exact (boundary _ _).mpr (fun f ok => h.1 f
      (cover f (fun i => (b i).2 f (ok i))))

/-- Even after all profiles have been fixed, applying a title to an
actual person needs an interpretation into the new domain. -/
theorem no_world {X : Type} (p : I → Profile F) (x : Profile F)
    (h : robust p x) (person : X) (b : Prop) :
    ∃ actual : X → Prop, robust p x ∧ (actual person ↔ b) :=
  ⟨fun _ => b,h,Iff.rfl⟩

end Basis.Criteria
