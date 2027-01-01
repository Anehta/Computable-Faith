import Bare
namespace Basis.Inventory.Conclusions
def emit (label : String) (xs : List Claim) :=
  IO.println (label ++ " " ++ toString (xs.map number))

#eval emit "all" list
#eval emit "direct" direct
#eval emit "excluded" omitted
#eval emit "goals" consequences
#eval emit "consequencesFromOthers" redundant
#eval emit "small" small
#eval emit "basis" basis
#eval IO.println ("inputs " ++ toString inputs.length)
#eval list.forM (fun i => IO.println ("topic " ++ toString (number i) ++ " " ++ reprStr i))
#print axioms from122
#print axioms eachFrom122
#print axioms unfoldTarget
#print axioms allDays
#print axioms references
#print axioms directIsPaid
#print axioms oneAtEnd
#print axioms restore
#print axioms Separate.each
#print axioms alone
#print axioms exact41
#print axioms exact44
#print axioms minimum41
#print axioms minimum44
#print axioms fullPrice
#print axioms substance
#print axioms indexed
#print axioms uniqueNumber
#eval IO.println ("shortInputs " ++ toString Costs.shortInputs.length)
#print axioms Costs.minimumInputs
#print axioms Costs.drop113
#print axioms Costs.eachSmaller
#print axioms Costs.minimumFor38
#print axioms Costs.counter
#print axioms Costs.needed
#print axioms Costs.gap
#print axioms Costs.witnessIff
#print axioms Costs.witnessPrice
#print axioms Bare.singleModel
#print axioms Bare.a0Only
end Basis.Inventory.Conclusions
