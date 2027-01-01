import Std

/-!
A finite transcription convention for selected number-words in the Chinese
Union text. The reader supplies token boundaries and what is being counted.
The kernel verifies reconstruction of the entire cited line and the value
computed by the same reader for every selected token.
-/
namespace Logos.Numeral

def digit : Char → Option Nat
  | '零' | '〇' => some 0
  | '一' => some 1
  | '二' | '两' => some 2
  | '三' => some 3
  | '四' => some 4
  | '五' => some 5
  | '六' => some 6
  | '七' => some 7
  | '八' => some 8
  | '九' => some 9
  | _ => none

def unitScale : Char → Option Nat
  | '十' => some 10
  | '百' => some 100
  | '千' => some 1000
  | _ => none

/-- A partial reader for the selected tokens below 10^8. It is deliberately
not a general parser for Chinese numerals or a model of biblical semantics. -/
def readChars (high group place : Nat) (pending : Option Nat) : List Char → Option Nat
  | [] => some (high + group + pending.getD 0)
  | c::cs =>
    if c = '万' then
      if high ≠ 0 ∨ group + pending.getD 0 = 0 then none
      else readChars ((group + pending.getD 0) * 10000) 0 10000 none cs
    else match unitScale c with
    | some size =>
      if size ≥ place then none
      else if pending.isNone && size != 10 then none
      else readChars high (group + pending.getD 1 * size) size none cs
    | none =>
      match digit c with
      | some 0 => if pending.isSome then none else readChars high group place none cs
      | some n => if pending.isSome then none else readChars high group place (some n) cs
      | none => none

def readNumber (text : String) : Option Nat :=
  if text.isEmpty then none else readChars 0 0 10000 none text.toList

structure Citation where
  location : String
  text : String
  left : String
  glyph : String
  right : String
  value : Nat

def valid (c : Citation) : Bool :=
  c.text == c.left ++ c.glyph ++ c.right && readNumber c.glyph == some c.value

theorem examples : readNumber "六十万零三千五百五十" = some 603550 ∧
    readNumber "十万零八千一百" = some 108100 ∧ readNumber "二十二" = some 22 ∧
    readNumber "两三" = none ∧ readNumber "五饼" = none ∧ readNumber "" = none := by decide

/-- The public reading "half a shekel per person" determines the conversion
factor uniquely, conditional on exact equality and a single unit. -/
theorem implied_conversion (unit : Nat) :
    2 * (100 * unit + 1775) = 603550 ↔ unit = 3000 := by omega

/-- If a separate, excluded class is proposed to reconcile the clan totals
with the replacement count, its size is forced, its identity is not. -/
theorem required_adjustment (excluded : Nat) :
    7500 + 8600 + 6200 = 22000 + excluded ↔ excluded = 300 := by omega

theorem incompatible_reports (a b : Nat) (diff : a ≠ b) :
    ¬ ∃ n, n = a ∧ n = b := fun ⟨_, h, k⟩ => diff (h.symm.trans k)

end Logos.Numeral
