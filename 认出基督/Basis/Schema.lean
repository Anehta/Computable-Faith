import Canon.Free

/-! All target formulas are the original terms from Canon.Free.
None of these new data fields contains a proof. In particular, an edge
or a designated date carries no semantics until a rule is supplied. -/
namespace Basis
open Canon.Free

def old : List Item :=
  [.t01,.t02,.t03,.t06,.t07,.t11,.t12,.t13,.t14,.t15,.t16,.t19,.t20,.t21,.t24,.t25,.t26,.t27,.t28,.t29,.t30,.t31]

def rest : List Item := [.t04,.t05,.t08,.t09,.t10,.t17,.t18,.t22,.t23]

theorem split_list : old.Nodup ∧ rest.Nodup ∧ old.length = 22 ∧ rest.length = 9 ∧
    ∀ t, (t ∈ old ↔ t ∉ rest) := by
  refine ⟨by decide,by decide,rfl,rfl,?_⟩
  intro i
  cases i <;> decide

structure Setting where
  a : Data
  depth : a.I → Nat
  hand : a.Ref → a.Ref → Prop
  copy : a.Text → a.Text → Prop
  travel : a.People → a.People → Prop
  field : a.People
  testimony : a.P → Nat → Prop

end Basis
