import Std
set_option autoImplicit false
namespace Guide
/- 导读第 3 页。第 0 天是今天。站在甲的角度看，只有“甲在位”和“甲不在位”两种情况。 -/
example (king : Nat → Prop) (today : king 0)
    (keep : ∀ n, king n → king (n+1)) : king 1 :=
  keep 0 today

theorem everyDay (king : Nat → Prop) (today : king 0)
    (keep : ∀ n, king n → king (n+1)) : ∀ n, king n := by
  intro n
  induction n with
  | zero => exact today
  | succ k h => exact keep k h

/- 每一天只有一人，今天在位者明日仍然可以被替换。 -/
inductive Person where | first | second deriving DecidableEq
open Person
def stays (_ : Nat) := first
def changes (n : Nat) := if n = 0 then first else second

def onePerDay (ruler : Nat → Person) := ∀ n, ∃ p, ruler n = p ∧ ∀ q, ruler n = q → p = q
def samePerson (ruler : Nat → Person) := ∃ p, ∀ n, ruler n = p
theorem one (ruler : Nat → Person) : onePerDay ruler :=
  fun _ => ⟨_,rfl,fun _ h => h⟩
theorem twoRecords :
    onePerDay stays ∧ onePerDay changes ∧ stays 0 = changes 0 ∧ samePerson stays ∧ ¬ samePerson changes := by
  refine ⟨one stays,one changes,rfl,⟨first,fun _ => rfl⟩,?_⟩
  rintro ⟨_,h⟩
  exact (by decide : first ≠ second) ((h 0).trans (h 1).symm)

/- 第 4、5 页。最简单的记录只有一个对象。可以任意填写未被公理限制的项目。 -/
def follows {M : Type} (A Q : M → Prop) := ∀ m, A m → Q m
theorem counterexample {M : Type} {A Q : M → Prop} (m : M) (premise : A m) (fails : ¬Q m) :
    ¬follows A Q := fun proof => fails (proof m premise)

def somethingExists (_ : Bool) := ∃ _ : Unit, True
def extra (m : Bool) := m = true
theorem theOpenCell : ¬follows somethingExists extra ∧ ¬follows somethingExists (fun m => ¬extra m) :=
  ⟨counterexample false ⟨(),trivial⟩ (by decide : (false : Bool) ≠ true),
   counterexample true ⟨(),trivial⟩ (fun f => f rfl)⟩

/- 第 10 页。H3 说至少有一位基督审判全体。
这个简化例子只保留这一步的两个背景条件。没有预设基督就在其中。
完整工程另在 Basis.LabelAudit 与 Basis.Post 检查其他背景。 -/
section
variable {Person : Type} (jesus : Person) (judge christ : Person → Prop)

theorem identityLoop (doesJudge : judge jesus)
    (sole : ∀ x y, judge x → judge y → x = y) :
    (∃ p, christ p ∧ judge p) ↔ christ jesus := by
  constructor
  · rintro ⟨p,title,office⟩
    exact sole p jesus office doesJudge ▸ title
  · exact fun title => ⟨jesus,title,doesJudge⟩
end

/- 只给耶稣审判全体，若能有另一位审判者，H3 也不足以认出耶稣。
这里用 false 代表耶稣，true 代表另一位。 -/
theorem notUnique :
    ∃ j c : Bool → Prop, j false ∧ (∃ p, c p ∧ j p) ∧ ¬ c false :=
  ⟨fun _ => True,fun p => p = true,trivial,⟨true,rfl,trivial⟩,by decide⟩

/- 若只给审判者至多一位，没有存在保证，不能凭空推出基督。 -/
theorem noTitle :
    ∃ j c : Unit → Prop, j () ∧ (∀ x y, j x → j y → x = y) ∧ ¬ (∃ p, c p ∧ j p) :=
  ⟨fun _ => True,fun _ => False,trivial,fun _ _ _ _ => rfl,fun ⟨_,no,_⟩ => no⟩

end Guide
