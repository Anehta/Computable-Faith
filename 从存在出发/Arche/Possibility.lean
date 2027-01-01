import Arche.Dependence

/-!
'Necessary' here means present in every situation in a specified class.
The class may contain an empty situation. Availability of a thing must be
distinguished from the host type used to specify possible things.
-/
namespace Arche.Possibility
open Ground

universe u v
variable {X : Type u} {W : Type v}

def Full (live : W → X → Prop) := ∀ w, ∃ x, live w x
def Requires (e : X → X → Prop) (live : W → X → Prop) :=
  ∀ w x y, e x y → live w x → live w y
def Necessary (live : W → X → Prop) (x : X) := ∀ w, live w x

variable {e : X → X → Prop} {live : W → X → Prop} {r : X}

theorem unavoidable (s : Source e r) (law : Requires e live) (w : W) :
    live w r ↔ ∃ x, live w x :=
  ⟨fun h => ⟨r,h⟩,fun ⟨x,yes⟩ => (s.2 x).along (law w) yes⟩

theorem necessary_iff (s : Source e r) (law : Requires e live) :
    Necessary live r ↔ Full live :=
  ⟨fun h w => ⟨r,h w⟩, fun h w => (unavoidable s law w).mpr (h w)⟩

/-- The stronger modal input is not silently inferred from one actual fact. -/
theorem one_necessary_source {here : W} (now : ∃ x, live here x)
    (laws : Laws e) (req : Requires e live) (worlds : Full live) :
    Unique (fun x => Source e x ∧ Necessary live x) := by
  obtain ⟨x,_⟩ := now
  obtain ⟨a,root,only⟩ := one_source ⟨x⟩ laws
  exact ⟨a,⟨root,(necessary_iff root req).mpr worlds⟩,fun y h => only y h.1⟩

/-- Quantify over *all* prerequisite-closed contexts, including single
dependency cones. The induced order of indispensable presence is exact. -/
def Needed (e : X → X → Prop) (x y : X) :=
  ∀ active : X → Prop, (∀ a b, e a b → active a → active b) → active x → active y

theorem path_characterization (x y : X) : Needed e x y ↔ Path e x y :=
  ⟨fun h => h (fun z => Path e x z) (fun _ _ a p => p.append (Path.one a)) (.stay _),
    fun path _ step v => path.along step v⟩

theorem robust_necessity {a : X} (s : Source e a) (x : X) :
    (∀ active : X → Prop, (∀ i j, e i j → active i → active j) →
      (∃ i, active i) → active x) ↔ x = a := by
  constructor
  · intro all
    have p : Path e a x := (path_characterization _ _).mp
      (fun _ h yes => all _ h ⟨a,yes⟩)
    exact (pinned s.1 p).symm
  · rintro rfl _ h ⟨i,hi⟩
    exact (s.2 i).along h hi

/-- An empty alternative defeats absolute necessity though there is
precisely one actual being and all dependency laws are satisfied. -/
theorem no_modal_shortcut :
    ∃ (g : Unit → Unit → Prop) (l : Bool → Unit → Prop),
      Laws g ∧ Requires g l ∧ (∃ a, l true a) ∧ ¬ ∃ a, Necessary l a := by
  refine ⟨fun _ _ => False,fun w _ => w = true,⟨?_,?_,?_⟩,
    fun _ _ _ h => False.elim h,⟨(),rfl⟩,?_⟩
  · exact rank (ρ := fun _ => 0) (fun _ _ h => False.elim h)
  · exact fun _ _ _ h => False.elim h
  · intro x y; cases x; cases y; exact .stay _
  · rintro ⟨_,h⟩; exact Bool.noConfusion (h false)

theorem shifting : Full (fun w x : Bool => x = w) ∧
    ¬ ∃ a, Necessary (fun w x : Bool => x = w) a :=
  ⟨fun w => ⟨w,rfl⟩,fun ⟨_,all⟩ => Bool.noConfusion ((all false).symm.trans (all true))⟩

/-- A dependency-free route to a *common* bearer. Some possibility has
only finitely many occupants. The omissions of any two possibilities can
be combined without introducing a new occupant. No unique bearer follows. -/
def MergeOmissions (l : W → X → Prop) :=
  ∀ v w, ∃ u, ∀ x, l u x → l v x ∧ l w x

def SmallWorld (l : W → X → Prop) :=
  ∃ w : W, ∃ xs : List X, ∀ x, l w x → x ∈ xs

theorem common_by_omission (worlds : Full live) (merge : MergeOmissions live)
    (tiny : SmallWorld live) : ∃ x, Necessary live x := by
  obtain ⟨w,xs,finite⟩ := tiny
  apply Classical.byContradiction
  intro no
  have excludeList (ys : List X) : ∃ v, ∀ x, live v x → live w x ∧ x ∉ ys := by
    induction ys with
    | nil => exact ⟨w,fun _ h => ⟨h,by simp⟩⟩
    | cons a ys ih =>
      obtain ⟨v,sub⟩ := ih
      have miss : ∃ t, ¬live t a := by
        apply Classical.byContradiction
        exact fun never => no ⟨a,fun t => Classical.byContradiction fun n => never ⟨t,n⟩⟩
      obtain ⟨t,nt⟩ := miss
      obtain ⟨u,ok⟩ := merge v t
      refine ⟨u,fun x h => ⟨(sub x (ok x h).1).1,?_⟩⟩
      intro mem
      rcases List.mem_cons.mp mem with eq | tail
      · exact nt (eq ▸ (ok x h).2)
      · exact (sub x (ok x h).1).2 tail
  obtain ⟨u,none⟩ := excludeList xs
  obtain ⟨z,hz⟩ := worlds u
  exact (none z hz).2 (finite z (none z hz).1)

theorem endless_loss :
    Full (fun w x : Nat => w ≤ x) ∧ MergeOmissions (fun w x : Nat => w ≤ x) ∧
    ¬ ∃ a, Necessary (fun w x : Nat => w ≤ x) a := by
  refine ⟨fun w => ⟨w,Nat.le_refl _⟩,fun v w => ⟨max v w,?_⟩,?_⟩
  · intro x h; omega
  · rintro ⟨a,h⟩
    exact Nat.not_succ_le_self a (h (a+1))

theorem indistinguishable_doubles :
    ∃ l : Unit → Bool → Prop, Full l ∧ MergeOmissions l ∧ SmallWorld l ∧
      Necessary l true ∧ Necessary l false :=
  ⟨fun _ _ => True,fun _ => ⟨true,trivial⟩,fun _ _ => ⟨(),fun _ _ => ⟨trivial,trivial⟩⟩,
    ⟨(),[false,true],by intro x _; cases x <;> simp⟩, fun _ => trivial,fun _ => trivial⟩

end Arche.Possibility
