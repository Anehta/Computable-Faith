import Lean
import Canon

/-! Export the concrete menus, selected indices, formulas and signed
supports actually compiled in Lean. Independent tools compare them with
the paper's indices and recalculate the minima. Not imported by Canon. -/
open Lean Canon
open Logos

def lastTag {α : Type} [Repr α] (a : α) :=
  ((reprStr a).splitOn ".").getLast?.getD ""

def menu : Menu.Choice → String
  | .item t => lastTag t
  | .creation w => "W." ++ lastTag w
  | .life l => "L." ++ lastTag l
  | .link => "link"
  | .start => "start"

def crown : Crown.Key → String
  | .reading => "D.reading"
  | .valid => "D.valid"
  | .witness (.reading k) => "A." ++ lastTag k
  | .witness (.sign s) => "S." ++ lastTag s

def clauses (ks : List Crown.Key) (ys : List SelfReport.Key) :=
  ks.map crown ++ ys.map (fun k => "Q." ++ lastTag k)

def combined (p : Links.Pack) :=
  clauses p.1 p.2.1 ++ p.2.2.map (fun k => "H." ++ lastTag k)

def clause : Sovereignty.Clause → String
  | .previous q => menu q
  | .indirect q => crown q
  | .self q => "Q." ++ lastTag q
  | .duty q => "H." ++ lastTag q
  | .sharing => "U" | .owned => "B"

def person (t : Persons.Mark) := "G." ++ lastTag t

def recordKey : Persons.Candidate → String
  | .inl k => clause k
  | .inr a => person a

def lossRows (xs : Cuts.Rows) := xs.map (fun z => z.map recordKey)

def label (k : Dual.Label) := k.1 ++ "." ++ toString k.2
def row (ks : Dual.Row) := ks.map label
def rows (f : Dual.Family) := f.map row

def expr : Logos.Logic.Expr → Json
  | .atom i => toJson i
  | .neg e => toJson #[toJson "!",expr e]
  | .both a b => toJson #[toJson "&",expr a,expr b]
  | .either a b => toJson #[toJson "+",expr a,expr b]
  | .arrow a b => toJson #[toJson ">",expr a,expr b]

def support (x : Logos.Scope.Study) :=
  (x.entry.code,Json.mkObj [
    ("slots",toJson x.entry.binding.slots),("goal",expr (Support.goal x.entry true)),
    ("yes",toJson (rows (Support.rows x.yes))),("no",toJson (rows (Support.rows x.no)))])

def main : IO Unit := do
  let dates := (Life.need .three).flatMap fun l =>
    [Menu.Dates.miss l true,Menu.Dates.miss l false]
  let creation := ([.via,.self,.day,.night] : List Menu.Making.Gap).map Menu.Making.miss
  let cuts := Menu.outside.map (fun i => [i]) ++ creation ++ dates
  let data := Json.mkObj [
    ("menu",toJson (Menu.candidates.map menu)),
    ("routes",toJson (Menu.Paths.catalog.map (List.map menu))),
    ("cuts",toJson (cuts.map (List.map menu))),
    ("crown",toJson (clauses Crown.entire SelfReport.five)),
    ("titles",toJson (SelfReport.options.map fun p => clauses p.1 p.2)),
    ("steps",toJson (Court.seven.map (fun k => "H." ++ lastTag k))),
    ("named",toJson ((Links.rows false).map combined)),
    ("personal",toJson ((Links.rows true).map combined)),
    ("cells",toJson (Sovereignty.cells.map fun c => Json.mkObj [
      ("share",toJson c.mode.share), ("inherent",toJson c.mode.inherent),
      ("given22",toJson c.given22), ("chosen",toJson (combined c.chosen))])),
    ("all80",toJson (Sovereignty.allKeys.map clause)),
    ("five",toJson (Persons.five.map person)),
    ("variants",toJson (Persons.variants.map fun t => t.1.map clause ++ t.2.map person)),
    ("cores",toJson (Menu.Paths.catalog.map fun x => (Persons.core x).map clause)),
    ("lossGroups",toJson (lossRows Cuts.rows)),
    ("byHand",toJson (lossRows Cuts.small)),
    ("trimmedGroups",toJson (lossRows Cuts.large)),
    ("unused85",toJson (Cuts.unused.map recordKey)),
    ("common44",toJson (Cuts.fortyFour.map recordKey)),
    ("eightChoices",toJson (lossRows Cuts.eight)),
    ("lossCost",toJson ((List.range 4).map Sovereignty.lossCost)),
    ("details",toJson (Canon.Detail.allKeys.map lastTag)),
    ("masks",toJson Canon.Detail.masks),
    ("main",toJson (row Logos.Repair.removed)),
    ("clauses",Json.mkObj (Support.allLaws.map fun p => (label p.1, expr p.2))),
    ("goals",Json.mkObj (Basis.allStudies.map support)),
    ("practice",toJson Scripture.practicalNames),
    ("unresolved",toJson Survey.free),
    ("eight",toJson Logos.Refinement.options),
    ("objections",toJson (Bank.trials.flatten.map fun c => (row c.drop,c.toggled))),
    ("essential",toJson (row Bank.essential)),("triples",toJson (rows Bank.triples)),
    ("shared",toJson (row Exchange.common)),("shortest",toJson (row Scripture.shortest)),
    ("alternate",toJson (row Scripture.alternate)),("force",toJson (row (Scripture.only Scripture.material))),
    ("textRoutes",toJson (rows Scripture.joint)),
    ("fullTruth",toJson ((List.range 807).map Logos.Joint.affirm.testBit))]
  IO.FS.writeFile "checks/compiled.json" data.compress
