import Basis.Complete83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)


def mark (k : Key) : Relation :=
  if k = .presence ∨ k = .jurisdiction ∨ k = .firstField then .contained else
  if k = .license ∨ k = .apostle then .context else
    DirectText.mark k
def num (r : Relation) := (menu.filter (fun k => decide (mark k = r))).length
def extras := menu.filter (fun k => decide (mark k = .extra))
def contexts := [Key.license,Key.apostle,Key.dedicated]

theorem items : extras = [Key.bare,Key.earlier,Key.embodied,Key.sonAlone,
  Key.later,Key.covered,Key.report,Key.permanent,Key.everyone,Key.chainText,
  Key.connected,Key.received] := rfl
theorem totals : num .contained = 68 ∧ num .context = 3 ∧ num .extra = 12 := ⟨rfl,rfl,rfl⟩

theorem contains (k) : k ∈ extras ↔ k ∈ menu ∧ mark k = .extra := by simp [extras]
theorem which (k) (h : mark k = .context) : k ∈ contexts := by
  unfold mark at h
  split at h
  · contradiction
  · rename_i d
    split at h
    · rename_i e; rcases e with rfl|rfl <;> decide
    · rcases DirectText.contexts _ h with rfl|rfl
      · exact (d (.inr (.inl rfl))).elim
      · decide

variable (v : Setting)

theorem restore (k) (m : k ∈ menu) (b : mark k = .contained) (f : fragment v) :
    check v k := by
  obtain ⟨same,born,unique⟩ := fifth f
  obtain ⟨atAll,⟨w,prior,father,_,glory⟩,_⟩ := f .t06 (by decide)
  by_cases n : k ∈ change
  · simp only [change,List.mem_cons,List.not_mem_nil,or_false] at n
    rcases n with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · contradiction
    · exact ⟨w,prior,father,same ▸ glory⟩
    · intro z p u _
      exact (unique _ u).symm ▸ atAll z
    · exact fun i j => ⟨_,(f .t14 (by decide)).1 0,(f .t14 (by decide)).1 i,(f .t14 (by decide)).1 j⟩
    · contradiction
    · contradiction
    · contradiction
    · intro p king _ i _
      have e := Option.some.inj (((f .t19 (by decide)).2.2.1).symm.trans king)
      exact e ▸ (f .t20 (by decide)).1 i
    · contradiction
    · obtain ⟨i,g,h,_⟩ := (f .t28 (by decide)).2 v.field
      exact ⟨i,g,h⟩
  rw [ordinary v k n]
  apply DirectText.restore v k ((mem k).mp m).1 _ f
  unfold mark at b
  split at b
  · rename_i u
    rcases u with rfl|rfl|rfl <;> exact (n (by decide)).elim
  split at b
  · contradiction
  exact b

theorem balance : accept v menu ↔ fragment v ∧ accept v extras := by
  constructor
  · exact fun s => ⟨all v s,fun i m => s i ((contains _).mp m).1⟩
  rintro ⟨f,e⟩ k g
  cases c : mark k with
  | contained => exact restore _ _ g c f
  | extra => exact e k ((contains k).mpr ⟨g,c⟩)
  | context =>
    have t := which k c
    obtain ⟨i,_,_,m,_⟩ := (f .t27 (by decide)).2
    have p : network v := e .earlier (by rw [items]; decide)
    have u := (f .t28 (by decide)).1 _ (initial _ p i m)
    simp only [contexts,List.mem_cons,List.not_mem_nil,or_false] at t
    rcases t with rfl|rfl|rfl
    · intro q bear
      have eq := (fifth f).2.2 q ((e .sonAlone (by rw [items]; decide)) q _ bear)
      exact eq.symm ▸ (f .t14 (by decide)).2.2.1
    · exact u.2
    · exact u.1

end Basis.Rooted
