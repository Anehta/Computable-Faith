import Basis.Portraits

/-!
An actual list of inputs. The short version names the actor and the
commission up front. Alignment itself is investigated separately.
-/
namespace Basis.Threefold
open Seven Diagram Canon.Existence
set_option maxHeartbeats 6200000
set_option maxRecDepth 6000

inductive Test where
  | ascend | alive | forever | honor | enter | reign | song | oath
  | power | order | sent | priest | retain
  deriving DecidableEq, Repr

def first := [Test.ascend,.alive,.forever,.honor,.enter,.reign,.song,.oath]
def additional := [Test.power,.order,.sent,.priest,.retain]
def tests := first ++ additional

theorem testCount : tests.length = 13 ∧ tests.Nodup ∧ ∀ i, i ∈ tests := by
  refine ⟨rfl,by decide,?_⟩
  intro i
  cases i <;> decide

def test (w : Record) : Test → Prop
  | .ascend => Nine.up w.world.b.v
  | .alive => awake w.world.b.v
  | .forever => Short.undying w.world.b.v
  | .honor => asks w.world.b.v .honor
  | .enter => asks w.world.b.v .installation
  | .reign => asks w.world.b.v .succession
  | .song => link w.world .song
  | .oath => link w.world .oath
  | .power => w.empowered (jesus w) w.mission
  | .order => w.mandated (jesus w) w.mission
  | .sent => w.delivered (jesus w) w.mission
  | .priest => w.priest (jesus w) (day w)
  | .retain => stays w

variable (f : Test → Bool)
def dates : Days := ⟨f .ascend,f .alive,f .forever,f .honor,f .enter,f .reign⟩
def extras : Five := ⟨f .power,f .order,f .sent,f .priest,f .retain⟩

theorem together :
    all (dates f) (f .song) (f .oath) (extras f) ↔ ∀ i, f i = true := by
  constructor
  · rintro ⟨⟨p,q,r⟩,⟨b,d,e,k⟩,⟨⟨u,h,l⟩,_,_,j⟩,x,y⟩ i
    cases i <;> assumption
  · exact fun h => ⟨⟨h _,h _,h _⟩,⟨h _,h _,h _,h _⟩,
      ⟨⟨h _,h _,h _⟩,h _,h _,h _⟩,h _,h _⟩

theorem layout (w) : depicted w (dates f) (f .song) (f .oath) (extras f) ↔
    ∀ i, test w i ↔ f i = true := by
  constructor
  · rintro ⟨⟨⟨u,v,d,h,i,k⟩,s,o⟩,a,b,c,e,t⟩ j
    cases j <;> assumption
  · exact fun g => ⟨⟨⟨g .ascend,g .alive,g .forever,g .honor,g .enter,g .reign⟩,g .song,g .oath⟩,
      g .power,g .order,g .sent,g .priest,g .retain⟩

theorem all_rows (q : Prop) :
    (∃ w, (∀ i, test w i ↔ f i = true) ∧ (found w ↔ q)) ↔ ((∀ i, f i = true) → q) := by
  simp only [← layout,← together]
  exact possibilities _ _ _ _ _

theorem make (w) (h : ∀ i, test w i) : found w :=
  sufficient _ _ _ _ _ ((layout (fun _ => true) _).mpr
    (fun i => ⟨fun _ => rfl,fun _ => h i⟩)) ((together _).mpr (fun _ => rfl))

theorem blank (i : Test) (q : Prop) :
    ∃ w, ¬test w i ∧ (∀ j, j ≠ i → test w j) ∧ (found w ↔ q) := by
  obtain ⟨w,h,e⟩ := (all_rows (fun j => decide (j ≠ i)) q).mpr
    (fun p => ((of_decide_eq_true (p i)) rfl).elim)
  exact ⟨w,fun g => (of_decide_eq_true ((h _).mp g)) rfl,
    fun _ n => (h _).mpr (decide_eq_true n),e⟩

theorem exact (xs) : Canon.Enough test found xs ↔ tests ⊆ xs := by
  refine Canon.forced_list _ _ tests
    (fun w h => make w (fun j => h j (testCount.2.2 j))) ?_ xs
  intro i _
  obtain ⟨w,_,h,e⟩ := blank i False
  exact ⟨w,e.mp,h⟩

theorem counted :
    Canon.Enough (law test) (actual found) (includeA0 tests) ∧
    ∀ xs, Canon.Enough (law test) (actual found) xs → 14 ≤ xs.length := by
  obtain ⟨a,_,h⟩ := minimum ((exact tests).mpr (fun _ m => m))
    (fun _ g => (Canon.compare testCount.2.1 ((exact _).mp g)).1)
  exact ⟨a,h⟩

end Basis.Threefold
