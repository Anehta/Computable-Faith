import Basis.HopeFooting
namespace Basis.Hope.Footing
open Canon.Free Logos Basis.Screen Basis.Screen.ByQuestion History
set_option maxRecDepth 10500
set_option maxHeartbeats 15000000
variable (v : Setting) (x : Extra v.a)

theorem link (h : accept v baseKeys) (t : v.a.goal .t08) (s : missing v.a x) :
    different (applyTo v.a x) ∧ (applyTo v.a x).all := by
  obtain ⟨f,d⟩ := trinity _ x t
  have m := treatment v (smaller h (by decide))
  refine ⟨d,?_⟩
  intro k
  cases k with
  | oneSon => exact f.1
  | oneSpirit => exact f.2
  | mediator => exact m.1
  | will => exact fun i g => s.1 i ((firstSteps v h).2 _ g).1
  | _ => exact s.2 _ (by decide)

/- The record can be read without the predicate appears or a date
convention. Ascension is proved for the very same personal name. -/
def again :=
  v.a.ascends v.a.jesus v.a.ascent ∧
  ∃ d, v.a.ascent < d ∧ x.today < d ∧ (applyTo v.a x).finalAt v.a.jesus d

theorem returns (h : accept v going) (t : v.a.goal .t08) (s : missing v.a x)
    (past : v.a.ascent ≤ x.today) :
    again v x ∧ ExactlyOne (fun p => v.a.Universal (some p) ∧
      ∃ d, x.today < d ∧ (applyTo v.a x).finalAt p d) := by
  have a := (link v x (smaller h (by decide)) t s).2
  have j (p) (f : v.a.Universal (some p)) : p = v.a.jesus :=
    Option.some.inj ((treatment v (smaller h (by decide))).2 _ f)
  obtain ⟨d,dt,e⟩ := (applyTo _ x).victory a
  exact ⟨⟨(left v h).2,d,Nat.lt_of_le_of_lt past dt,dt,e⟩,
    (applyTo _ x).onlyMediator a j⟩

theorem stillKing (h : accept v seated) (t : v.a.goal .t08) (s : missing v.a x)
    (past : v.a.ascent ≤ x.today) (read : observed v.a x) :
    ∃ d, v.a.ascent < d ∧ x.today < d ∧ (applyTo v.a x).finalAt v.a.jesus d ∧
       v.a.appears v.a.jesus d ∧ v.a.throne d = some v.a.jesus := by
  obtain ⟨d,p,l,a⟩ := (returns v x (smaller h (by decide)) t s past).1.2
  exact ⟨d,p,l,a,read _ _ ((applyTo _ x).view a),(stays v h).2 d (Nat.le_of_lt p)⟩

end Basis.Hope.Footing
