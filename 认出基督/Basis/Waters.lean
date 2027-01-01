import Basis.SharedWitness
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400


variable (s : Selection)
def spiritAt (w : Inquiry) (f : File (C w)) := ∃ m, f.spirit (x w) m
def fireAt (w : Inquiry) (f : File (C w)) := ∃ m, f.fire (x w) m
def allAt (w : Inquiry) (f : File (C w)) := jointly f (x w)
def forces (p : ∀ w, File (C w) → Prop) :=
  ∀ w f, (reg w).a.goal .t20 → passed w f s → p w f

theorem answerSpirit : forces s spiritAt ↔ fromJohn s ∨ atDay s := by
  constructor
  · intro h
    exact (someSpirit _ _ s (ne True)).mp
      (h _ _ ((Outcomes.Pair.control True).1.2.2.1 .t20) (accepted s True (fun _ => trivial)))
  rintro (j|⟨p,q⟩) w f _ g
  · exact ⟨_,(water w f (fun i m => g _ (j i m))).2⟩
  exact ⟨_,g .gift q _ (pentecost w f (fun i m => g _ (p i m))).2⟩

theorem answerFlame : forces s fireAt ↔ seenFire s ∨ future s := by
  constructor
  · intro h
    exact (someFire _ _ s (ne True)).mp
      (h _ _ ((Outcomes.Pair.control True).1.2.2.1 .t20) (accepted s True (fun _ => trivial)))
  rintro (⟨p,q,u⟩|⟨p,q⟩) w f r g
  · obtain ⟨e,b⟩ := pentecost w f (fun i m => g _ (p i m))
    exact ⟨_,g .fireReading u _ b (e ▸ g .likeness q)⟩
  exact ⟨_,g .burn q _ (g .divide p _ (assigned w r))⟩

theorem answerJoint : forces s allAt ↔ assignedBoth s := by
  constructor
  · intro h
    exact (matching _ _ s (ne True)).mp
      (h _ _ ((Outcomes.Pair.control True).1.2.2.1 .t20) (accepted s True (fun _ => trivial)))
  exact fun t _ _ r g => join _ _ _ g r t

abbrev onlyRiver : Selection := (· ∈ john)
theorem pure : forces onlyRiver spiritAt ∧ ¬forces onlyRiver fireAt ∧
    ¬forces onlyRiver allAt ∧ ¬concludes onlyRiver := by
  have n : ¬ (seenFire onlyRiver ∨ future onlyRiver) := by
    rintro (⟨_,h,_⟩|⟨h,_⟩) <;> exact absurd h (by unfold onlyRiver; decide)
  have k := mt (answerFlame onlyRiver).mp n
  have m : ¬forces onlyRiver allAt := by
    intro u
    apply k
    intro w f r g
    obtain ⟨a,_,h⟩ := u w f r g
    exact ⟨a,h⟩
  exact ⟨(answerSpirit _).mpr (.inl (fun _ t => t)),k,m,fun g => m ((answerJoint _).mpr g.1)⟩

theorem exactJohn (e : ∀ i, s i → i ∈ john) : forces s spiritAt ↔ fromJohn s := by
  rw [answerSpirit]
  exact ⟨fun t => t.resolve_right (fun q => absurd (e _ q.2) (by decide)),Or.inl⟩

theorem independentName :
    (∃ w f, Outcomes.Pair.stable w ∧ passed w f onlyRiver ∧ spiritAt w f ∧ ¬named w) ∧
    (∃ w f, Outcomes.Pair.stable w ∧ passed w f onlyRiver ∧ spiritAt w f ∧ named w) := by
  obtain ⟨w,g,⟨f,h⟩,e⟩ := (exact onlyRiver False).mpr pure.2.2.2
  obtain ⟨v,u,⟨d,b⟩,a⟩ := notOpposite onlyRiver
  exact ⟨⟨w,f,g,h,pure.1 w f (g.2.2.1 .t20) h,e.mp⟩,v,d,u,b,
    pure.1 v d (u.2.2.1 .t20) b,a⟩

end Basis.Jordan
