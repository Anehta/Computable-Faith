import Basis.AtlasConsequences
import Basis.Apart
namespace Basis.Hope.History
open Canon.Free Logos Basis.Screen Variant
open Basis.Screen.ByQuestion (route inProof commonSeat installs)
set_option maxRecDepth 9500
set_option maxHeartbeats 14000000

def remaining := menu.erase Key.returnPledge
def kept (v : Setting) := apart v .returnPledge
theorem size : remaining.length = 81 ∧ remaining.Nodup ∧
    Key.returnPledge ∉ remaining ∧ Key.arrive ∉ remaining := by
  exact ⟨rfl,List.Nodup.sublist (List.erase_sublist _ _) Screen.size.2.1,by decide,by decide⟩

theorem contents (k) : k ∈ remaining ↔ k ∈ menu ∧ k ≠ .returnPledge := by
  exact (List.Nodup.mem_erase_iff Screen.size.2.1).trans and_comm

theorem equivalent (v) : kept v ↔ accept v remaining := by
  constructor
  · intro h k m
    obtain ⟨g,d⟩ := (contents k).mp m
    exact h k g d
  intro h k m d
  exact h k ((contents k).mpr ⟨m,d⟩)

theorem earlySteps (v) (h : kept v) : v.a.ascends v.a.jesus v.a.ascent ∧
    v.a.seat v.a.jesus v.a.ascent ∧ v.a.throne v.a.ascent = some v.a.jesus :=
  installs v (Screen.ByQuestion.smaller ((equivalent _).mp h) (by decide))

theorem directAlias (v) (h : kept v) :
    test v .returnPledge ↔ v.a.appears v.a.jesus v.a.coming :=
  ⟨fun f => f (earlySteps v h).1,fun g _ => g⟩

theorem before (v) (h : kept v) :
    v.a.goal .t01 ∧ v.a.goal .t11 ∧ v.a.goal .t14 ∧ v.a.goal .t21 :=
  ⟨inProof v _ h _ (by decide) (by decide),inProof v _ h _ (by decide) (by decide),
   inProof v _ h _ (by decide) (by decide),inProof v _ h _ (by decide) (by decide)⟩

theorem whole (v) (h : kept v) (m : v.a.appears v.a.jesus v.a.coming) :
    base v := by
  intro k u
  by_cases d : k = .returnPledge
  · subst k; exact (directAlias v h).mpr m
  exact h k u d

/- Changing just who appears and when. The 81 other inputs, the ascension,
all the other thirty doctrinal targets and the ordering are retained. -/
abbrev altered (f : Position → Nat → Prop) : Setting :=
  {good with a := {good.a with appears := f}}

theorem others (f : Position → Nat → Prop) (i) (g : i ≠ .t19) : (altered f).a.goal i := by
  have p := Audit.ordinary i
  cases i <;> first | exact p | contradiction

theorem sameBase (f : Position → Nat → Prop) : kept (altered f) := by
  intro k m g
  have h := original good (fun j _ => Rooted.complete j) k m
  by_cases d : k = .meet
  · subst k
    intro q a
    apply (show Source.four good from h) q
    cases a with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ t => exact .positive _ t
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases r : k = .jurisdiction
  · subst k
    have a : Rooted.returnCourt good := Rooted.complete .jurisdiction
    intro p e _ i u
    have z := (Audit.ordinary .t19).2.2.1
    have eq := Option.some.inj (e.symm.trans z)
    subst p
    exact a _ z (Audit.ordinary .t19).2.2.2 i u
  cases k <;> rename_i p <;> cases p <;> first | exact h | contradiction

theorem noAppearance : ∃ v, kept v ∧ (∀ i, i ≠ .t19 → v.a.goal i) ∧
    v.a.ascent < v.a.coming ∧ ¬v.a.goal .t19 ∧ ∀ p d, ¬v.a.appears p d :=
  ⟨_,sameBase (fun _ _ => False),others _,by decide,
    fun a => a.2.2.2,fun _ _ h => h⟩

theorem notFuture : ∃ v, base v ∧ v.a.Full ∧ v.a.ascent < v.a.coming ∧
    ∃ today, v.a.coming < today ∧ ∀ d, today < d → ¬v.a.appears v.a.jesus d := by
  refine ⟨good,original _ (fun j _ => Rooted.complete j),Audit.ordinary,
    by decide,10,by decide,?_⟩
  intro d h s
  have t : d = 9 := s.2.1
  omega

end Basis.Hope.History
