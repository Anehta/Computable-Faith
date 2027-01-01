import Zero144
import Alternatives144
import ByTopic144
/-! Public entry point for the frozen 144-input edition.
"49" is a count of specified propositions, not a count of proof
declarations, and no claim of historical truth is a kernel check. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000


theorem each49 (q) (t : q ∈ Outputs.questions) :
    sufficient (fun m => Outputs.result m q) ledger := by
  apply (normal _ _ _).mpr
  exact fun m h => (Outputs.exactList m).mp (project (high m h)) _ t

theorem gapClosed :
    (¬Canon.Enough (law Waiting.pay) (actual Scope.Witness.same) Conclusions.inputs) ∧
    sufficient (fun m => Scope.Witness.same m.s) ledger :=
  ⟨(Scope.Witness.independent _).1,
    (normal _ _ _).mpr (fun m h => samePerson (project (high m h)))⟩

theorem headline :
    ledger.length = 144 ∧ ledger.Nodup ∧
    Outputs.questions.length = 49 ∧ Outputs.base.length = 46 ∧
    sufficient counted ledger ∧
    (∀ xs, sufficient counted xs → 144 ≤ xs.length) ∧
    ∀ q ∈ Outputs.questions,
      sufficient (fun m => Outputs.result m q) ledger ∧
      ¬sufficient (fun m => Outputs.result m q) [none] :=
  ⟨rfl,Minimum.nodup,rfl,rfl,sufficient144.2,Minimum.minimum49.2.2,
    fun q t => ⟨each49 q t,Zero.noConclusion q t⟩⟩

end Basis.Inventory.Edition
