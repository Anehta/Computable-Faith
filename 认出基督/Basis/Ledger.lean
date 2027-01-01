import Basis.Return

namespace Basis.FinalAudit
open Plain Audit Cert Variant
set_option maxHeartbeats 4200000
set_option maxRecDepth 4096

def derived (k : Key) := ∀ v : Setting, v.a.Full → use v k
def surplus (k : Key) :=
  ∃ v : Setting, v.a.Full ∧ ¬use v k ∧ ∀ i, active i = true → i ≠ k → use v i

def mark (k : Key) := if k = .keepBody then Relation.contained else Recheck.mark k

theorem other (k : Key) (m : active k = true)
    (diff : k ≠ .bare) (g : mark k = .extra) : surplus k := by
  have old := original m
  have j : Key.jointWork ≠ k := by rintro rfl; contradiction
  have noKeep : k ≠ .keepBody := by rintro rfl; contradiction
  have noMeet : k ≠ .meet := by rintro rfl; contradiction
  have noRev : k ≠ .revere := by rintro rfl; contradiction
  have e : Recheck.mark k = .extra := by simpa [mark,noKeep] using g
  obtain ⟨w,f,bad,h⟩ := (Recheck.answer _ old).2.2.mpr e
  have minimal := basic_if _ f (h .bare (by decide) (Ne.symm diff)) (h .jointWork (by decide) j)
  exact ⟨w,f,by simpa only [use,diff,noMeet,noRev,noKeep,↓reduceIte] using bad,
    fun i a ne => cheaper _ f minimal i (fun _ _ => h i (original a) ne)⟩

abbrev equalGrounds : Setting := { model bright False with
  a := { scene bright False with
    before := fun _ _ => True
    positive := fun q => ∀ x, q x
    offer := fun _ _ _ => True } }

theorem background : Rest equalGrounds .bare := by
  exact {
    bare := .inl rfl
    meet := .inr (fun _ _ => ⟨0,trivial,trivial⟩)
    groundReal := .inr (fun _ _ _ _ _ => trivial)
    goodExample := .inr (fun _ h => ⟨0,h 0⟩)
    upGood := .inr (fun _ h e _ _ _ => h e)
    informed := .inr (by
      intro e z _ x y h
      change (if e = 0 then dim (bright .t03) x else x) = (if e = 0 then dim (bright .t03) y else y) at h
      have q : x = y := by simpa [bright,dim] using h
      rw [q])
    resource := .inr (fun _ _ _ _ _ _ => trivial) }

theorem ends : Ends equalGrounds := by
  exact {
    t01 := ⟨0,⟨fun _ => trivial,fun _ => trivial,fun _ a => a 0,fun _ => rfl⟩,
      fun _ h => (h.2.2.2 F).symm⟩
    t03 := ⟨(ordinary .t03).1,by rintro _ _ _ ⟨g,_,p⟩; exact ⟨g,trivial,p⟩⟩
    t04 := ⟨fun _ g => ⟨trivial,Ne.symm g⟩,(ordinary .t04).2⟩
    t08 := ⟨(ordinary .t08).1,(ordinary .t08).2.1,(ordinary .t08).2.2.1,fun _ => trivial,fun _ h => h 0⟩ }

theorem bare : surplus .bare := by
  refine ⟨equalGrounds,all ends,?_,?_⟩
  · intro h
    exact (by decide : (1:Nat) ≠ 0) ((show Source.basic equalGrounds from h) J 1 trivial)
  · intro i _ ne
    by_cases m : i = .meet
    · subst i
      exact Source.from_test _ (all ends)
    by_cases o : i = .revere
    · subst i
      exact Source.from_praise _ (all ends)
    by_cases d : i = .keepBody
    · subst i
      exact Source.from_fellowship _ (all ends)
    have z : Weaker.use equalGrounds i := by
      apply Weaker.cheaper
      intro j q
      apply remaining background
      rintro rfl
      rcases Weaker.inside _ _ q with eq|eq
      · exact ne eq.symm
      · have z : Weaker.active .bare = true := by decide
        exact Bool.noConfusion (z.symm.trans eq.1)
    simpa only [use,ne,m,o,d,↓reduceIte] using z

end Basis.FinalAudit
