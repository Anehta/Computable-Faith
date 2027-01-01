import Basis.Reasons

/-!
This part is written without a theology type or any distinguished person.
What can a set of equations between office names force? The path criterion
works for infinite name sets. It reads no statement about any person's
identity. A separating interpretation is constructed whenever it fails.
-/
namespace Basis.Chain

variable {N R X : Type}
inductive Path (E : N → N → Prop) : N → N → Prop
  | stay (x) : Path E x x
  | edge {x y} : E x y → Path E x y
  | back {x y} : Path E x y → Path E y x
  | thenGo {x y z} : Path E x y → Path E y z → Path E x z

def agrees (E : N → N → Prop) (name : N → R) :=
  ∀ i j, E i j → name i = name j

theorem equal {E : N → N → Prop} {i j : N} {name : N → R}
    (h : Path E i j) (ok : agrees E name) : name i = name j := by
  induction h with
  | stay => rfl
  | edge a => exact ok _ _ a
  | back _ ih => exact ih.symm
  | thenGo _ _ ih jh => exact ih.trans jh

def side (E : N → N → Prop) (i : N) (j : N) := Path E i j

theorem separates (E : N → N → Prop) (i : N) : agrees E (side E i) := by
  intro u v h
  apply propext
  exact ⟨fun a => Path.thenGo a (.edge h),fun a => Path.thenGo a (.back (.edge h))⟩

theorem complete (E : N → N → Prop) (i j : N) :
    (∀ (R : Type) (name : N → R), agrees E name → name i = name j) ↔ Path E i j := by
  constructor
  · intro h
    exact Eq.mp (h _ _ (separates E i)) (Path.stay i)
  · exact fun p _ _ ok => equal p ok

/-- A title by description. A seat can be empty. Anyone in the entire
population X, not just the current list of candidates, can occupy it. -/
def finalHolder (roll : R → Nat → Option X) (r : R) (x : X) :=
  Warrant.tenure (roll r) x

def identified (roll : R → Nat → Option X) (r : R) (x : X) :=
  finalHolder roll r x ∧ ∀ y, finalHolder roll r y → y = x

theorem unique (roll : R → Nat → Option X) (r : R) (x : X) :
    identified roll r x ↔ finalHolder roll r x :=
  ⟨And.left,fun h => ⟨h,fun _ q => Warrant.eventually_one q h⟩⟩

/-- The same evidence about one seat forces the description at the
other for every office register exactly when the two names are joined. -/
theorem recognition (E : N → N → Prop) (a b : N) :
    (∀ (R X : Type) (name : N → R) (roll : R → Nat → Option X) (x : X),
      agrees E name → finalHolder roll (name b) x → identified roll (name a) x) ↔
      Path E a b := by
  constructor
  · intro h
    classical
    let roll : Prop → Nat → Option Unit := fun p _ => if p then none else some ()
    apply Classical.byContradiction
    intro no
    have seen : finalHolder roll (side E a b) () :=
      ⟨0,fun _ _ => by simp [roll,side,no]⟩
    obtain ⟨⟨t,held⟩,_⟩ := h _ _ _ _ _ (separates E a) seen
    have impossible := held t (Nat.le_refl t)
    simp [roll,side,Path.stay] at impossible
  · intro path _ _ name roll x ok h
    rw [equal path ok, unique]
    exact h

/-- A separation with no facts about the candidate in the equations. -/
theorem equations_say_nothing (E : N → N → Prop) (a : N) (truth : Prop) :
    ∃ (R : Type) (name : N → R) (roll : R → Nat → Option Bool),
      agrees E name ∧ (identified roll (name a) true ↔ truth) := by
  classical
  let roll : Unit → Nat → Option Bool := fun _ _ => if truth then some true else none
  refine ⟨Unit,fun _ => (),roll,fun _ _ _ => rfl,?_⟩
  rw [unique]
  constructor
  · rintro ⟨n,h⟩
    have := h n (Nat.le_refl n)
    simpa [roll] using this
  · exact fun h => ⟨0,fun _ _ => by simp [roll,h]⟩

end Basis.Chain
