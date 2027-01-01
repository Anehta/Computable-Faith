import Logos.Modal

/-!
Metaphysical dependence is not temporal precedence. The sufficient-reason
schema below applies to actually existing contingents and demands a distinct
actual ground. Necessary existence (a single object at all worlds) is not
the same as order-theoretic minimality.
-/
namespace Logos.Ground
open Origin

universe u v
variable {X : Type u} {W : Type v}

def Strict (o : Order X) (a b : X) := o.before a b ∧ a ≠ b
def Independent (o : Order X) (b : X) := ∀ a, o.before a b → a = b
def Necessary (existsAt : W → X → Prop) (x : X) := ∀ w, existsAt w x

def Reason (o : Order X) (existsAt : W → X → Prop) (here : W) :=
  ∀ x, existsAt here x → ¬ Necessary existsAt x →
    ∃ y, existsAt here y ∧ Strict o y x

variable {o : Order X} {existsAt : W → X → Prop} {here : W}

/-- A ranking of explanatory priority without an infinite descent suffices.
There may be many necessary objects and no common ground. -/
theorem necessary_below (wf : WellFounded (Strict o)) (psr : Reason o existsAt here)
    (x : X) (real : existsAt here x) :
    ∃ y, Necessary existsAt y ∧ o.before y x := by
  induction x using wf.induction with
  | h x ih =>
    by_cases n : Necessary existsAt x
    · exact ⟨x,n,o.refl x⟩
    · obtain ⟨a,ha,e⟩ := psr x real n
      obtain ⟨y,ny,step⟩ := ih a e ha
      exact ⟨y,ny,o.trans step e.1⟩

theorem recourse_for_contingent (wf : WellFounded (Strict o)) (psr : Reason o existsAt here)
    (x : X) (real : existsAt here x) (notNecessary : ¬ Necessary existsAt x) :
    ∃ y, Necessary existsAt y ∧ Strict o y x := by
  obtain ⟨y,hn,e⟩ := necessary_below wf psr x real
  exact ⟨y,hn,e,fun eq => notNecessary (eq ▸ hn)⟩

theorem necessary_if_independent (psr : Reason o existsAt here)
    {x : X} (real : existsAt here x) (free : Independent o x) :
    Necessary existsAt x := by
  apply Classical.byContradiction
  intro denied
  obtain ⟨y,_,before,ne⟩ := psr _ real denied
  exact ne (free y before)

/-- A global result for an actual domain. The existence of a root and the
inference of necessity use different assumptions. -/
theorem one_necessary_ground (common : Common o) (anchor : FinitePast o)
    (actual : ∀ x, existsAt here x) (psr : Reason o existsAt here) :
    ExactlyOne (fun x => Root o x ∧ Independent o x ∧ Necessary existsAt x) := by
  obtain ⟨r,hr,u⟩ := shared_origin o common anchor
  have free : Independent o r := fun _ h => no_earlier o hr h
  exact ⟨r,⟨hr,free,necessary_if_independent psr (actual r) free⟩,fun _ h => u _ h.1⟩

/-- If every fact about an ancestor were necessary whenever that ancestor
exists necessarily, contingencies would be ruled out. That extra transfer
principle is not part of sufficient reason. -/
theorem collapse_if_inherited {root : X} (h : Root o root) (n : Necessary existsAt root)
    (inheritance : ∀ i j, o.before i j → Necessary existsAt i → Necessary existsAt j) :
    ∀ y, Necessary existsAt y := fun y => inheritance root y (h y) n

def worlds (w : Bool) (n : Nat) := w = true ∨ n = 0

theorem actual_world : ∀ x, worlds true x := fun _ => Or.inl rfl

theorem sufficient_world : Reason naturals worlds true := by
  intro n _ contingent
  have nz : 0 ≠ n := by
    intro e
    exact contingent (fun _ => Or.inr e.symm)
  exact ⟨0,actual_world 0,Nat.zero_le _,nz⟩

theorem ground_without_collapse :
    (ExactlyOne (fun x => Root naturals x ∧ Independent naturals x ∧ Necessary worlds x)) ∧
    (worlds true 1 ∧ ¬ worlds false 1) := by
  have data := (exact_price naturals).mp rooted_without_a_mind.1
  exact ⟨one_necessary_ground data.1 data.2 actual_world sufficient_world,
    actual_world _, by simp [worlds]⟩

def disappearing (w : Bool) (_ : Int) := w = true

theorem infinite_regress :
    Reason integerTime disappearing true ∧ (∀ x, disappearing true x) ∧
    ¬ ∃ x, Necessary disappearing x := by
  refine ⟨?_,fun _ => rfl,?_⟩
  · intro x _ _
    exact ⟨x-1,rfl,show x-1 ≤ x by omega,by omega⟩
  · rintro ⟨_,h⟩
    exact Bool.noConfusion (h false)

theorem independent_need_not_be_necessary :
    Independent naturals 0 ∧ ¬ Necessary (fun (w : Bool) (_ : Nat) => w = true) 0 :=
  ⟨fun _ h => Nat.eq_zero_of_le_zero h,fun h => Bool.noConfusion (h false)⟩

/-- Upward closure of positivity and the sufficient-reason argument give
the same bearer only if a further bridge is established. -/
theorem common_bearer {pos : Modal.Positives X} (pkg : Modal.Package pos)
    (link : ∀ x, pos (fun z => o.before z x)) (actual : ∀ x, existsAt here x)
    (psr : Reason o existsAt here) :
    ExactlyOne (fun x => Modal.Perfect pos x ∧ Root o x ∧ Necessary existsAt x) := by
  obtain ⟨r,⟨perf,root⟩,u⟩ := Modal.unique_source_if_linked pkg o link
  have free : Independent o r := fun _ h => no_earlier o root h
  exact ⟨r,⟨perf,root,necessary_if_independent psr (actual r) free⟩,
    fun _ h => u _ ⟨h.1,h.2.1⟩⟩

end Logos.Ground
