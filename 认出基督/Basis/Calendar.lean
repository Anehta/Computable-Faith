import Basis.Thrones
import Basis.Future

/-!
No new religious reading is needed to reconnect the seven duration
premises to this book's 118. In particular the proof does not use a claim
that somebody called Jesus Christ, or the stronger H3 and H4.
-/
namespace Basis.Calendar

def slice : List Key := [Key.namesake,Key.sameChild,Key.childWord,
  Key.report,Key.bodily,Key.permanent,Key.ascentRecord,Key.honor,Key.installation,
  Key.afterThird,Key.succession]

theorem count : slice.length = 11 ∧ slice.Nodup := ⟨rfl,by decide⟩

variable (v : Setting)

abbrev date : Duration.Case where
  X := v.a.P
  x := v.a.jesus
  died := v.a.died
  raised := v.a.ascent
  ascends := v.a.ascends
  honored := v.a.seat
  alive := v.a.lives
  seat := v.a.throne

theorem reduce (ok : Accept v slice) : Duration.assent (date v) Duration.list := by
  have named : v.a.named v.a.delivered = some v.a.jesus := ok .namesake (by decide)
  have child : v.a.conceived = v.a.delivered := ok .sameChild (by decide)
  have same : v.a.jesus = v.a.word :=
    Option.some.inj (named.symm.trans ((congrArg v.a.named child.symm).trans
       (ok .childWord (by decide))))
  have up : v.a.ascends v.a.jesus v.a.ascent :=
    same.symm ▸ ok .ascentRecord (by decide)
  have honor := ok .honor (by decide)
  have install := ok .installation (by decide)
  have permanent := ok .permanent (by decide)
  obtain ⟨n,dt,le,seen⟩ := ok .report (by decide)
  have life := ok .bodily (by decide) _ _ seen
  have after : n ≤ v.a.ascent := Nat.le_trans le (ok .afterThird (by decide))
  intro k _
  cases k with
  | up => exact up
  | later => exact Nat.lt_of_lt_of_le dt after
  | living =>
    intro p h
    have e : v.a.jesus = p := Option.some.inj
      ((install _ (honor _ up)).symm.trans (install _ (honor _ h)))
    exact e ▸ Derive.forever (v.a.lives v.a.jesus) life
      (fun i l => permanent _ (Nat.lt_of_lt_of_le dt l)) _ after
  | undying => exact permanent
  | honor => exact honor
  | install => exact install
  | keep => exact ok .succession (by decide)

theorem old_target (ok : Accept v slice) : v.a.goal .t21 :=
  fun _ le => (Duration.duration _ (reduce v ok) _ le).2

theorem shorter (ok : Accept v slice) : Warrant.tenure v.a.throne v.a.jesus :=
  Duration.inhabit _ (reduce v ok)

end Basis.Calendar
