import Basis.Roles101
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

variable (v : Setting)
theorem fourCases (g : v.a.goal .t08) (s : four v.a.Repairs) : ∃ x, v.a.Universal x := by
  refine fourEnough none (some v.a.father) (some v.a.jesus) (some v.a.spirit) ?_ s
  rintro (_|p)
  · exact .inl rfl
  rcases g.2.1 p with rfl|rfl|rfl <;> simp

theorem equivalenceFour (g : v.a.goal .t08) :
    four v.a.Repairs ↔ Finite.joint v.a.Repairs := by
  refine ⟨fun h => ?_,beforeFour⟩
  obtain ⟨x,u⟩ := fourCases v g h
  exact fun _ => ⟨x,fun m _ => u m⟩

variable (s : core v)
include s

theorem fourteen : v.a.goal .t14 := by
  have son := child v s
  obtain ⟨x,works⟩ := fourCases v (eight v s) (s .supply (by decide))
  have who (y) (u : v.a.Universal y) : y = some v.a.jesus := by
    cases y with
    | none =>
      obtain ⟨n,no⟩ := (show Finite.outside v from s .finiteAgent (by decide))
      exact (no (u n)).elim
    | some p =>
      have h := (s .license (by decide)) _ (u 0)
      apply congrArg some
      apply son.2.2
      apply Classical.byContradiction
      intro b
      obtain ⟨n,no⟩ := (s .embodied (by decide)) _ h b
      exact no (u n).1
  have able : v.a.Universal (some v.a.jesus) := who x works ▸ works
  have nature := (s .divineBearer (by decide)) _ son.2.1 v.a.start (Nat.le_refl _)
  exact ⟨able,who,(s .license (by decide)) _ (able 0),(s .divinity (by decide)) _ _ son.2.1 nature⟩

theorem eleven : v.a.goal .t11 := by
  have son := child v s
  obtain ⟨i,g⟩ := (show ∃ i, v.a.people i from (s .given (by decide)))
  have a (j) (m : v.a.people j) : v.a.goalLife v.a.jesus j := son.1.symm ▸ (s .lifeGoal (by decide)) _ m
  exact ⟨⟨i,g,a i g⟩,fun j m => ⟨(s .raiseGoal (by decide)) _ _ son.2.1 m (a _ m),a j m,(fourteen v s).1 _⟩⟩

theorem fourth : v.a.goal .t04 :=
  Derive.p04 v (one v s) (child v s) (s .via (by decide)) (s .selfBan (by decide))
    (s .seen (by decide)) (s .unseen (by decide))

theorem nine : v.a.goal .t09 := Derive.p09 v (fourth v s) (child v s) (one v s)
theorem ten : v.a.goal .t10 := Derive.p10 v (child v s) (s .via (by decide))
end Basis.Role
