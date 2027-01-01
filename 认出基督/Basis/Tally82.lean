import Basis.ChoiceAudit
namespace Basis.Screen
open Canon.Free Previous Logos
open Audit (Relation)
set_option maxHeartbeats 15000000
set_option maxRecDepth 10500

def mark (k : Key) : Relation :=
  if k = .license then .contained else Rooted.mark k
def num (r : Relation) := (menu.filter (fun k => decide (mark k = r))).length
theorem totals : num .contained = 69 ∧ num .context = 2 ∧ num .extra = 11 :=
  ⟨rfl,rfl,rfl⟩

theorem extraMark : ∀ k ∈ menu, mark k = .extra ↔ k ∈ extras := by decide

theorem restored (k) (m : k ∈ menu) (b : mark k = .contained) (v)
    (f : fragment v) : test v k := by
  by_cases a : k ∈ edits
  · have q := Canon.Free.fifth _ (f .t06 (by decide)) (f .t13 (by decide))
    have j : v.a.named v.a.conceived = some v.a.jesus :=
      Rooted.restore v .namesake (by decide) rfl f
    have med := f .t14 (by decide)
    simp [edits] at a
    rcases a with rfl|rfl|rfl|rfl|rfl
    · exact fun p r => (q.2.2 p r).trans q.1
    · exact fun p r => j.trans (congrArg some (q.2.2 p r).symm)
    · exact fun _ => ⟨_,fun n _ => med.1 n⟩
    · exact fun p r _ => (q.2.2 p r).symm ▸ med.2.2.1
    · contradiction
  rw [normal _ _ a]
  rw [mark,if_neg (show k ≠ Key.license from fun h => a (h.symm ▸ (by decide : Key.license ∈ edits)))] at b
  exact Rooted.restore v _ (size.2.2.1 m) b f

def aloneBack (k) := ∀ v, fragment v → test v k
def withOthers (k) := ∀ v, fragment v → apart v k → test v k

theorem answer (k) (m : k ∈ menu) :
    (aloneBack k ↔ mark k = .contained) ∧
    (withOthers k ↔ mark k ≠ .extra) := by
  have lack (a : mark k = .extra) : ¬withOthers k := by
    obtain ⟨v,f,_,n,x⟩ := loss k ((extraMark _ m).mp a)
    exact fun g => n (g v f x)
  refine ⟨⟨?_,restored _ m⟩,⟨fun h d => lack d h,?_⟩⟩
  · intro h
    cases e : mark k with
    | contained => rfl
    | extra => exact (lack e (fun v f _ => h v f)).elim
    | context =>
      have d := (by decide : ∀ j ∈ menu, mark j = .context →
        Rooted.mark j = .context ∧ j ∉ edits) k m e
      exact (Rooted.not_back _ d.1 (fun v f => by rw [← normal _ _ d.2]; exact h v f)).elim
  intro n v f g
  have u : accept v extras :=
    fun i e => g i (size.2.2.2.2.2.2 e) (by rintro rfl; exact n ((extraMark _ m).mpr e))
  exact (balance _).mpr ⟨f,(extraCost v).mpr u⟩ _ m

theorem atPrice (k) (m : k ∈ menu) :
    (∀ v, apart v k → (test v k ↔ fragment v)) ↔ mark k ≠ .extra := by
  rw [← (answer _ m).2]
  constructor
  · exact fun h v f g => (h v g).mpr f
  intro h v g
  refine ⟨?_,fun f => h v f g⟩
  intro a
  apply all
  intro j r
  by_cases e : j = k
  · exact e.symm ▸ a
  exact g j r e

end Basis.Screen
