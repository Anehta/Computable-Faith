import Basis.Waiting
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400
noncomputable section
open Classical
open Outcomes.Pair (stable fragmentOnly control)

variable (s : Selection) (q : Prop)
abbrev trial := construct fragmentOnly q
abbrev draft := minimal (x (trial q)) Appointment.past s
theorem ne : x (trial q) ≠ Appointment.past := (by decide : Appointment.son ≠ Appointment.past)

theorem accepted (t : concludes s → q) : passed (trial q) (draft s q) s := by
  intro i h
  cases i with
  | name => exact if_pos h
  | refers => simp [check,draft,minimal,locate,h]
  | down => exact ⟨rfl,h⟩
  | rests => exact ⟨rfl,h⟩
  | sign => exact fun _ u => .inl ⟨⟨u.1.1,u.1.2,u.2.2⟩,h,rfl⟩
  | namedInActs => exact if_pos h
  | pronoun => simp [check,draft,minimal,locate,h]
  | outpour => exact ⟨rfl,h⟩
  | gift => exact fun _ z => .inr ⟨z,h,rfl⟩
  | likeness => exact ⟨rfl,h⟩
  | fireReading => exact fun _ z e => .inl ⟨z,e.2,h,rfl⟩
  | divide => exact fun _ _ => h
  | burn => exact fun _ u => .inr ⟨⟨u,h⟩,rfl⟩
  | riverDay => exact (labels _ _ _).mpr (.inl h)
  | riverCourt => exact (labels _ _ _).mpr (.inl h)
  | dayCourt => exact (labels _ _ _).mpr (.inl h)
  | title =>
    intro y f
    by_cases n : y = x (trial q)
    · subst y
      exact .inr (t ⟨(matching _ _ s (ne q)).mp f,h⟩)
    exact .inl n

theorem exact :
    (∃ w, stable w ∧ (∃ f, passed w f s) ∧ (named w ↔ q)) ↔ (concludes s → q) := by
  constructor
  · rintro ⟨w,g,⟨f,h⟩,e⟩ a
    exact e.mp (positive _ _ _ h (g.2.2.1 .t20) a)
  intro t
  exact ⟨_,(control q).1,⟨_,accepted s q t⟩,(control q).2⟩

theorem allOrders :
    (∀ w f, (reg w).a.goal .t20 → passed w f s → named w) ↔ concludes s := by
  constructor
  · intro h
    exact (control _).2.mp (h _ _ ((control (concludes s)).1.2.2.1 .t20)
      (accepted _ _ id))
  exact fun a _ _ p g => positive _ _ _ g p a

theorem notOpposite : ∃ w, stable w ∧ (∃ f, passed w f s) ∧ named w := by
  obtain ⟨w,t,g,h⟩ := (exact s True).mpr (fun _ => trivial)
  exact ⟨w,t,g,h.mpr trivial⟩

theorem sameEvidence (z : ¬concludes s) :
    ∃ w v, stable w ∧ stable v ∧ w.a.h.body = v.a.h.body ∧ HEq w.a.r v.a.r ∧
      HEq w.d v.d ∧ (∃ f g, passed w f s ∧ passed v g s ∧ HEq f g) ∧
      named w ∧ ¬named v :=
  ⟨_,_,(control True).1,(control False).1,rfl,HEq.rfl,HEq.rfl,
    ⟨_,_,accepted _ True (fun _ => trivial),accepted _ False z,HEq.rfl⟩,
    (control True).2.mpr trivial,(control False).2.mp⟩

end
end Basis.Jordan
