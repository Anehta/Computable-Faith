import Basis.ReportPrice

/-! Independence audits. General detection of false claims carries
off-topic obligations. Strip those away and an exact equality returns.
A matching description does not imply a common referent. -/
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

section
variable {Y : Type} (z : Y) (m : Y → Prop) (r : Report Y)

def offTopic := ∀ c, c ≠ (Kind.finalKing,z) → ¬actual m r c → r.rejects c
def otherSpeeches := ∀ a, a ≠ r.first → r.occurs a → r.commissioned a → ¬r.rejects (r.entrusted a)
def exactKnowledge := ∀ c, r.rejects c ↔ ¬actual m r c
def rest (k : Test) := ∀ i, i ≠ k → test z m r i

theorem remaining (h : rest z m r .knowledge) :
    clear m r ↔ m z ∧ offTopic z m r := by
  constructor
  · intro g
    have p : takes z m r direct := by
      intro k _
      by_cases b : k = .knowledge
      · subst k; exact g
      exact h k b
    exact ⟨positive _ _ _ p,fun i _ => g i⟩
  · rintro ⟨t,f⟩ c no
    by_cases a : c = (.finalKing,z)
    · subst c; exact (no t).elim
    exact f c a no

theorem single (h : rest z m r .knowledge) (g : offTopic z m r) : clear m r ↔ m z :=
  (remaining z m r h).trans ⟨And.left,fun p => ⟨p,g⟩⟩

theorem otherWay (h : rest z m r .honest) (g : exactKnowledge m r) :
    sincere r ↔ m z ∧ otherSpeeches r := by
  constructor
  · intro u
    have p : takes z m r direct := by
      intro k _
      by_cases b : k = .honest
      · subst k; exact u
      exact h k b
    exact ⟨positive _ _ _ p,fun i _ => u i⟩
  · rintro ⟨t,f⟩ a e p k
    by_cases b : a = r.first
    · subst a
      apply (g _).mp k
      have name := referent z m r (fun i m => h _ (by
        rintro rfl; exact absurd m (by decide)))
      have word : r.term r.first = "基督" := h .word (by decide)
      have sense : r.meaning r.first "基督" = .finalKing := h .sense (by decide)
      have rec : writes r r.first = r.heard r.first := h .copy (by decide)
      have trans : r.heard r.first = r.entrusted r.first := h .delivery (by decide)
      rw [←trans,←rec,writes,word,sense,name]
      exact t
    exact f a b e p k

def redact (r : Report Y) : Report Y := {r with term := fun _ => ""}

theorem concealed (h : takes z m r names) :
    (redact r).about (redact r).first = z ∧ ¬attributed z (redact r) :=
  ⟨referent z m r h,fun a => (by decide : "" ≠ "基督") a.1⟩

theorem matchOnly (p : Y → Prop) (a : p (r.about r.first)) (b : p r.found)
    (u : ∀ x y, p x → p y → x = y) : r.about r.first = r.found := u _ _ a b

end

open Classical
noncomputable section
theorem duplicate :
    ∃ w : Archive, (civil w).a.Full ∧ ¬named w ∧ ¬text w ∧
      (∀ i, i ≠ Test.pointing → marked w i) ∧
      ∃ p : (Appointment.world w.h).b.X → Prop, p (w.r.about w.r.first) ∧ p w.r.found ∧
        w.r.about w.r.first ≠ w.r.found := by
  obtain ⟨a,b,_,c⟩ := movePerson Test.pointing (by decide) False
  exact ⟨confusion .pointing False,all31 _ _,a.mp,b,c,(fun z => z = past ∨ z = son),
    .inl rfl,.inr rfl,by decide⟩

theorem noBlock (xs : List Test) (n : xs ≠ []) :
    ¬∀ w, (civil w).a.Full → (∀ j, j ∉ xs → marked w j) → (named w ↔ accepts w xs) := by
  intro h
  obtain ⟨w,_,g,b,c,d⟩ := controlsForAny xs n True
  exact c ((h w g d).mp (b.mpr trivial))

abbrev noTitle := bld (fun _ => False) (ideal son (near True))

theorem holdEverything :
    agreement.h.body = noTitle.h.body ∧ agreement.r = noTitle.r ∧
    (civil noTitle).a.Full ∧
    (∀ i, i ≠ Test.knowledge → marked agreement i ∧ marked noTitle i) ∧
    (∀ i, marked agreement i) ∧ ¬marked noTitle .knowledge ∧
    text agreement ∧ text noTitle ∧ sole agreement ∧ ¬named noTitle := by
  have g (i) (d : i ≠ Test.knowledge) : marked noTitle i :=
    Eq.mp (blind son (near True) (fun _ => False) (ideal son (near True)) i d) (realized.2.1 i)
  have n : ¬marked noTitle .knowledge := by
    intro k
    apply (show ¬named noTitle from fun t => t)
    refine namedHere _ (fun i _ => ?_)
    by_cases e : i = .knowledge
    · subst i; exact k
    exact g i e
  have t : text agreement := shown _ (fun _ _ => realized.2.1 _)
  exact ⟨rfl,rfl,all31 _ _,fun i d => ⟨realized.2.1 i,g i d⟩,realized.2.1,n,t,t,realized.2.2,fun h => h⟩

end
end Basis.Bethlehem
