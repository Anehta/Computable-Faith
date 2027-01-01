import Basis.ChoiceGaps

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

/- The proof and the independent justification for a preference must be
kept distinct. The local obligation can have exactly the price of the
answer even when the full obligation can be false for unrelated reasons. -/
variable {I : Type} (p t : Plan I) (preferred : Plan I → Prop) (i : I)
def instanceOnly := better p t (delete p i) → preferred (delete p i)
def others := ∀ r, r ≠ delete p i → better p t r → preferred r

theorem iffFalse (a : p i) :
    better p t (delete p i) ↔ ¬t i := by
  refine ⟨?_,cut p _ _ a⟩
  rintro ⟨_,_,j,h,c,b⟩ u
  have e : j = i := Classical.byContradiction (fun n => b ⟨h,n⟩)
  exact c (e.symm ▸ u)

theorem alias (a : p i) (d : ¬preferred (delete p i)) :
    instanceOnly p t preferred i ↔ t i := by
  rw [instanceOnly,iffFalse p _ _ a]
  exact ⟨fun h => Classical.byContradiction (fun n => d (h n)),fun g h => (h g).elim⟩

theorem separate (a : p i) (d : ¬preferred (delete p i)) :
    values p t preferred ↔ t i ∧ others p t preferred i := by
  constructor
  · exact fun h => ⟨(alias _ _ _ _ a d).mp (h _),fun r _ => h r⟩
  intro g r
  by_cases e : r = delete p i
  · subst r
    exact (alias _ _ _ _ a d).mpr g.1
  exact g.2 r e

open Sight (image info)
variable (w : Inquiry) (v : Venue) (f : Voice w)
abbrev asserted := policy f (spoken w v)
abbrev judged := real f (trueOf (named w) w.d)
abbrev target := slot f Topic.messiah

theorem aliasAtTrial (a : holding w v) (q : (info w).goal .t07)
    (u : dispute w v f .access) (b : dispute w v f .edit) (c : dispute w v f .choice) :
    instanceOnly (asserted w v f) (judged w f) f.prefer (target w f) ↔ named w := by
  have h : asserted w v f (target w f) := (yes _ _ _).mpr (speech _ _ _ v a)
  have n := c _ (removeOne f (image w) _ _ q u b (target w f))
  exact (alias _ _ _ _ h n).trans (meaning f _ .messiah)

theorem splitAtTrial (a : holding w v) (q : (info w).goal .t07)
    (u : dispute w v f .access) (b : dispute w v f .edit) (c : dispute w v f .choice) :
    dispute w v f .concern ↔ named w ∧
      others (asserted w v f) (judged w f) f.prefer (target w f) := by
  have h : asserted w v f (target w f) := (yes _ _ _).mpr (speech _ _ _ v a)
  have n := c _ (removeOne f (image w) _ _ q u b (target w f))
  exact (separate _ _ _ _ h n).trans (and_congr (meaning f _ .messiah) Iff.rfl)

theorem independent (m : Jordan.C w → Prop) (k) (a : k ≠ Rule.concern) :
    dispute (Jordan.retitle w m) v f k ↔ dispute w v f k := by
  cases k <;> first | exact Iff.rfl | contradiction

end Basis.Correction
