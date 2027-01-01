import Basis.AtlasWhole
import Basis.RestoreDay

/- Price the old historical questions *before* using any of the new
theological postulates. We never use a positive occurrence of #74 as
a premise in the forward direction. -/
namespace Basis.Hope.Footing
open Canon.Free Logos Basis.Screen Basis.Screen.ByQuestion
set_option maxRecDepth 14500
set_option maxHeartbeats 21000000

def baseKeys := route .t05 ++ [Key.lifeGoal,Key.raiseGoal]
def going := baseKeys ++ [Key.ascentRecord]
def seated := going ++ [Key.report,Key.permanent,Key.honor,Key.installation,Key.succession]
def original : List Item := [.t01,.t11,.t14,.t21]

def task (a : Data) :=
  a.goal .t05 ∧ (∀ i, a.people i →
    a.goalRaise a.jesus i ∧ a.goalLife a.jesus i ∧ a.Repairs (some a.jesus) (a.need i))

def departed (a : Data) := task a ∧ a.ascends a.jesus a.ascent
def reigns (a : Data) := departed a ∧ a.goal .t21

theorem sizes : baseKeys.length = 8 ∧ going.length = 9 ∧ seated.length = 14 ∧
    (union original).length = 24 ∧ baseKeys.Nodup ∧ going.Nodup ∧ seated.Nodup ∧
    baseKeys ⊆ going ∧ going ⊆ seated ∧ seated ⊆ History.remaining ∧
    Key.given ∉ seated ∧ Key.guest ∉ seated := by decide

theorem large (xs) (s : xs ⊆ menu) :
    (∀ v, accept v xs → ∀ t ∈ original, v.a.goal t) ↔ union original ⊆ xs :=
  (combination original xs s).trans ⟨And.right,fun a => ⟨by decide,a⟩⟩

variable (v : Setting)
theorem firstSteps (h : accept v baseKeys) : task v.a := by
  have k : accept v (route .t05) := smaller h (by decide)
  have s := fifth v k
  refine ⟨s,?_⟩
  intro j m
  have life : v.a.goalLife v.a.jesus j := s.1.symm ▸ (h .lifeGoal (by decide)) _ m
  exact ⟨(h .raiseGoal (by decide)) _ _ s.2.1 m life,life,(treatment v k).1 _⟩

theorem left (h : accept v going) : departed v.a := by
  have a := firstSteps v (smaller h (by decide))
  exact ⟨a,a.1.1.symm ▸ (h .ascentRecord (by decide))⟩

theorem stays (h : accept v seated) : reigns v.a :=
  ⟨left v (smaller h (by decide)),throne v (smaller h (by decide))⟩

theorem cost (xs) (s : xs ⊆ menu) :
    (∀ w, accept w xs → task w.a) ↔ baseKeys ⊆ xs := by
  constructor
  · intro h j m
    have for11 : ∀ i ∈ baseKeys, i ∈ route .t11 ∧ i ≠ .given := by decide
    obtain ⟨r,n⟩ := for11 j m
    obtain ⟨w,d,_,fails⟩ := boundary j ((range .t11).2 r)
    apply Classical.byContradiction
    intro no
    have a := h w (fun k g => d k (s g) (by rintro rfl; exact no g))
    obtain ⟨i,g⟩ := (show ∃ i, w.a.people i from d .given (by decide) (Ne.symm n))
    have p : w.a.goal .t11 := ⟨⟨i,g,(a.2 i g).2.1⟩,a.2⟩
    exact (fails .t11 (by decide)).mp p r
  intro m w h
  exact firstSteps w (smaller h m)

theorem travel (xs) (s : xs ⊆ menu) :
    (∀ w, accept w xs → departed w.a) ↔ going ⊆ xs := by
  constructor
  · intro h j m
    rcases List.mem_append.mp m with g|g
    · exact (cost xs s).mp (fun w a => (h w a).1) g
    have e : j = Key.ascentRecord := List.mem_singleton.mp g
    subst j
    obtain ⟨w,d,_,fails⟩ := boundary .ascentRecord (by decide)
    apply Classical.byContradiction
    intro no
    have a := (h w (fun k g => d k (s g) (by rintro rfl; exact no g))).2
    have b := (d .honor (by decide) (by decide)) a
    have p : w.a.goal .t19 := ⟨a,b,(d .installation (by decide) (by decide)) b,
      (d .returnPledge (by decide) (by decide)) a⟩
    exact (fails .t19 (by decide)).mp p (by decide)
  intro m w h
  exact left w (smaller h m)

theorem royal (xs) (s : xs ⊆ menu) :
    (∀ w, accept w xs → reigns w.a) ↔ seated ⊆ xs := by
  constructor
  · intro h j m
    rcases List.mem_append.mp m with g|g
    · exact (travel xs s).mp (fun w a => (h w a).1) g
    have add : [Key.report,Key.permanent,Key.honor,Key.installation,Key.succession] ⊆
        route .t21 := by decide
    exact ((Basis.Screen.ByQuestion.exact .t21 xs s).mp (fun w a => (h w a).2)).2 (add g)
  intro m w h
  exact stays w (smaller h m)

end Basis.Hope.Footing
