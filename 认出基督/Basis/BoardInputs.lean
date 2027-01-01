import Basis.TrialBoard
namespace Basis.SixCases
open Anointed LastDay
open Appointment (Fact seven son past out)
set_option maxHeartbeats 8200000
set_option maxRecDepth 5000

inductive Input where
  | date (i : Fact)
  | license | grant | spirit
  | law (k : Move)
  deriving DecidableEq, Repr

def method := [Input.license,.grant,.spirit,.law .throne,.law .spirit,.law .final]
def more := [Input.date .king,.date .later]
def path := seven.map Input.date ++ method
def total := path ++ more

def observe (w : Inquiry) : Input → Prop
  | .date i => i ∈ Appointment.nine → Appointment.tells (record w.file) i
  | .license => w.file.accepts .cyrus
  | .grant => w.file.grant (x w.file)
  | .spirit => w.file.spirit (x w.file)
  | .law k => principle (question w) k

theorem count : path.length = 13 ∧ path.Nodup ∧ total.length = 15 ∧ total.Nodup :=
  ⟨rfl,by decide,rfl,by decide⟩

theorem practiced (w : Inquiry) :
    (∀ i ∈ method, observe w i) ↔
      question w .first ∧ w.file.grant (x w.file) ∧ w.file.spirit (x w.file) ∧ laws (question w) := by
  refine ⟨fun h => ⟨h .license (by decide),h .grant (by decide),h .spirit (by decide),
    fun k => h (.law k) (by cases k <;> decide)⟩,?_⟩
  rintro ⟨p,d,s,l⟩ i m
  cases i with
  | date => simp [method] at m
  | license => exact p
  | grant => exact d
  | spirit => exact s
  | law k => exact l k

theorem working (w) (h : ∀ i ∈ path, observe w i) : dossier w ∧ title w := by
  have g : Appointment.accept (record w.file) seven :=
    fun i m => h (.date i) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨_,m,rfl⟩)))
      (List.mem_append.mpr (.inl m))
  obtain ⟨p,d,s,l⟩ := (practiced w).mp (fun _ m => h _ (List.mem_append.mpr (.inr m)))
  have q : dossier w := ⟨Appointment.candidate _ g,d,s⟩
  exact ⟨q,down w q p l⟩

theorem enough : Canon.Enough observe title path := fun w h => (working w h).2
theorem full : Canon.Enough observe unique total := by
  intro w h
  obtain ⟨q,p⟩ := working w (fun _ m => h _ (List.mem_append.mpr (.inl m)))
  exact (LastDay.exactly _ _ _ q.1 ⟨h (.date .king) (by decide) (by decide),
    h (.date .later) (by decide) (by decide)⟩).2.mp p

theorem dateCheck (w) (k) : observe w (.date k) ↔ check false w.file (.date k) := Iff.rfl

theorem admitted (w) (u : ∀ i ∈ seven, observe w (.date i)) (n : restricted w) (k) :
    observe w (.date k) := by
  by_cases m : k ∈ seven
  · exact u _ m
  intro g
  have a := (List.mem_append.mp g).resolve_left m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at a
  rcases a with rfl|rfl
  · exact n.1
  · exact n.2

theorem atTop (w) (p : question w .first) (h : w.file.accepts .saul)
    (a : w.successor) (d : w.file.accepts .david) (e : w.hypothetical)
    (g : question w .finalBoth) : laws (question w) := by
  have ok (i) : question w i := by
    cases i <;> first | exact p | exact h | exact a | exact d | exact e | exact g
  exact fun _ i _ _ => ok (head i)

theorem keepDate (v) (i) : observe (model v) (.date i) := by
  apply admitted _ _ (ordinary v).2
  intro k m
  apply (sameDate _ _ _ _ _ _ false _ m).mpr
  cases k <;> first | exact absurd m (by decide) | skip
  all_goals try exact ((knownFacts v).2.1 .t19).1
  all_goals try exact (JointWitness.accepted .report) ((knownFacts v).2.1 .t19).1
  all_goals try exact JointWitness.accepted .permanent
  all_goals try exact JointWitness.All31.accepted .honor
  all_goals try exact JointWitness.All31.accepted .installation
  all_goals try exact JointWitness.All31.accepted .succession
  all_goals try exact @decide_eq_true True (Classical.propDecidable True) trivial

end Basis.SixCases
