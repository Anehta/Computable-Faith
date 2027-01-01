import Arche.Possibility

/-!
The states below are mathematical records. A decoder may exist without
being effective or being used by a subject. No primitive 'knows' or
'wills' predicate is assigned to the first element.
-/
namespace Arche.Info
open Ground
universe u v w t
variable {X : Type u} {W : Type v} {V : Type w} {A : Type t}

def Determined (e : X → X → Prop) (state : X → W → V) :=
  ∀ x, ¬ Free e x → ∀ a b, (∀ y, e x y → state y a = state y b) → state x a = state x b

def Distinguishes (state : X → W → V) :=
  ∀ a b, (∀ x, state x a = state x b) → a = b

def Initiates (e : X → X → Prop) (state : X → W → V) (x : X) :=
  ∃ a b, (∀ y, e x y → state y a = state y b) ∧ state x a ≠ state x b

def Readable (signal : W → V) (fact : W → Prop) :=
  ∃ decoder : V → Prop, ∀ w, decoder (signal w) ↔ fact w

def Complete (signal : W → V) := ∀ fact, Readable signal fact

def CanSet (signal : W → V) (run : A → W) :=
  ∀ w, ∃ a, signal (run a) = signal w

def CanAchieve (run : A → W) :=
  ∀ p : W → Prop, (∃ w, p w) → ∃ a, p (run a)

variable {e : X → X → Prop} {state : X → W → V} {r : X}

theorem readable_iff (s : W → V) (p : W → Prop) :
    Readable s p ↔ ∀ a b, s a = s b → (p a ↔ p b) := by
  constructor
  · rintro ⟨d,h⟩ a b eq
    exact (h a).symm.trans ((iff_of_eq (congrArg d eq)).trans (h b))
  · intro same
    refine ⟨fun v => ∃ w, s w = v ∧ p w,fun w => ⟨?_,fun h => ⟨w,rfl,h⟩⟩⟩
    rintro ⟨u,eq,h⟩
    exact (same u w eq).mp h

theorem complete_iff (s : W → V) : Complete s ↔ Inj s := by
  constructor
  · intro h a b eq
    exact ((readable_iff s (fun t => a = t)).mp (h _) a b eq).mp rfl
  · intro unique p
    exact (readable_iff s p).mpr fun _ _ e => iff_of_eq (congrArg p (unique e))

/-- A local law, one finite neighbourhood at a time where the graph is
locally finite. The result also allows infinite branching. -/
theorem propagate (wf : Ends e) (src : Source e r) (law : Determined e state)
    {a b : W} (eq : state r a = state r b) (x : X) : state x a = state x b := by
  induction x using wf.induction with
  | h x ih =>
    by_cases f : Free e x
    · rw [(unique_primitive src _).mp f]
      exact eq
    exact law x f a b ih

theorem source_criterion (wf : Ends e) (src : Source e r) (law : Determined e state) :
    Complete (state r) ↔ Distinguishes state := by
  rw [complete_iff]
  exact ⟨fun only _ _ same => only (same _),fun sep _ _ eq =>
    sep _ _ (propagate wf src law eq)⟩

/-- Independence from immediate prerequisites means counterfactual
variation, not deliberation or authorship. -/
theorem first_difference (wf : Ends e) (src : Source e r) (law : Determined e state)
    (varies : ∃ x a b, state x a ≠ state x b) (z : X) :
    Initiates e state z ↔ z = r := by
  constructor
  · rintro ⟨a,b,same,ne⟩
    apply (unique_primitive src z).mp
    exact fun y h => ne (law z (fun free => free y h) a b same)
  · rintro rfl
    obtain ⟨x,a,b,ne⟩ := varies
    exact ⟨a,b,fun y h => False.elim (src.1 y h),fun eq =>
      ne (propagate wf src law eq x)⟩

theorem frozen (wf : Ends e) (src : Source e r) (law : Determined e state)
    (fixed : ∀ a b, state r a = state r b) :
    ∀ x a b, state x a = state x b := fun _ a b => propagate wf src law (fixed a b) _

theorem powers (s : W → V) (read : Complete s) (run : A → W) :
    CanAchieve run ↔ CanSet s run := by
  constructor
  · intro goals w
    exact goals (fun t => s t = s w) ⟨w,rfl⟩
  · rintro set p ⟨w,pw⟩
    obtain ⟨a,eq⟩ := set w
    exact ⟨a,((complete_iff s).mp read eq).symm ▸ pw⟩

theorem signal_not_control :
    ∃ (s : Bool → Bool) (a b : Bool → Bool),
      Complete s ∧ CanAchieve a ∧ ¬CanAchieve b :=
  ⟨id,id,fun _ => false,(complete_iff _).mpr (fun ⦃_ _⦄ h => h),
    fun _ h => h, fun all => by
      obtain ⟨_,bad⟩ := all (fun w => w = true) ⟨true,rfl⟩
      exact Bool.noConfusion bad⟩

/-- A code book indexed only by the states cannot internally list *all*
their subsets. This is about representation, not a denial of knowledge. -/
theorem internal_limit (eval : V → V → Prop) :
    ∃ p : V → Prop, ∀ code, ¬∀ v, eval code v ↔ p v := by
  refine ⟨fun v => ¬ eval v v,fun c all => ?_⟩
  have diag : eval c c ↔ ¬eval c c := all c
  have n : ¬eval c c := fun h => (diag.mp h) h
  exact n (diag.mpr n)

/-- An irreducible event at a dependent defeats reconstruction from an
unchanging root. Even if the family of records distinguishes all worlds. -/
def pair (x y : Bool) := x = true ∧ y = false
def loose (x w : Bool) := if x then w else false

theorem two_laws : Laws pair := by
  have base : Source pair false := by
    refine ⟨fun _ h => Bool.noConfusion h.1,?_⟩
    intro x; cases x
    · exact .stay _
    · exact Path.one ⟨rfl,rfl⟩
  refine ⟨rank (ρ := fun x => if x then 1 else 0) ?_,
    (conditions base).2,(conditions base).1⟩
  rintro x y ⟨rfl,rfl⟩
  decide

theorem need_local_law :
    Laws pair ∧ Source pair false ∧ Distinguishes loose ∧
    ¬ Determined pair loose ∧ ¬ Complete (loose false) := by
  have h : Source pair false :=
    ⟨fun _ f => Bool.noConfusion f.1,by
      intro x; cases x
      · exact .stay _
      · exact Path.one ⟨rfl,rfl⟩⟩
  have sep : Distinguishes loose := fun _ _ all => all true
  have n : ¬Complete (loose false) :=
    fun c => Bool.noConfusion ((complete_iff _).mp c (x := false) (y := true) rfl)
  exact ⟨two_laws,h,sep,fun law => n ((source_criterion two_laws.ends h law).mpr sep),n⟩

end Arche.Info
