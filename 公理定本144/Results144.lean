import Detail144

/-! The old witness of welcome need not be the old witness of the
encounter. A derivation for every welcomed individual closes this gap.
Service and incorruptibility are proved by induction over days. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Deductions
theorem all (s : Scene) (r : Record s) (a : Background s) (e : extraFacts s)
    (h : allNew s r) : ∀ q, answer s r q :=
  fun q => Detail.upper s r a e.2 e.1 q (fun i _ => h i)
end Deductions

attribute [local instance] memToken memTicket memOpt

theorem high : Canon.Enough pay full fixed := by
  intro m h
  obtain ⟨u,v⟩ := (split _ m).mp h
  have a := Scope.high true _ u
  have d : extra m.s.w .david := u (Scope.b .david) (by decide)
  exact ⟨a,Deductions.all _ _ (priorData a) ⟨d,Scope.basePaid u .everyone (by decide)⟩ v⟩

theorem project {m : Model} (h : full m) : counted m :=
  ⟨fun i _ => (Conclusions.unfoldTarget _).mp h.1 i (Conclusions.inList i),h.2⟩

theorem sufficient144 : sufficient full ledger ∧ sufficient counted ledger :=
  ⟨(normal _ _ _).mpr high,(normal _ _ _).mpr (fun m h => project (high m h))⟩

theorem samePerson {m : Model} (h : counted m) : Scope.Witness.same m.s := by
  obtain ⟨i,p⟩ := (h.2 .meeting).1
  exact ⟨i,p,((h.2 .meeting).2 i p).2.2⟩

/-- One existential quantifier binds the whole account. It is not
legitimate to move from separate existential claims to this statement. -/
def wholeLife (m : Model) :=
  ∃ i, received m.s i ∧ sited i ∧
    m.r.adopted i ∧ m.r.heir i ∧ m.r.pleads i ∧ ¬m.r.condemned i ∧
    m.r.changed i (day m.s) ∧
    (∀ t, day m.s ≤ t → (data m.s).alive i t ∧ m.r.clothed i t ∧ m.r.serves i t) ∧
    (∀ t, (data m.s).beginning ≤ t → (data m.s).Future i t)
where
  sited (i : men m.s) := m.s.x.land i (day m.s) ∧ met m.s i (day m.s)

theorem oneWitness {m : Model} (h : counted m) : wholeLife m := by
  obtain ⟨i,v⟩ := (h.2 .meeting).1
  have f := h.2 .family i (.inr v)
  have j := h.2 .judgement i (.inr v)
  have a := h.2 .renewal i v
  exact ⟨i,v,((h.2 .meeting).2 i v).2,f.1,f.2,j.1,j.2,a.1,
    fun t u => ⟨a.2 t u,h.2 .lasting i v t u,h.2 .service i v t u⟩,
    (h.1 (.original .t31) (by decide)).2.1 i v⟩

theorem firstForEveryOne {m : Model} (h : counted m) (i : men m.s) (v : received m.s i) :
    Time.first (fun t => m.s.x.land i t ∧ met m.s i t ∧
      ∀ u, t ≤ u → (data m.s).alive i u ∧ ¬(history m.s).mortality u) (day m.s) := by
  have n := (h.1 .opening (by decide))
  obtain ⟨_,_,_,g⟩ := n.1
  obtain ⟨_,l,f⟩ := (h.2 .meeting).2 i v
  exact ⟨⟨l,f,fun t a => ⟨(h.2 .renewal i v).2 t a,(g t a).2⟩⟩,
    fun t b => n.2 t ⟨i,b⟩⟩

theorem newConclusion : sufficient wholeLife ledger :=
  (normal _ _ _).mpr (fun m h => oneWitness (project (high m h)))

end Basis.Inventory.Edition
