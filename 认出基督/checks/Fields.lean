import Lean
import Basis

/-! Read field types from the elaborated environment. Recurse only into
declared project records (including proposition records such as Laws).
An event : Prop is a piece of data. A proof h : event is a constraint.
We do not split arbitrary conjunctions, and no independence is inferred. -/
open Lean Meta
set_option maxHeartbeats 50000000
set_option pp.maxSteps 300000
set_option pp.deepTerms true
set_option pp.proofs true

def projectRecord (env : Environment) (t : Expr) : Option Name := do
  let n ← t.getAppFn.constName?
  guard ((`Basis).isPrefixOf n || (`Logos).isPrefixOf n || (`Canon).isPrefixOf n)
  guard (getStructureInfo? env n).isSome
  return n

partial def fieldsAt (e : Expr) (n : Name) (path : String) (depth : Nat) :
    MetaM (Array Json) := do
  if depth ≥ 14 then throwError "Unexpected recursive record at {path}"
  let env ← getEnv
  let mut a := #[]
  for f in getStructureFields env n do
    let proj ← mkProjection e f
    let t ← inferType proj
    let key := path ++ "." ++ f.toString
    let nested := projectRecord env t
    let proof ← isProp t
    let some idx := env.getModuleIdxFor? (n ++ f) | throwError "Missing projection: {n}.{f}"
    let mod := env.header.moduleNames[idx.toNat]!
    a := a.push <| Json.mkObj [
      ("path",toJson key),("structure",toJson n.toString),("field",toJson f.toString),
      ("module",toJson mod.toString),("proof",toJson proof),
      ("nested",toJson (nested.map Name.toString)),("type",toJson (← ppExpr t).pretty)]
    if let some sub := nested then
      a := a ++ (← fieldsAt proj sub key (depth+1))
  return a

run_meta do
  let mut groups := #[]
  for n in [`Basis.Setting, `Basis.Thrones.Study, `Basis.Duration.Case, `Basis.Reading.File,
            `Basis.Office.Paper, `Basis.Fusion.Bundle, `Basis.Join.Inquiry, `Basis.Warrant.Dossier,
            `Basis.Support.Network, `Basis.Meeting.Union, `Basis.Narrative.Report, `Basis.Assurance.Inquiry,
            `Basis.Grant.Record, `Basis.Seven.World, `Basis.Diagram.Bits, `Basis.Diagram.Days,
            `Basis.Passion.Reading, `Basis.Reading.Poem, `Basis.Evidence.Situation,
            `Basis.Threefold.Record, `Basis.Threefold.Five, `Basis.Ties.File,
            `Basis.Applied.Case, `Basis.Named.Hearing, `Basis.Appointment.File, `Basis.Simeon.HearingRecord,
            `Basis.Anonymous.File, `Basis.Anointed.File, `Basis.SixCases.Inquiry, `Basis.Bethlehem.Archive,
            `Basis.Replies.Inquiry, `Basis.Outcomes.Record, `Basis.Court.Stakes,
            `Basis.Court.Response, `Basis.Hope.World] do
    unless (getStructureInfo? (← getEnv) n).isSome do throwError "Unknown record {n}"
    let rows ← withLocalDeclD `m (mkConst n) fun m => fieldsAt m n "m" 0
    groups := groups.push (n.toString,Json.arr rows)
  for n in [`Basis.Voice.Reading, `Basis.Commission.Registry, `Basis.Reading.Use,
            `Basis.Reading.Application, `Basis.Bethlehem.Report, `Basis.Replies.Dialogue,
            `Basis.Sight.Lens, `Basis.Jordan.File, `Basis.Seal.Frame, `Basis.Deed.Register,
            `Basis.Correction.Forum] do
    let t := if n == `Basis.Voice.Reading || n == `Basis.Reading.Application || n == `Basis.Bethlehem.Report || n == `Basis.Replies.Dialogue || n == `Basis.Jordan.File || n == `Basis.Seal.Frame || n == `Basis.Deed.Register then mkApp (mkConst n) (mkConst `Nat)
      else mkApp2 (mkConst n) (mkConst `Nat) (mkConst `Nat)
    let rows ← withLocalDeclD `m t fun m => fieldsAt m n "m" 0
    groups := groups.push (n.toString,Json.arr rows)
  let named := `Basis.Hope.History.Reading
  let inst := mkApp3 (mkConst named) (mkConst `Nat) (mkConst `Nat) (mkConst `Nat)
  let detail ← withLocalDeclD `m inst fun m => fieldsAt m named "m" 0
  groups := groups.push (named.toString,Json.arr detail)
  IO.FS.writeFile "checks/fields.json" (Json.mkObj groups.toList).pretty
