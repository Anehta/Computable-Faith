import Arche.Cuts
import Arche.Relay

namespace Arche.Network
open Ground Bottleneck Selection Cuts Relay Relay.Station

universe u
variable {I : Type u}

theorem aligns (g : I) :
    Carries (Hit (wire g) origin human publicEnd) (actor g) := by
  apply (exact_person (src g) ⟨terminal g,g,rfl⟩).mpr
  refine ⟨gate g,terminal g,⟨g,rfl⟩,_,short g g,?_⟩
  rintro _ ⟨i,rfl⟩ (a|a|a)
  · cases a
  · exact a
  · cases a

/-- A single common marked vertex does not suffice for duality. In
this example there are two observers. Count them too as marked, so
that every route meets a second marked vertex, not always the same one. -/
def more (x : Station Bool) := human x ∨ publicEnd x

theorem one (g : Bool) : Unique (Gate (wire g) origin more publicEnd) := by
  refine ⟨actor g,⟨Or.inl ⟨g,rfl⟩,(gate g).2⟩,?_⟩
  rintro x ⟨h,needed⟩
  rcases h with person|⟨i,rfl⟩
  · exact unique_gate g ⟨person,needed⟩
  have a := needed (terminal (!i)) ⟨_,rfl⟩ _ (short g (!i))
  rcases a with e|e|e
  · cases e
  · cases e
  · have bad := Station.terminal.inj e
    cases i <;> cases bad

theorem both_teams (g : Bool) :
    Hit (wire g) origin more publicEnd (Only (actor g)) ∧
    Hit (wire g) origin more publicEnd (fun i => ¬Only (actor g) i) := by
  constructor
  · exact (presence (src g) ⟨terminal g,g,rfl⟩).mpr ⟨Or.inl ⟨g,rfl⟩,(gate g).2⟩
  · rintro x ⟨i,rfl⟩ s path
    exact ⟨terminal i,Or.inr ⟨i,rfl⟩,path.start,fun e => by cases e⟩

theorem weaker (g : Bool) :
    Unique (Gate (wire g) origin more publicEnd) ∧
    ¬ Dual (Hit (wire g) origin more publicEnd) :=
  ⟨one g,fun d => (d _).mp (both_teams g).2 (both_teams g).1⟩

end Arche.Network
