import Basis.LateResult

/-!
In a combined bill the dates of life and enthronement come from the
old questions. The supplementary column sells only the report, identity
check, Davidic connection and the two necessary conditions. -/
namespace Basis.Christmas
open Bethlehem LastDay LateCheck
open Appointment (Fact son past out peer)
set_option maxHeartbeats 9500000
set_option maxRecDepth 7300

def links := [Entry.time .david,.time .king,.time .later]
def branch := words ++ links
def more := withName ++ links ++ [.identify]

abbrev Ticket := Sum Key Entry
def extra (w) (i) := i ∈ more → observe w i
def pay (p : Pay) (w : Archive) : Ticket → Prop
  | .inl k => p (civil w) k
  | .inr i => extra w i
def aim (g : Goal) (u : Bool) (w) := g (civil w) ∧ if u then sole w else named w
def enough (p g u) := Canon.Enough (pay p) (aim g u)

def onlyLeft : Ticket → Option Key
  | .inl i => some i
  | .inr _ => none
def onlyRight : Ticket → Option Entry
  | .inr i => some i
  | .inl _ => none

def need (p : Pay) (g : Goal) :=
  same p g ∧ (∀ k, p JointWitness.base k) ∧ (∀ v, g v → v.a.goal .t21)

abbrev raw (v : Setting) : Seven.World where
  b := {
    v := v
    R := Bool
    m := fun _ => true
    X := v.a.P
    person := id
    candidate := v.a.jesus
    other := fun _ _ => none
    authority := fun _ _ => False
    reply := fun _ => False }
  david := true
  song := false

abbrev lifted (v : Setting) : Archive :=
  ⟨⟨(UseTogether.recordW (raw v)).hearing.body,(· = v.a.jesus)⟩,ideal v.a.jesus (· = v.a.jesus)⟩

theorem cover (v : Setting) (a : ends v) :
    ∀ i, extra (lifted v) i := by
  have q : eligible (holds (lifted v)) v.a.jesus := by
    obtain ⟨n,h⟩ := a
    apply (criterion _ _).mpr
    intro t
    refine ⟨n+t,by omega,?_⟩
    change Fusion.roll (raw v).b true (n+t) = some v.a.jesus
    rw [Fusion.roll,if_pos rfl]
    change Option.map id (v.a.throne (n+t)) = some v.a.jesus
    rw [h _ (by omega)]
    rfl
  intro i m
  cases i with
  | identify => exact fun _ e => e
  | record i => exact idealAt v.a.jesus (· = v.a.jesus) rfl i
  | time t =>
    cases t with
    | david => exact fun _ => rfl
    | king => exact fun _ y h => (show y = v.a.jesus from h).symm ▸ q.1
    | later => exact fun _ y h => (show y = v.a.jesus from h).symm ▸ q.2
    | _ => exact absurd m (by decide)

theorem left (p g) (c : need p g) (u xs) (h : enough p g u xs) :
    Canon.Enough p g (xs.filterMap onlyLeft) := by
  apply c.1
  intro v a s
  apply (h (lifted v) _).1
  intro i m
  cases i with
  | inl k => exact s k (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
  | inr j => exact cover v a j

theorem over (w) (a : (civil w).a.goal .t21) (s : haveAll w branch) : sole w := by
  have y := sourceAlone w (fun _ m => s _ (List.mem_append.mpr (.inl m)))
  have b : only (holds w) (x w) := LastDay.steady _ _
    (Appointment.throne _ a (s (.time .david) (by decide) (by decide)))
  have l : admits (holds w) w.h.christ :=
    ⟨s (.time .king) (by decide) (by decide),s (.time .later) (by decide) (by decide)⟩
  have d := LastDay.exactly _ _ _ b l
  exact d.2.mp (d.1.mp ⟨_,y⟩)

def route (u : Bool) (ys : List Entry) :=
  branch ⊆ ys ∨ (u = false ∧ withName ⊆ ys)

theorem upper (p g) (c : need p g) (u xs) (a : Canon.Enough p g (xs.filterMap onlyLeft))
    (b : route u (xs.filterMap onlyRight)) : enough p g u xs := by
  intro w s
  have t : g (civil w) := by
    apply a
    intro i m
    obtain ⟨v,h,d⟩ := List.mem_filterMap.mp m
    cases v with
    | inl k =>
      obtain rfl := Option.some.inj d
      exact s _ h
    | inr => contradiction
  have r (i) (m : i ∈ xs.filterMap onlyRight) (d : i ∈ more) : observe w i := by
    obtain ⟨v,h,e⟩ := List.mem_filterMap.mp m
    cases v with
    | inl => contradiction
    | inr k =>
      obtain rfl := Option.some.inj e
      exact s _ h d
  refine ⟨t,?_⟩
  rcases b with g|⟨rfl,g⟩
  · have u1 : branch ⊆ more := by simp [branch,words,withName,more,links,source,people,names,List.cons_subset]
    have j := over w (c.2.2 _ t) (fun i m => r i (g m) (u1 m))
    cases u
    · exact (j _).mpr rfl
    exact j
  · exact person w (fun i m => r i (g m) (List.mem_append.mpr (.inl (List.mem_append.mpr (.inl m)))))

end Basis.Christmas
