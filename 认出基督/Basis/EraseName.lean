import Basis.RepliesTogether
import Basis.ReportAudit

/-!
Fix every descriptive field, including every claimed event, the
origin, all words and intentions, and the title at all OTHER people.
Only two tests can notice the one remaining change.
-/
namespace Basis.Replies.Erase
open Bethlehem (Test)
set_option maxHeartbeats 8700000
set_option maxRecDepth 8200
noncomputable section
open Classical

variable (w : Inquiry)

def varies (q : Prop) := fun y => if y = x w then q else w.a.h.christ y

abbrev overwrite (q : Prop) : Inquiry :=
  ⟨⟨⟨w.a.h.body,varies w q⟩,w.a.r⟩,w.d⟩

theorem what (q) : named (overwrite w q) ↔ q := by
  change varies w q (x w) ↔ q
  simp [varies]

theorem unchanged (q) :
    reg (overwrite w q) = reg w ∧
    (overwrite w q).a.h.body = w.a.h.body ∧ HEq (overwrite w q).a.r w.a.r ∧
    HEq (overwrite w q).d w.d ∧
    (∀ y, y ≠ x w → ((overwrite w q).a.h.christ y ↔ w.a.h.christ y)) ∧
    (∀ i, i ≠ Sum.inl .knowledge → i ≠ Sum.inr .discerning →
      observe (overwrite w q) i = observe w i) := by
  refine ⟨rfl,rfl,HEq.rfl,HEq.rfl,fun y e => iff_of_eq (if_neg e),?_⟩
  rintro (i|i) a b
  · exact Bethlehem.blind (x w) _ _ w.a.r i (fun e => a (congrArg Sum.inl e))
  cases i with
  | atPlace v j => cases j <;> rfl
  | discerning => exact (b rfl).elim
  | _ => rfl

def tests := ∀ k, k ≠ Sum.inl .knowledge → k ≠ Sum.inr .discerning → observe w k
def otherClaims := Bethlehem.offTopic (x w) w.a.h.christ w.a.r ∧ elsewhere w
def sharedBackground := tests w ∧ otherClaims w

theorem fixed (q) (g : sharedBackground w) : sharedBackground (overwrite w q) := by
  refine ⟨fun k e f => Eq.mpr ((unchanged w q).2.2.2.2.2 k e f) (g.1 k e f),?_,g.2.2⟩
  rintro ⟨i,y⟩ n a
  apply g.2.1 (i,y) n
  cases i with
  | finalKing =>
    intro b
    have e : y ≠ x w := by rintro rfl; exact n rfl
    exact a (((unchanged w q).2.2.2.2.1 y e).mpr b)
  | _ => exact a

theorem equivalent (b : sharedBackground w) :
    (observe w (.inl .knowledge) ↔ named w) ∧
    (observe w (.inr .discerning) ↔ named w) ∧
    ((∀ k, observe w k) ↔ named w) := by
  have k : observe w (.inl .knowledge) ↔ named w :=
    Bethlehem.single _ _ _ (fun i h => b.1 (.inl i) (fun e => h (Sum.inl.inj e)) (by simp)) b.2.1
  have d : observe w (.inr .discerning) ↔ named w :=
    (trustworthy w .well
      (fun i h _ => b.1 (.inr i) (by simp) (fun e => h (Sum.inr.inj e)))).trans
      ⟨And.left,fun a => ⟨a,b.2.2⟩⟩
  refine ⟨k,d,fun h => k.mp (h _),?_⟩
  intro n i
  by_cases h : i = .inl .knowledge
  · exact h.symm ▸ k.mpr n
  by_cases f : i = .inr .discerning
  · exact f.symm ▸ d.mpr n
  exact b.1 i h f

theorem real : ∃ w, unmixed w ∧ full w ∧ sharedBackground w ∧ named w := by
  let z := model JointWitness.base
  obtain ⟨_,u,e,a,_⟩ := attach JointWitness.base
  have k : Bethlehem.clear z.a.h.christ z.a.r := e (.inl .knowledge)
  have d : elsewhere z :=
    ((lastStep z ⟨.well,speech (x z) (named z) z.d .well (fun i _ => e (.inr i))⟩
      (e (.inr .honest))).mp (e (.inr .discerning))).2
  exact ⟨z,u,Plain.ready _ (fun i _ => JointWitness.All31.accepted i),
    ⟨fun i _ _ => e i,fun i _ => k i,d⟩,a⟩

theorem freedom (q) :
    ∃ v, unmixed v ∧ full v ∧ sharedBackground v ∧ (named v ↔ q) := by
  obtain ⟨z,u,f,b,_⟩ := real
  exact ⟨overwrite z q,u,f,fixed _ _ b,what _ _⟩

def neutral (test : Inquiry → Prop) := ∀ v q, sharedBackground v → test v → test (overwrite v q)

theorem noProof (test) (n : neutral test)
    (s : ∃ v, full v ∧ sharedBackground v ∧ test v) :
    (∃ v, full v ∧ sharedBackground v ∧ test v ∧ ¬named v) ∧
    (∃ v, full v ∧ sharedBackground v ∧ test v ∧ named v) := by
  obtain ⟨v,f,b,t⟩ := s
  exact ⟨⟨overwrite v False,f,fixed v False b,n v _ b t,(what _ _).mp⟩,
    ⟨overwrite v True,f,fixed v True b,n v _ b t,(what _ _).mpr trivial⟩⟩

end
end Basis.Replies.Erase
