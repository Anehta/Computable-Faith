import Lean
import Canon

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
  guard ((`Logos).isPrefixOf n || (`Canon).isPrefixOf n)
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
  for n in [`Logos.Creed.Interpretation,`Canon.Free.Data,`Canon.Life.Account,
            `Canon.Source.Domain,`Canon.Paul.Trial,`Canon.Crown.Story,`Canon.SelfReport.Log,`Canon.Court.Hearing,
            `Canon.Sovereignty.Scene] do
    unless (getStructureInfo? (← getEnv) n).isSome do throwError "Unknown record {n}"
    let rows ← withLocalDeclD `m (mkConst n) fun m => fieldsAt m n "m" 0
    groups := groups.push (n.toString,Json.arr rows)
  withLocalDeclD `model (mkConst `Canon.Life.Account) fun m =>
    withLocalDeclD `d (mkApp (mkConst `Canon.OneStory.Notes) m) fun d => do
      let rows ← fieldsAt d `Canon.OneStory.Notes "d" 0
      IO.FS.writeFile "checks/notes.json" (Json.arr rows).pretty
  IO.FS.writeFile "checks/fields.json" (Json.mkObj groups.toList).pretty
