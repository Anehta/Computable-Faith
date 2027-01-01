import Witness
import Reverse
import Basis.RoadExamples

/-! Machine-readable membership lists for the printed and online tables.
"0" denotes the explicit A0 entry. 201..205, 301..307, 401..411
are the additional B, C and F rows, respectively. -/
namespace Basis.Inventory.Print
open Canon.Free Canon.Existence JointWitness
open CompleteWork (Cost Further)

def b : Bonus → Nat
  | .david => 201
  | .king => 202
  | .later => 203
  | .assurance => 204
  | .death => 205

def c : Further → Nat
  | .song => 301
  | .right => 302
  | .work .strength => 303
  | .work .commission => 304
  | .work .teaching => 305
  | .work .initial => 306
  | .work .tenure => 307

def future : Waiting.Add → Nat
  | .purpose => 401
  | .gift => 402
  | .faithful => 403
  | .death => 404
  | .life => 405
  | .home => 406
  | .meeting => 407
  | .pending => 408
  | .past => 409
  | .observation => 410
  | .date => 411

def idOf (i : Key) := Basis.number i + 1
def encode : Cost → Nat
  | .inl (.inl k) => idOf k
  | .inl (.inr k) => b k
  | .inr k => c k

def inventory {α : Type} (f : α → Nat) (xs : List (Option α)) :=
  xs.map (fun x => (x.map f).getD 0)

def emit (s : String) (xs : List Nat) := IO.println (s ++ " " ++ toString xs)

#eval emit "base" (inventory idOf (includeA0 Role.otherMenu))
#eval emit "alternative" (inventory idOf (includeA0 Role.menu))
#eval emit "title" (inventory encode (includeA0 (middle Role.otherMenu)))
#eval emit "broad" (inventory encode selected)
#eval emit "literal" (inventory (Sum.elim encode future) (includeA0 (Scope.menu false)))
#eval emit "final" (inventory (Sum.elim encode future) (includeA0 (Scope.menu true)))
#eval emit "waiting" (inventory (Sum.elim encode future) (includeA0 Waiting.menu))
#eval emit "extra" (Reverse.residue.map encode)
#eval emit "background" (Reverse.context.map encode)
#eval emit "earlier" (inventory encode (includeA0 (CompleteWork.bill true)))
#eval emit "short" (inventory idOf (includeA0 Screen.menu))
#eval emit "unused" (Scope.unused.map idOf)
#eval emit "catalogue" (inventory (Sum.elim encode future) (includeA0 Scope.catalogue))
#eval emit "plan000" (inventory (Sum.elim encode future) (includeA0 (Scope.route false false false)))
#eval emit "plan001" (inventory (Sum.elim encode future) (includeA0 (Scope.route false false true)))
#eval emit "plan010" (inventory (Sum.elim encode future) (includeA0 (Scope.route false true false)))
#eval emit "plan011" (inventory (Sum.elim encode future) (includeA0 (Scope.route false true true)))
#eval emit "plan100" (inventory (Sum.elim encode future) (includeA0 (Scope.route true false false)))
#eval emit "plan101" (inventory (Sum.elim encode future) (includeA0 (Scope.route true false true)))
#eval emit "plan110" (inventory (Sum.elim encode future) (includeA0 (Scope.route true true false)))
#eval emit "plan111" (inventory (Sum.elim encode future) (includeA0 (Scope.route true true true)))
#print axioms coreCount
#print axioms middleCount
#print axioms total
#print axioms realized
#print axioms noTitle
#print axioms Reverse.comparison
#print axioms Reverse.direct
#print axioms Reverse.exactReverse
#print axioms Reverse.lower
#print axioms Reverse.assurance
#print axioms Waiting.sufficient
#print axioms Waiting.realized
#print axioms Waiting.insufficient
#print axioms ReturnCheck.universal
#print axioms ReturnCheck.restore118
#print axioms ReturnCheck.equivalent
#print axioms ReturnCheck.sufficient
#print axioms ReturnCheck.realized
#print axioms Scope.literal
#print axioms Scope.positive
#print axioms Scope.actualWitness
#print axioms Scope.Cases.noWelcome
#print axioms Scope.allNeeded
#print axioms Scope.welcomed
#print axioms Role.royalCost
#print axioms Jordan.totals
#print axioms Scope.classify
#print axioms Scope.shortest
#print axioms Scope.options
#print axioms Scope.anyRoute
#print axioms Scope.fullClass
#print axioms Scope.exactForm
#print axioms Scope.distinctForms
#print axioms Scope.everyPlanHasAModel
#print axioms Scope.originalText
#print axioms Scope.Witness.twoModels
#print axioms Scope.Witness.independent
end Basis.Inventory.Print
