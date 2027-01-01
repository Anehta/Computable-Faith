import Basis.CostAid

namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open Audit (Relation)

def extras := [Key.bare,.earlier,.presence,.notOwnSource,.notOwnSender,.license,
  .embodied,.sonAlone,.later,.covered,.report,.bodily,
  .alreadyBorn,.divineLife,.everyone,.arrive,.afterThird,.lordName,
  .guest,.chainText,.apostle,.firstField,.connected,.received]
def contexts := [Key.jurisdiction,.dedicated]
def plain := [Key.via,.selfBan,.seen,.unseen,.notBorn,.restDay,
  .resurrection,.renew,.permanent,.revere]
def fresh := [Key.onlySon,.relations,.sourceSpirit,.supply]
def mark (k : Key) := if k ∈ extras then Relation.extra else
  if k ∈ contexts then Relation.context else Relation.contained
def derived (k : Key) := ∀ v : Setting, v.a.Full → check v k
def stay (k : Key) := ∀ v : Setting, v.a.Full → (∀ i ∈ menu, i ≠ k → check v i) → check v k
def lost (k : Key) := ∃ v, v.a.Full ∧ ¬check v k ∧ ∀ i ∈ menu, i ≠ k → check v i
def prev := DirectText.menu.filter (fun k => decide (DirectText.mark k = .contained ∧ k ∉ keep ∧ k ∉ change))

theorem totals :
    (menu.filter (fun k => decide (mark k = .contained))).length = 75 ∧
    (menu.filter (fun k => decide (mark k = .context))) = contexts ∧
    (menu.filter (fun k => decide (mark k = .extra))) = extras ∧
    contexts.length = 2 ∧ extras.length = 24 ∧
    (menu.filter (fun k => decide (mark k = .contained ∧ k ∉ fresh ∧ k ∉ plain))) = prev :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem extraMem (k) : k ∈ extras ↔ k ∈ menu ∧ mark k = .extra := by
  rw [←totals.2.2.1]; simp

theorem fromPlain (k) (m : k ∈ plain) : derived k := by
  intro v f
  simp only [plain,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ((FinalAudit.answer .via (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .selfBan (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .seen (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .unseen (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .notBorn (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .restDay (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .resurrection (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .renew (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .permanent (by decide)).1.mpr rfl) _ f
  · exact ((FinalAudit.answer .revere (by decide)).1.mpr rfl) _ f

theorem restore (k) (m : k ∈ menu) (n : mark k = .contained) : derived k := by
  by_cases h : k ∈ plain
  · exact fromPlain _ h
  intro v f
  by_cases e : k ∈ fresh
  · simp only [fresh,List.mem_cons,List.not_mem_nil,or_false] at e
    rcases e with rfl|rfl|rfl|rfl
    · exact full _ f
    · exact (f .t08).1.2.2
    · exact (f .t08).1.2.1
    · exact fun i j k l => ⟨_,(f .t14).1 i,(f .t14).1 j,(f .t14).1 k,(f .t14).1 l⟩
  have p : k ∈ prev := by
    rw [←totals.2.2.2.2.2]
    exact List.mem_filter.mpr ⟨m,decide_eq_true ⟨n,e,h⟩⟩
  obtain ⟨a,b⟩ := List.mem_filter.mp p
  obtain ⟨r,t,u⟩ := of_decide_eq_true b
  rw [same _ _ t u]
  exact DirectText.restore _ _ a r (fun i _ => f i)

theorem dependent (k) (n : mark k = .context)
    (v : Setting) (f : v.a.Full) (e : accept v extras) : check v k := by
  have c : k ∈ contexts := by unfold mark at n; split at n <;> first | contradiction | split at n <;> first | contradiction | assumption
  simp only [contexts,List.mem_cons,List.not_mem_nil,or_false] at c
  rcases c with rfl|rfl
  · have l : v.a.ascent ≤ v.a.coming := e .arrive (by decide)
    intro p seat i _
    have h := Option.some.inj (((f .t21) _ l).symm.trans seat)
    exact h ▸ (f .t20).1 i
  · obtain ⟨i,_,_,m,_⟩ := (f .t27).2
    have p : Transport.parent v := e .earlier (by decide)
    exact ((f .t28).1 _ (Transport.first _ p i m)).1

theorem balance (v) : accept v menu ↔ v.a.Full ∧ accept v extras := by
  constructor
  · exact fun s => ⟨all v s,fun i m => s i ((extraMem _).mp m).1⟩
  rintro ⟨f,e⟩ k g
  cases c : mark k with
  | contained => exact restore _ g c v f
  | extra => exact e k ((extraMem k).mpr ⟨g,c⟩)
  | context => exact dependent _ c v f e

end Basis.Role
