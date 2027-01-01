import Basis.LastArrow
import Basis.UsageJointAnswers

/-! Six statements with unequal evidential roles. Neither the source
nor any historical comparator is baked into the data. The top node is a
statement to be proved about the existing independent title. -/
namespace Basis.SixCases
open Anointed LastDay
open Appointment (Fact seven son past out)
set_option maxHeartbeats 8200000
set_option maxRecDepth 5000

structure Inquiry where
  file : Anointed.File
  successor : Prop
  hypothetical : Prop

variable (w : Inquiry)
abbrev title := named w.file
abbrev unique := sole w.file
def question : Answer
  | .first => w.file.accepts .cyrus
  | .aided => w.file.accepts .saul
  | .chair => w.successor
  | .both => w.file.accepts .david
  | .finalOnly => w.hypothetical
  | .finalBoth => ∀ y, eligible (seat w.file) y → w.file.grant y →
      w.file.spirit y → w.file.h.christ y

def dossier := only (seat w.file) (x w.file) ∧ w.file.grant (x w.file) ∧ w.file.spirit (x w.file)
def restricted := admits (seat w.file) w.file.h.christ

theorem endMeans (d : dossier w) :
    question w .finalBoth ↔ title w := by
  refine ⟨fun t => t _ d.1.1 d.2.1 d.2.2,?_⟩
  intro h y a _ _
  have e := d.1.2 y a
  subst y
  exact h

theorem down (d : dossier w) (a : question w .first) (l : laws (question w)) :
    title w := (endMeans w d).mp (finish _ a l)

theorem onlyOne (d : dossier w) (r : restricted w) (a : question w .first)
    (l : laws (question w)) : unique w :=
  (LastDay.exactly _ _ _ d.1 r).2.mp (down w d a l)

theorem oldCases (a : question w .first) (l : laws (question w)) :
    w.file.accepts .saul ∧ w.successor ∧ w.file.accepts .david ∧ w.hypothetical := by
  have g := (steps _).mp l
  exact ⟨g .s0 a,g .d0 a,g .d1 (g .s0 a),g .f0 (g .d0 a)⟩

noncomputable section
open UseTogether (standard located)
open Classical

def historical (v : Answer) : King → Prop
  | .cyrus => v .first
  | .saul => v .aided
  | .david => v .both

abbrev model (v : Answer) : Inquiry :=
  ⟨rewrite standard (historical v) (fun y => y = son ∧ v .finalBoth) True True False,
    v .chair,v .finalOnly⟩

theorem ordinary (v) : dossier (model v) ∧ restricted (model v) := by
  refine ⟨⟨located,trivial,trivial⟩,?_,?_⟩
  · exact fun y e => (show y = son from e.1).symm ▸ located.1.1
  · exact fun y e => (show y = son from e.1).symm ▸ located.1.2

theorem name (v) : title (model v) ↔ v .finalBoth := ⟨And.right,fun h => ⟨rfl,h⟩⟩

theorem all (v : Answer) : question (model v) = v := by
  funext i
  cases i with
  | finalBoth => exact propext ((endMeans _ (ordinary v).1).trans (name v))
  | _ => rfl

theorem knownFacts (v) :
    UseTogether.reg (model v).file = JointWitness.base ∧
    (UseTogether.reg (model v).file).a.Full ∧ UseTogether.honest (model v).file ∧
    DirectText.accept (UseTogether.reg (model v).file) DirectText.menu ∧
    (∀ b, (model v).file.oil b → False) :=
  ⟨rfl,Plain.optimum.1 _ (fun i _ => JointWitness.All31.accepted i),
    fun _ _ g => Option.some.inj g,fun i _ => UseTogether.local84.2.2.2 i,fun _ => id⟩

theorem realize : ∀ v : Answer, ∃ t : Inquiry, dossier t ∧ restricted t ∧
    (UseTogether.reg t.file).a.Full ∧ question t = v ∧ (title t ↔ v .finalBoth) :=
  fun v => ⟨model v,(ordinary v).1,(ordinary v).2,(knownFacts v).2.1,all v,name v⟩

theorem exact (s) :
    (∀ t : Inquiry, dossier t → restricted t → (UseTogether.reg t.file).a.Full →
      question t .first → accepts (question t) s → title t) ↔
      earlier ⊆ s ∨ middle ⊆ s ∨ later ⊆ s := by
  rw [←criterion]
  constructor
  · intro h v a d
    obtain ⟨t,p,r,g,y,e⟩ := realize v
    exact e.mp (h t p r g (by rw [y];exact a) (by rw [y];exact d))
  · exact fun f t e _ _ p a => (endMeans _ e).mp (f _ p a)

end
end Basis.SixCases
