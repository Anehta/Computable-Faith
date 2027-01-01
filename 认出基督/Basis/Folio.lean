import Basis.Ledger81
import Basis.Scale

/-!
Full cost of rereading the record while keeping the earlier economic
question open. The titles belong to the very same inquiry as the 22 items.
We may also demand the lordship and personal authority clauses.
-/
namespace Basis.Folio
open Canon.Free Seven Casebook Passion
set_option maxHeartbeats 5800000
set_option maxRecDepth 4096

inductive Ticket where
  | key (f : Fee)
  | caption | body | aim | loss
  deriving DecidableEq

abbrev File := World × Passion.Reading

def pay (w : File) : Ticket → Prop
  | .key (.assumption k) => external k → ask w.1.b.v k
  | .key f => Casebook.pay w.1 f
  | .caption => w.2.caption
  | .body => w.2.burial
  | .aim => w.2.cup
  | .loss => death w.1.b.v

def want (l : Bool) (i : Wish) (w : File) :=
  title w.1 i ∧ Split.target (w.1.b.v,w.2) ∧
    (l = true → w.1.b.v.a.lord w.1.b.v.a.jesus ∧ Service.person w.1.b)
def aims (l : Bool) : Aim := if l then .lord else .together

def four := [Ticket.caption,.body,.aim,.loss]
def project : Ticket → Option Fee
  | .key f => some f
  | _ => none
def old := sceneKeys.map Fee.assumption
def extend (xs : List Ticket) := xs.filterMap project ++ old

theorem member (xs : List Ticket) (f) :
    f ∈ extend xs ↔ Ticket.key f ∈ xs ∨ f ∈ old := by
  have p : f ∈ xs.filterMap project ↔ Ticket.key f ∈ xs := by
    rw [List.mem_filterMap]
    constructor
    · rintro ⟨t,m,b⟩
      cases t with
      | key x =>
        obtain rfl := Option.some.inj b
        exact m
      | _ => contradiction
    · exact fun x => ⟨_,x,rfl⟩
  rw [extend,List.mem_append,p]

theorem from_old (w : World) (xs) (h : ∀ j ∈ extend xs, Casebook.pay w j) :
    Short.allows w.b.v sceneKeys ∧ ∀ i ∈ xs, pay (w,accepted) i := by
  have s : Short.allows w.b.v sceneKeys :=
    fun k m => h (.assumption k) ((member _ _).mpr (.inr (List.mem_map.mpr ⟨k,m,rfl⟩)))
  refine ⟨s,?_⟩
  intro i m
  cases i with
  | key j =>
    have a := h j ((member _ _).mpr (.inl m))
    cases j with
    | assumption k => exact fun _ => (old_pass _ s k).mp a
    | _ => exact a
  | loss => exact (forward _ s).2.1
  | _ => rfl

theorem reduce (l i xs) (ok : Canon.Enough pay (want l i) xs) :
    Canon.Enough Casebook.pay (Casebook.goal (aims l) i) (extend xs) := by
  intro w h
  obtain ⟨s,t⟩ := from_old w xs h
  obtain ⟨a,b,c⟩ := ok (w,accepted) t
  have d := (forward _ s).1
  have e := return_goals _ s ((Split.compare _ _).mpr ⟨b,by unfold clock at d; omega⟩)
  cases l
  · exact ⟨a,e⟩
  · exact ⟨a,e,c rfl⟩

theorem able (v : Setting) (c) (h : allExcept v) (u : Nine.up v) (f : Fee) :
    pay (embed v,c) (.key f) := by
  cases f with
  | assumption k => exact h k
  | edge j =>
    cases j with
    | old k => cases k <;> rfl
    | _ => rfl
  | person => rfl
  | right => exact fun _ _ _ _ => trivial
  | point => exact u

theorem requires (l i xs) (ok : Canon.Enough pay (want l i) xs) : four ⊆ xs := by
  have d (v : Setting) (c : Passion.Reading) (h : allExcept v) (u : Nine.up v)
      (p : Ticket.caption ∈ xs → c.caption = true)
      (q : Ticket.body ∈ xs → c.burial = true)
      (r : Ticket.aim ∈ xs → c.cup = true)
      (a : Ticket.loss ∈ xs → death v) : c = accepted ∧ death v := by
    apply Split.reference
    apply (ok (embed v,c) _).2.1
    intro j m
    cases j with
    | key f => exact able v c h u f
    | caption => exact p m
    | body => exact q m
    | aim => exact r m
    | loss => exact a m
  have e : death Variant.good := fun g => g.elim Bool.false_ne_true (fun h => h.2.2.1 rfl)
  have c := fun (y : Passion.Reading) => d Variant.good y base ⟨rfl,rfl⟩
  have x : ∀ k ∈ four, k ∈ xs := by
    intro k m
    apply Classical.byContradiction
    intro no
    simp only [four,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl
    · have f := c ⟨false,true,true⟩ (fun z => (no z).elim) (fun _ => rfl) (fun _ => rfl) (fun _ => e)
      exact (by decide : (⟨false,true,true⟩ : Passion.Reading) ≠ accepted) f.1
    · have f := c ⟨true,false,true⟩ (fun _ => rfl) (fun z => (no z).elim) (fun _ => rfl) (fun _ => e)
      exact (by decide : (⟨true,false,true⟩ : Passion.Reading) ≠ accepted) f.1
    · have f := c ⟨true,true,false⟩ (fun _ => rfl) (fun _ => rfl) (fun z => (no z).elim) (fun _ => e)
      exact (by decide : (⟨true,true,false⟩ : Passion.Reading) ≠ accepted) f.1
    · exact (d alive accepted preserved_alive ⟨rfl,rfl⟩ (fun _ => rfl) (fun _ => rfl)
        (fun _ => rfl) (fun z => (no z).elim)).2 (.inr (by decide : (3:Nat) ≠ 4))
  exact fun _ m => x _ m

end Basis.Folio
