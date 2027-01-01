import Logos.Attributes

/-!
An exact convergence test for existence, information and possible provision.
The last two are operational surrogates. Separating worlds is not experience.
Making every witnessed option available separately is not choosing the good.
-/
namespace Logos.Convergence
open Origin Ground Attributes Freedom Capacity

variable {E Q W O I X : Type}

def Includes (h : E → Q → Prop) (e f : E) := ∀ q, h f q → h e q
def Merges (h : E → Q → Prop) :=
  ∀ e f, ∃ t, Includes h t e ∧ Includes h t f
def Unimproved (h : E → Q → Prop) (r : E) :=
  ∀ t, Includes h t r → Includes h r t
def Covers (h : E → Q → Prop) (r : E) :=
  ∀ q, (∃ t, h t q) → h r q

/-- No universal inclusion law is assumed between arbitrary comparable
entities. A strict improvement of r plus simultaneous inclusion of all r
already had is exactly what the maximality test forbids. -/
theorem cover_iff (h : E → Q → Prop) (r : E) :
    Covers h r ↔ Merges h ∧ Unimproved h r := by
  constructor
  · intro top
    have all (x) : Includes h r x := fun q s => top q ⟨x,s⟩
    exact ⟨fun x y => ⟨r,all x,all y⟩,fun x _ => all x⟩
  · rintro ⟨join,stop⟩ q ⟨x,has⟩
    obtain ⟨t,hx,hr⟩ := join x r
    exact stop t hr q (hx q has)

def Facts (see : E → W → O) (e : E) (q : W × W) := see e q.1 ≠ see e q.2
def Separate (see : E → W → O) := ∀ a b, (∀ e, see e a = see e b) → a = b
def Offers (can : E → I → X → Prop) (e : E) (q : I × X) := can e q.1 q.2

theorem knowledge (see : E → W → O) (r : E) :
    AllQuestions (see r) ↔ Separate see ∧ Merges (Facts see) ∧ Unimproved (Facts see) r := by
  rw [← cover_iff,all_answers_iff]
  constructor
  · intro full
    exact ⟨fun a b all => full a b (all r),fun ⟨a,b⟩ ⟨t,ne⟩ eq =>
      ne (congrArg (see t) (full a b eq))⟩
  · rintro ⟨joint,top⟩ a b eq
    exact joint a b fun t => Classical.byContradiction fun ne => top (a,b) ⟨t,ne⟩ eq

def PreservesOpportunity (can : E → I → X → Prop) (r : E) :=
  ∀ e i goal, Feasible (can e i) goal → Feasible (can r i) goal

theorem opportunity (can : E → I → X → Prop) (r : E) :
    PreservesOpportunity can r ↔ Merges (Offers can) ∧ Unimproved (Offers can) r := by
  rw [← cover_iff]
  constructor
  · rintro h ⟨i,x⟩ ⟨t,p⟩
    exact (order_by_every_goal _ _).mpr (h t) i x p
  · intro h t
    apply (order_by_every_goal _ _).mp
    exact fun i x a => h (i,x) ⟨t,a⟩

def Together (o : Order E) (see : E → W → O) (can : E → I → X → Prop) (r : E) :=
  Root o r ∧ AllQuestions (see r) ∧ PreservesOpportunity can r

theorem price (o : Order E) (see : E → W → O) (can : E → I → X → Prop) :
    ExactlyOne (Together o see can) ↔ Common o ∧ FinitePast o ∧ Separate see ∧
    Merges (Facts see) ∧ Merges (Offers can) ∧
    ∀ r, Root o r → Unimproved (Facts see) r ∧ Unimproved (Offers can) r := by
  constructor
  · rintro ⟨r,⟨root,k,a⟩,_⟩
    have uniq (q) (h : Root o q) : q = r := o.anti (h r) (root q)
    obtain ⟨com,anchor⟩ := (exact_price o).mp ⟨r,root,uniq⟩
    obtain ⟨disc,join,maxF⟩ := (knowledge _ _).mp k
    obtain ⟨all,maxA⟩ := (opportunity _ _).mp a
    exact ⟨com,anchor,disc,join,all,fun q h => by rw [uniq q h]; exact ⟨maxF,maxA⟩⟩
  · rintro ⟨com,anchor,disc,join,all,h⟩
    obtain ⟨r,root,uniq⟩ := shared_origin o com anchor
    exact ⟨r,⟨root,(knowledge _ _).mpr ⟨disc,join,(h r root).1⟩,
      (opportunity _ _).mpr ⟨all,(h r root).2⟩⟩, fun q t => uniq q t.1⟩

theorem also_necessary {o : Order E} {see : E → W → O} {can : E → I → X → Prop}
    {r : E} (one : Together o see can r)
    {existsAt : W → E → Prop} {here : W} (actual : existsAt here r)
    (why : Reason o existsAt here) : Necessary existsAt r :=
  necessary_if_independent why actual (fun _ h => no_earlier _ one.1 h)

/-- Two incomparable facilities demonstrate why 'not strictly improvable'
does not mean 'covers everything' without joint attainability. -/
theorem two_facilities :
    (∀ e : Bool, Unimproved Eq e) ∧ ¬ Merges (@Eq Bool) ∧
    ¬ ∃ r : Bool, Covers Eq r := by
  have mx (e : Bool) : Unimproved Eq e := by
    intro t h
    have same := h e rfl
    rw [same]
    exact fun _ z => z
  have no : ¬ Merges (@Eq Bool) := by
    intro m
    obtain ⟨t,f,g⟩ := m false true
    exact Bool.noConfusion ((f _ rfl).symm.trans (g _ rfl))
  exact ⟨mx,no,fun ⟨e,h⟩ => no ((cover_iff _ e).mp h).1⟩

/-- Even the combined test leaves open both the presence of consciousness
and the direction of any unconstrained will. -/
theorem still_open :
    Together bitOrder (fun _ => (id : Bool → Bool)) (fun _ _ _ : Bool => True) false ∧
    (∃ conscious : Bool → Prop, ¬ conscious false) ∧
    (∃ good : Bool → Prop, ∃ a b : Bool → Bool, good (a false) ∧ ¬ good (b false)) :=
  ⟨⟨separate_roots.1,knowledge_power_do_not_fix_choice.1,fun _ _ _ => id⟩,
    ⟨fun _ => False,id⟩,⟨fun b => b = true,fun _ => true,fun _ => false,rfl,by decide⟩⟩

end Logos.Convergence
