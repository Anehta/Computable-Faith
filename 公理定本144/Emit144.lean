import Edition144
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Export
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


def ident : Token → Nat :=
  Sum.elim (Sum.elim encode future) (fun i => 501 + additions.indexOf i)
def numberOf (i : Topic) := 45 + topics.indexOf i
def slot : Outputs.Question → Nat := Sum.elim Conclusions.number numberOf
#eval emit "ledger" (inventory ident ledger)
#eval emit "questions" (Outputs.questions.map slot)
#eval emit "core" (Outputs.base.map slot)
#eval emit "catalogue" (inventory ident (includeA0 (plan Scope.catalogue)))
#eval emit "lost" (additions.map (numberOf ∘ Trials.lost))
#eval emit "signs" (inventory ident (includeA0 Recognition.first))
#eval emit "unique" (inventory ident (includeA0 Recognition.narrow))
#eval emit "simeon" (inventory ident (includeA0 Paths.throughWitness))
#eval emit "toggles" [idOf .son,idOf .sonAlone,410,idOf .returnPledge,409,idOf .arrive]
#eval topics.forM (fun i => emit ("need" ++ toString (numberOf i)) ((Detail.needs i).map (ident ∘ add)))
#eval emit "same" (Detail.meetOnly.map (ident ∘ add))
#eval additions.forM (fun i => IO.println ("input " ++ toString (ident (add i)) ++ " " ++ reprStr i))
#eval topics.forM (fun i => IO.println ("answer " ++ toString (numberOf i) ++ " " ++ reprStr i))
#eval [false,true].forM fun a => [false,true].forM fun r => [false,true].forM fun d =>
  emit ("route" ++ toString a.toNat ++ toString r.toNat ++ toString d.toNat)
    (inventory ident (Alternatives.form a r d))

#print axioms inherited
#print axioms sizes
#print axioms Minimum.nodup
#print axioms sufficient144
#print axioms Minimum.minimum49
#print axioms Minimum.minimumFull
#print axioms Minimum.cut
#print axioms Minimum.jointly
#print axioms Outputs.counts
#print axioms Outputs.exactList
#print axioms Outputs.minimum46
#print axioms Outputs.exactly
#print axioms Recognition.direct
#print axioms Recognition.withoutSimeon
#print axioms Paths.positive
#print axioms Paths.unique
#print axioms Paths.exact16
#print axioms Paths.exact20
#print axioms Paths.exact22
#print axioms Paths.inside
#print axioms Trials.twoPeople
#print axioms Trials.eachNecessary
#print axioms oneWitness
#print axioms firstForEveryOne
#print axioms newConclusion
#print axioms Alternatives.classification
#print axioms Alternatives.shortest
#print axioms Alternatives.separate
#print axioms Alternatives.fixedForm
#print axioms Alternatives.catalogue
#print axioms Zero.allEightAbsent
#print axioms Zero.simultaneous
#print axioms Zero.noConclusion

#print axioms Detail.precise
#print axioms Detail.minimumFor
#print axioms Detail.four
#print axioms Detail.fourMinimum
#print axioms each49
#print axioms gapClosed
#print axioms headline

end Export
end Basis.Inventory.Edition
