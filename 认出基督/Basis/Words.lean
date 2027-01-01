import Basis.Pair

/-!
Four language commitments for the fixed reports. Inspect both directions.
The first label has to be independently evidenced, even though it contains
no later name. With the other assumptions it is logically equivalent to
the classification of this particular third report.
-/
namespace Basis.Words
open Criteria Pair

abbrev Sense := Profile Mark → Prop

inductive Law where
  | first | second | more | both
  deriving DecidableEq, Repr

def laws : List Law := [.first,.second,.more,.both]
def assumes (w : Sense) : Law → Prop
  | .first => w psalms
  | .second => w qumran
  | .more => upward w
  | .both => together w

def valid (w : Sense) (s : List Law) := ∀ i ∈ s, assumes w i

theorem list : laws.Nodup ∧ laws.length = 4 ∧ ∀ i, i ∈ laws := by
  refine ⟨by decide,rfl,?_⟩
  intro i
  cases i <;> decide

theorem general (w : Sense) (s : valid w laws) {x : Profile Mark}
    (ok : below common x) : w x :=
  (two _ _ _).mpr (fun k p => ok k ((meet_pair _ _ k).mpr p)) w
    (s .more (by decide)) (s .both (by decide)) (s .first (by decide)) (s .second (by decide))

theorem hardest : valid (below common) laws := by
  intro i _
  cases i with
  | first => exact fun _ h => h false
  | second => exact fun _ h => h true
  | more => exact fun {_ _} h a f v => h f (a f v)
  | both => exact fun {_ _} a b f v => ⟨a f v,b f v⟩

theorem exact_profile (x : Profile Mark) :
    (∀ w, valid w laws → w x) ↔ below concord x := by
  constructor
  · exact fun g f h => g _ hardest f ((data _).mpr h)
  · exact fun h w p => general w p (fun f a => h f ((data _).mp a))

def single (k : Mark) : Sense := fun x => x k
theorem one (k : Mark) : upward (single k) ∧ together (single k) :=
  ⟨fun {_ _} h => h _,fun {_ _} a b => ⟨a,b⟩⟩

def needsMore (x : Profile Mark) := x .spirit → x .divide
def against : Law → Sense
  | .first => single .dynasty
  | .second => single .divide
  | .more => needsMore
  | .both => fork

theorem against_later (i : Law) : ¬against i later := by
  cases i <;> simp only [against,single,needsMore,fork,later] <;> decide

theorem others (i j : Law) (ne : j ≠ i) : assumes (against i) j := by
  cases i <;> cases j <;> try exact (ne rfl).elim
  all_goals simp only [against,assumes]
  all_goals first
    | exact (one _).1
    | exact (one _).2
    | exact rival.1
    | exact (fun {_ _} a b t => ⟨a t.1,b t.2⟩ : together needsMore)
    | unfold single psalms; decide
    | unfold single qumran; decide
    | unfold needsMore psalms; decide
    | unfold needsMore qumran; decide
    | unfold fork psalms; decide
    | unfold fork qumran; decide

theorem exact (s : List Law) :
    (∀ w, valid w s → w later) ↔ laws ⊆ s := by
  constructor
  · intro h i _
    apply Classical.byContradiction
    intro no
    exact against_later i (h _ (fun j m => others i j (fun e => no (e ▸ m))))
  · intro incl w a
    exact general _ (fun i m => a i (incl m)) ((boundary _ _).mp trial)

theorem subset : below later psalms := by
  intro k
  cases k <;> unfold later psalms <;> decide

theorem caution (w : Sense) (up : upward w) (both : together w) (q : w qumran) :
    w psalms ↔ w later :=
  ⟨fun p => shared_reading w up both p q,up subset⟩

def extra (x : Profile Mark) := x .divide ∨ x .dynasty ∨ x .spirit

theorem second_not_first :
    ∃ w, w psalms ∧ w later ∧ upward w ∧ together w ∧ ¬w qumran :=
  ⟨single .spirit,by unfold single psalms; decide,by unfold single later; decide,
   (one _).1,(one _).2,by unfold single qumran; decide⟩

theorem need_not_intersect :
    ∃ w, w psalms ∧ w qumran ∧ w later ∧ upward w ∧ ¬together w := by
  have a : extra psalms := by unfold extra psalms; decide
  have b : extra qumran := by unfold extra qumran; decide
  refine ⟨extra,a,b,by unfold extra later; decide,?_,?_⟩
  · intro u v h p
    exact p.imp (h _) (Or.imp (h _) (h _))
  · exact fun h => (by unfold extra meet psalms qumran; decide : ¬extra (meet psalms qumran)) (h a b)

theorem need_not_increase :
    ∃ w, w psalms ∧ w qumran ∧ w later ∧ together w ∧ ¬upward w := by
  let w : Sense := fun x => x .staff → x .dynasty
  have q : w qumran := by unfold w qumran; decide
  refine ⟨w,by unfold w psalms; decide,q,by unfold w later; decide,
    fun {_ _} a b h => ⟨a h.1,b h.2⟩,?_⟩
  intro up
  let t : Profile Mark := fun k => k = .staff
  have l : w (fun _ => False) := fun h => h.elim
  have i : below (fun _ => False) t := fun _ h => h.elim
  have e : t .dynasty := up i l rfl
  cases e

end Basis.Words
