import Eidos.Bearer

/-! Recover dependence of presence from scenarios. This relation is implication,
not efficient causation, explanation or chronological priority. -/
namespace Eidos.Support
open Bearer
universe u v
variable {X : Type u} {W : Type v} {V : W → X → Prop} {x y z : X}
def Needs (V : W → X → Prop) (x y : X) := ∀ w, V w x → V w y
def Profile (V : W → X → Prop) (x : X) (w : W) := V w x
def Same (V : W → X → Prop) (x y : X) := Needs V x y ∧ Needs V y x
def Wider (V : W → X → Prop) (x y : X) := Needs V x y ∧ ¬ Needs V y x
def Shared (V : W → X → Prop) := ∀ x y, ∃ z, Needs V x z ∧ Needs V y z
def Climb (V : W → X → Prop) (a : Nat → X) := ∀ n, Wider V (a n) (a (n+1))
def Summit (V : W → X → Prop) (x : X) := ∀ y, ¬ Wider V x y
def Ground (V : W → X → Prop) (x : X) := ∀ y, Needs V y x
abbrev Core (V : W → X → Prop) := {x // Always V x}

theorem chain (a : Needs V x y) (b : Needs V y z) : Needs V x z :=
  fun w hx => b w (a w hx)

theorem profiles (x y) : Same V x y ↔ Profile V x = Profile V y := by
  constructor
  · rintro ⟨a,b⟩
    exact funext fun w => propext ⟨a w,b w⟩
  · intro h
    exact ⟨fun w => (Iff.of_eq (congrFun h w)).mp,fun w => (Iff.of_eq (congrFun h w)).mpr⟩

theorem ground (fill : Filled V) (x) : Ground V x ↔ Always V x := by
  constructor
  · intro h w
    obtain ⟨y,r⟩ := fill w
    exact h y w r
  · exact fun h _ w _ => h w

theorem prevailing (h : Shared V) (x) : Summit V x ↔ Ground V x := by
  constructor
  · intro s y
    obtain ⟨z,a,b⟩ := h x y
    have zx : Needs V z x := Classical.byContradiction fun n => s z ⟨a,n⟩
    exact chain b zx
  · exact fun g y t => t.2 (g y)

theorem climb_from (r : ∀ x, ∃ y, Wider V x y) (x) :
    ∃ a, a 0 = x ∧ Climb V a := by
  let step (x) := Classical.choose (r x)
  let a (n : Nat) : X := Nat.rec (motive := fun _ => X) x (fun _ y => step y) n
  exact ⟨a,rfl,fun n => Classical.choose_spec (r (a n))⟩

theorem either (fill : Filled V) (h : Shared V) (x) :
    (∃ y, Always V y) ∨ ∃ a, a 0 = x ∧ Climb V a := by
  by_cases g : ∃ y, Always V y
  · exact .inl g
  · right
    apply climb_from
    intro z
    apply Classical.byContradiction
    intro no
    have top : Summit V z := fun y w => no ⟨y,w⟩
    exact g ⟨z,(ground fill z).mp ((prevailing h z).mp top)⟩

theorem criterion (fill : Filled V) (e : Nonempty X) (stop : ¬ ∃ a, Climb V a) :
    Nonempty (Core V) ↔ Shared V := by
  constructor
  · rintro ⟨⟨r,a⟩⟩ x y
    exact ⟨r,(ground fill r).mpr a x,(ground fill r).mpr a y⟩
  · intro h
    obtain ⟨x⟩ := e
    rcases either fill h x with ⟨y,g⟩|⟨a,_,c⟩
    · exact ⟨⟨y,g⟩⟩
    · exact False.elim (stop ⟨a,c⟩)

theorem one_profile (h : Nonempty (Core V)) :
    One (fun p => ∃ r : Core V, p = Profile V r.val) := by
  obtain ⟨r⟩ := h
  refine ⟨_,⟨r,rfl⟩,?_⟩
  rintro _ ⟨x,rfl⟩
  exact funext fun w => propext ⟨fun _ => r.property w,fun _ => x.property w⟩

theorem individuals (h : Nonempty (Core V)) :
    One (Always V) ↔ ∀ a b : Core V, a = b := by
  constructor
  · rintro ⟨x,_,u⟩ a b
    exact Subtype.ext ((u _ a.property).trans (u _ b.property).symm)
  · intro s
    obtain ⟨x⟩ := h
    exact ⟨_,x.property,fun y hy => congrArg Subtype.val (s ⟨y,hy⟩ x)⟩

theorem collapse (a : Always V x) :
    (∀ y, Needs V x y) ↔ (∀ y, Always V y) :=
  ⟨fun h y w => h y w (a w),fun h y w _ => h y w⟩

end Eidos.Support
