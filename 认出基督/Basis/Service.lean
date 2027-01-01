import Basis.Mixed

/-!
The earlier "enthroned judge" rule is exactly the old personal-rights
target once the other calendar and classification conditions are paid for.
Try two independent, stronger readings. Does not infer anyone's assent.
-/
namespace Basis.Service
open Fusion Plain
open Canon.Sovereignty (Personal ByNature)
variable (b : Bundle)

abbrev person := Personal (Join.account (test b)) b.authority
abbrev byNature := ByNature (Join.account (test b)) b.authority
def shared := ∀ p i, b.authority p i
def sacred := ∀ p, b.v.a.worship p → ∀ i, b.v.a.live i ∨ b.v.a.dead i → b.authority p i

theorem was_equal (h : assumeAll b.v) : Join.reign (test b) ↔ person b := by
  have f := ready b.v h
  have here := f .t21 _ (h .arrive (by decide))
  constructor
  · exact fun pay i _ => pay _ _ here ((f .t20).1 i)
  · intro mine p i seat _
    have e := Option.some.inj (seat.symm.trans here)
    exact e.symm ▸ mine i (h .everyone (by decide) i)

theorem worship (h : b.v.a.Full) (p) : b.v.a.worship p := by
  have t := h .t25
  rcases (h .t08).2.1 p with rfl | rfl | rfl
  · exact t.1.1
  · exact t.2.1.1
  · exact t.2.2.1

theorem sacred_price (h : assumeAll b.v) : sacred b ↔ shared b :=
  ⟨fun r p i => r p (worship _ (ready b.v h) p) i (h .everyone (by decide) i),
   fun r p _ i _ => r p i⟩

theorem nature_price (h : assumeAll b.v) : byNature b ↔ shared b :=
  ⟨fun r p i => r p ((ready b.v h .t08).2.2.1 p) i (h .everyone (by decide) i),
   fun r p _ i _ => r p i⟩

theorem force (h : assumeAll b.v) (s : sacred b) : Join.reign (test b) :=
  (was_equal _ h).mpr (fun _ _ => (sacred_price _ h).mp s _ _)

theorem difference : assumeAll (scene Thrones.edges).v ∧
    goal (scene Thrones.edges) ∧ person (scene Thrones.edges) ∧
    ¬sacred (scene Thrones.edges) ∧ ¬byNature (scene Thrones.edges) := by
  have h : assumeAll (scene Thrones.edges).v := fun k _ =>
    Price113.already _ (Test.witness True) k
  have no : ¬shared (scene Thrones.edges) :=
    fun s => (by decide : Variant.F ≠ Variant.J) (s Variant.F Variant.i0)
  exact ⟨h,working.1,working.1.2.2,fun u => no ((sacred_price _ h).mp u),
    fun u => no ((nature_price _ h).mp u)⟩

/-- Even Jesus' universal sovereignty cannot identify him as the
permanent holder of the anointed office, nor can tenure create rights. -/
theorem no_identification :
    ∃ w : Bundle, assumeAll w.v ∧ sacred w ∧ person w ∧ ¬goal w := by
  let w : Bundle := {scene [] with authority := fun _ _ => True}
  have h : assumeAll w.v := fun k _ => Price113.already _ (Test.witness True) k
  refine ⟨w,h,fun _ _ _ _ => trivial,fun _ _ => trivial,?_⟩
  intro ok
  have bad : goal (scene []) := ⟨ok.1,ok.2.1,fun _ _ => rfl⟩
  exact (by decide : ¬Thrones.edges ⊆ []) ((value []).mp bad)

theorem no_rights :
    ∃ w : Bundle, assumeAll w.v ∧ Post.thesis w ∧ ¬person w :=
  ⟨Price113.denied,fun k _ => Price113.already _ (Test.witness True) k,
    working.1.2.1.1,fun r => r Variant.i1 (Or.inr rfl)⟩

end Basis.Service
