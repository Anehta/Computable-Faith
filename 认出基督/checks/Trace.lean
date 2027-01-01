import Lean
import Basis

/-!
Produce an explanatory index of the types and declaration references
actually present in Lean. This file is a separate reporting tool. It
does not supply any constants to Basis or to the replay environment.
-/
open Lean Meta

def projectNames (e : Expr) : Array String :=
  ((e.getUsedConstants.filter fun n => ((`Basis).isPrefixOf n || (`Canon).isPrefixOf n || (`Logos).isPrefixOf n)).map Name.toString).qsort (· < ·)

set_option maxRecDepth 16384
set_option maxHeartbeats 500000000
set_option pp.maxSteps 500000
set_option pp.deepTerms true
set_option pp.proofs false

run_meta do
  let env ← getEnv
  let input ← IO.FS.readFile "checks/Axioms.lean"
  let mut list : NameSet := {}
  for line in input.splitOn "\n" do
    if line.startsWith "#print axioms " then
      let n := (line.drop 14).trim.toName
      match env.find? n with
      | some (.thmInfo _) => list := list.insert n
      | _ => throwError "Missing verified theorem {n}"
  let mut entries : Array Json := #[]
  for idx in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[idx]!
    if (`Basis).isPrefixOf mod then
      for c in env.header.moduleData[idx]!.constants do
        if !c.isUnsafe && !c.isPartial then
          let named := list.contains c.name
          let body := c.value?.map projectNames |>.getD #[]
          let spec := projectNames c.type
          let fields := ((getStructureInfo? env c.name).map (·.fieldNames) |>.getD #[]).map Name.toString
          let projection := match getStructureInfo? env c.name.getPrefix with
            | none => false
            | some st => st.fieldNames.any fun n => c.name.getPrefix ++ n == c.name
          let showType := named || projection
          let statement ← if showType then do
            pure (← ppExpr c.type).pretty else pure ""
          if (`Basis).isPrefixOf c.name then
            entries := entries.push (Json.arr #[toJson c.name.toString,toJson mod.toString,
              toJson statement,toJson spec,toJson body,toJson fields])
  IO.FS.writeFile ".lake/trace.json" (toJson entries).compress
  IO.println s!"INDEX {entries.size}"
