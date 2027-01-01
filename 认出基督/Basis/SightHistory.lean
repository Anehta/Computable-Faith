import Basis.SightCases

/-! All old questions, all 29 other tests, and explicit failures of BOTH
former global guarantees can be retained. Both new routes use the same
original title, speaker, documents and old answers. -/
namespace Basis.Sight
open Replies
set_option maxHeartbeats 8500000
set_option maxRecDepth 9400
noncomputable section
open Classical

def twentyNine : Pattern := fun i =>
  i ≠ .inl .knowledge ∧ i ≠ .inr .discerning

theorem twoGaps : ¬sufficient twentyNine := by
  rintro (h|⟨_,_,g⟩)
  · exact (h .knowledge).1 rfl
  exact g.2 rfl

abbrev testWorld (q : Prop) := construct twentyNine q
def ready (w : Inquiry) :=
  (∀ k, DirectText.check (reg w) k) ∧ (∀ k, Role.check (reg w) k) ∧
  full w ∧ unmixed w ∧ (∀ v, firstTen w v) ∧ sent w ∧
  ¬look w .discerning ∧ ¬observe w (.inl .knowledge) ∧ observe w = twentyNine

theorem base (q : Prop) : ready (testWorld q) ∧ (named (testWorld q) ↔ q) := by
  obtain ⟨f,a,t⟩ := Replies.same twentyNine q (fun h => (twoGaps h).elim)
  have e (i) : observe (testWorld q) i ↔ twentyNine i := Iff.of_eq (congrFun a i)
  refine ⟨⟨UseTogether.local84.2.2.2,Role.every,f,fun _ _ z => Option.some.inj z,
    ?_,?_,fun z => ((e (.inr .discerning)).mp z).2 rfl,
    fun z => ((e (.inl .knowledge)).mp z).1 rfl,a⟩,t⟩
  · intro v j m
    apply (e (.inr j)).mpr
    refine ⟨by simp,fun d => ?_⟩
    have g := Sum.inr.inj d
    subst j
    have n : Step.discerning ∉ history v ++ [Step.honest] := by cases v <;> decide
    exact n m
  intro i m
  apply (e (.inl i)).mpr
  refine ⟨fun d => ?_,by simp⟩
  have g := Sum.inl.inj d
  subst i
  exact (by decide : Bethlehem.Test.knowledge ∉ ten) m

def selfOpen (w) := ∃ l, ∀ r, selfTest w l r
def msgOpen (w) := ∃ l, ∀ r, msgTest w l r

theorem together :
    ∃ w, ready w ∧ named w ∧ selfOpen w ∧ msgOpen w ∧ ¬Bethlehem.sole w.a := by
  let w := testWorld True
  obtain ⟨e,m⟩ := base True
  have keep := e
  obtain ⟨_,_,f,_,s,b,_⟩ := e
  have a := m.mpr trivial
  refine ⟨w,keep,a,(selfAlias w (f .t07) .well (s .well) false).mpr a,
    (msgAlias w (f .t03) b false).mpr a,?_⟩
  intro u
  have ne : Appointment.son ≠ Appointment.past := by decide
  exact ne (((u Appointment.past).mp (.inr trivial)).symm)

theorem noneFits : ∃ w, ready w ∧ ¬named w ∧ ¬selfOpen w ∧ ¬msgOpen w := by
  let w := testWorld False
  obtain ⟨e,m⟩ := base False
  have keep := e
  obtain ⟨_,_,f,_,s,b,_⟩ := e
  exact ⟨w,keep,m.mp,fun t => m.mp ((selfAlias w (f .t07) .well (s .well) false).mp t),
    fun t => m.mp ((msgAlias w (f .t03) b false).mp t)⟩

theorem individual (d j : Rule) :
    ∃ w, ready w ∧ ¬named w ∧
      (∃ l, ¬selfTest w l d ∧ ∀ r, r ≠ d → selfTest w l r) ∧
      (∃ l, ¬msgTest w l j ∧ ∀ r, r ≠ j → msgTest w l r) := by
  let w := testWorld False
  obtain ⟨e,m⟩ := base False
  have keep := e
  obtain ⟨_,_,f,_,s,b,_⟩ := e
  have ne : (false : (info w).W) ≠ true := by decide
  exact ⟨w,keep,m.mp,loss (image w) (trueOf (named w) w.d) w.d.convinced .messiah false true
    ne (f .t07) (sincereAnswer w .well (s .well)) m.mp d,
    loss (ground w) (Bethlehem.actual w.a.h.christ w.a.r) (commissioned w) (proposal w)
    false true ne (f .t03).1 (attested w b) m.mp j⟩

theorem bothLists (p r : Rule → Prop) :
    (∀ w, ready w → ∀ l d, (∀ i, p i → selfTest w l i) →
      (∀ i, r i → msgTest w d i) → named w) ↔ (∀ i, p i) ∨ (∀ i, r i) := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro n
    obtain ⟨a,m⟩ := not_forall.mp (fun g => n (.inl g) : ¬∀ i, p i)
    obtain ⟨b,k⟩ := not_forall.mp (fun g => n (.inr g) : ¬∀ i, r i)
    obtain ⟨w,g,t,⟨l,_,j⟩,⟨d,_,u⟩⟩ := individual a b
    exact t (h w g l d (fun i e => j i (fun z => m (z ▸ e))) (fun i e => u i (fun z => k (z ▸ e))))
  rintro (s|s) w ⟨_,_,f,_,a,b,_⟩ l d x y
  · exact fromSelf w l .well (f .t07) (a .well) (fun i => x i (s i))
  exact fromMessage w d (f .t03) b (fun i => y i (s i))

end
end Basis.Sight
