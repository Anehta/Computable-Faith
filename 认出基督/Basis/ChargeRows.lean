import Basis.FirstDay
import Basis.PastKing

/-!
Can any candidate other than the designated individual be affected by
a law of ascription? Both populations are built in the very same sorts.
All comparison cases remain free of any given Christ judgment.
-/
namespace Basis.Applied
open Threefold Criteria Pair
set_option maxHeartbeats 5400000
set_option maxRecDepth 6500

variable (v : Entry → Prop)

def restrict (r : Record) : Case :=
  ⟨r,fun x k => x = jesus r ∧ report v k,Portfolio.language (v .first) (v .second) (v .exchange) False⟩

theorem identity (r : Record) :
    real (restrict v r) (jesus r) = real (assembled v r False) (jesus r) := by
  funext i
  cases i <;> simp [real,restrict,assembled]

theorem only_name (r : Record) (x) (g : granted (restrict v r) x) : x = jesus r := by
  obtain ⟨u,h,m⟩ := g
  have s := m .expected (h.2.2.2.1 id .expected (by unfold concord; decide))
  exact s.1

theorem aligned (r : Record) (h : ∀ i, test r i ↔ v (.role i)) : see (restrict v r) = v := by
  have u := response v r False h
  refine Eq.trans ?_ u
  funext i
  cases i with
  | fact d =>
    change real (restrict v r) (jesus r) _ = real (assembled v r False) (jesus r) _
    rw [identity]
  | _ => rfl

def narrow (a : Case) := ∀ y, granted a y → y = person a
def hasOther (a : Case) := ∃ y, y ≠ person a
def alternative (a : Case) := ∃ y, y ≠ person a ∧ granted a y

theorem least :
    ∃ a, see a = v ∧ narrow a ∧ hasOther a ∧ (granted a (person a) ↔ pays v) ∧
      (answer a ↔ ∀ i, v i) := by
  classical
  let f (i) := decide (v (.role i))
  let r := leanStory (dates f) (f .song) (f .oath) (extras f)
  have body : depicted r (dates f) (f .song) (f .oath) (extras f) :=
    ⟨(register _ _ _ _ _ _ _).1,picture _ _ _ _ _ _ _⟩
  have u : ∀ i, test r i ↔ v (.role i) := by
    simpa only [f,decide_eq_true_eq] using (layout f r).mp body
  have eq := aligned v r u
  have a1 : granted (restrict v r) (person (restrict v r)) → pays v := by
    intro y
    apply Classical.byContradiction
    intro n
    change Grounds.qualifies (assembled v r False).usage (real (restrict v r) (jesus r)) at y
    rw [identity] at y
    refine Portfolio.recover _ _ _ False _ (profile _ _ _) ?_ y
    intro p q e allM
    apply n
    obtain ⟨k,d,o⟩ := early _ _ _ _ (allM .royal (by unfold later; decide))
    obtain ⟨t,h,l⟩ := k
    have y0 := empower _ _ _ _ (allM .spirit (by unfold later; decide))
    intro i m
    cases i with
    | role j =>
      have k1 : f j = true := by
        cases j <;> first | exact t | exact h | exact l | exact d | exact o | exact y0 | exfalso; revert m; decide
      exact of_decide_eq_true k1
    | fact j => exact (marks v r False j).mp (allM _ (by cases j <;> unfold index later <;> decide))
    | first => exact p
    | second => exact q
    | exchange => exact e
  have a2 : found r → ∀ i, v (.role i) := by
    intro yes
    have a := ((message (dates f) (f .song) (f .oath) (extras f) False False False).mp
      yes.1).resolve_right id
    have b := ((continuing (dates f) (f .song) (f .oath) (extras f) False False False).mp
      yes.2.1).resolve_right id
    have c := ((register (dates f) (f .song) (f .oath) (extras f) False False False).2.mp
      yes.2.2).resolve_right id
    simpa only [f,decide_eq_true_eq] using (Threefold.together f).mp ⟨a,b,c⟩
  refine ⟨restrict v r,eq,only_name _ _,⟨some Variant.F,by change some Variant.F ≠ some Variant.J; decide⟩,
    ⟨a1,fun x => enough _ (eq.symm ▸ x)⟩,?_,fun x => result _ (eq.symm ▸ x)⟩
  intro ans i
  cases i with
  | role j => exact a2 ans.1 j
  | fact j => exact a1 ans.2 _ (by cases j <;> decide)
  | _ => exact a1 ans.2 _ (by decide)

theorem peer :
    ∃ a, see a = v ∧ answer a ∧ alternative a := by
  classical
  obtain ⟨r,h,f,x,d,g,c⟩ := PastKing.pair (fun i => decide (v (.role i)))
  have u : ∀ i, test r i ↔ v (.role i) := by simpa only [decide_eq_true_eq] using h
  have y : below (real (assembled v r True) x) later := by
    intro i t
    cases i <;> first | unfold later; decide | exact False.elim t
  exact ⟨assembled v r True,response _ _ _ u,
    (case_exact _ _ _ ⟨fun _ => .inr trivial,fun _ => f⟩ (fun _ => trivial)).mpr trivial,
    x,d,Portfolio.free _ _ _ _ _ y g c trivial⟩

end Basis.Applied
