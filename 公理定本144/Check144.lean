import Lean
import Lean.Replay

/-! Replay the edition over its imported library, or the entire
project dependency closure over Std in whole mode. Adapted from volume V. -/
open Lean

/-- Use the unmodified Lean 4.14 replay for every module, in a fresh
worker thread for independent heartbeat accounting. The predecessor's
kernel-checked environment is the only project state passed forward.
There is no concurrent mutation, retry on error, or relaxed trust. -/
def verifyModule (mod : Name) (group : Std.HashMap Name ConstantInfo)
    (prev : Environment) : IO (Environment × Nat) := do
  if debug.skipKernelTC.get {} || prev.header.trustLevel != 0 then
    throw <| IO.userError "Kernel checking required"
  let worker ← IO.asTask (do
    let before ← IO.getNumHeartbeats
    let result ← Environment.replay group prev
    let done ← IO.getNumHeartbeats
    return (result, (done-before)/1000)) Task.Priority.dedicated
  match ← IO.wait worker with
  | .ok r => return r
  | .error ex => throw <| IO.userError s!"Replay failed in {mod}: {ex}"

def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let both := args == ["whole"]
  let root := `Edition144
  let baseModules : Array Import :=
    if both then #[{module := `Init},{module := `Std}]
    else #[{module := `Basis.FinalCost},{module := `Basis.Other101},
      {module := `Basis.Together101},{module := `Basis.ReturnName}]
  let base ← importModules baseModules {} 0
  let loaded ← importModules #[{module := root}] {} 0
  let mut extra : Std.HashMap Name ConstantInfo := {}
  let mut groups : Array (Name × Std.HashMap Name ConstantInfo) := #[]
  let mut modules : Nat := 0
  let mut skipped : Nat := 0
  let mut shared : Nat := 0
  let mut helpers : Array Name := #[]
  let mut partialAux : Array Name := #[]
  let mut theorems : Array Name := #[]
  for idx in [:loaded.header.moduleNames.size] do
    let mod := loaded.header.moduleNames[idx]!
    unless base.header.moduleNames.contains mod do
      unless root == mod || #[`Audit,`Coming,`Refine,`Scope,`Bridge,`Cases,`Minimum,
          `Canon.Construct,`Canon.Witnesses,`Consequences,`Separation,`Tally,`Price,
          `Routes,`Closed,`Witness,`Bare,
          `Detail144,`Sparse144,`ByTopic144,
          `Register144,`Recognition144,`Results144,`Extend144,`Trials144,`Omit144,
          `Floor144,`Recover144,`Minimum144,`Outputs144,`Core144,`Paths144,
          `Mixture144,`TwoRoutes144,`Ordering144,`Alternatives144,`Zero144].contains mod || (both && ((`Basis).isPrefixOf mod ||
          (`Logos).isPrefixOf mod || (`Canon).isPrefixOf mod)) do
        throw <| IO.userError s!"Unexpected import {mod}"
      modules := modules+1
      let mut group : Std.HashMap Name ConstantInfo := {}
      for c in loaded.header.moduleData[idx]!.constants do
        if let some previous := (extra[c.name]?).or (base.find? c.name) then
          let tail := c.name.toString.splitOn "." |>.getLast!
          unless c.isTheorem && previous.isTheorem && tail.startsWith "eq_" &&
            (tail.drop 3).toNat?.isSome &&
            c.type == previous.type && c.levelParams == previous.levelParams &&
            c.value? == previous.value? && !c.isPartial && !c.isUnsafe do
            throw <| IO.userError s!"Non-identical duplicate {c.name}"
          shared := shared + 1
          IO.println s!"IDENTICAL_AUX {c.name}"
          continue
        if c.isPartial then
          unless c.name.toString.endsWith "._unsafe_rec" do
            throw <| IO.userError s!"Unexpected partial declaration {c.name}"
          partialAux := partialAux.push c.name
        if let .axiomInfo _ := c then
          unless c.isUnsafe do throw <| IO.userError s!"New logical axiom {c.name}"
          helpers := helpers.push c.name
        if c.isUnsafe || c.isPartial then skipped := skipped + 1
        if c.isTheorem then theorems := theorems.push c.name
        if base.contains c.name then throw <| IO.userError s!"Redefinition {c.name}"
        extra := extra.insert c.name c
        group := group.insert c.name c
      groups := groups.push (mod,group)
  IO.println s!"PROJECT_MODULES {modules}"
  IO.println s!"PROJECT_CONSTANTS {extra.size}"
  IO.println s!"IDENTICAL_AUX_COUNT {shared}"
  IO.println s!"REPLAY_SKIPPED {skipped}"
  IO.println s!"PARTIAL_COMPILER_HELPERS {partialAux.size}"
  for n in partialAux do IO.println s!"PARTIAL_AUX {n}"
  for n in helpers do IO.println s!"UNSAFE_COMPILER_STUB {n}"
  -- Each module receives the checked environment returned by its predecessors.
  -- No project module is imported into the base in "whole" mode.
  let mut checked := base
  for (mod,group) in groups do
    let started ← IO.monoMsNow
    let (result,hb) ← verifyModule mod group checked
    checked := result
    IO.println s!"CHECKED_MODULE {mod} {group.size} {(← IO.monoMsNow)-started}"
    IO.println s!"MODULE_HEARTBEATS {mod} {hb}"
  for (n,c) in extra.toList do
    unless c.isPartial || c.isUnsafe || checked.contains n do
      throw <| IO.userError s!"Missing replayed declaration {n}"
  let mut audited := 0
  let mut seen : NameSet := {}
  for n in theorems do
    unless checked.contains n do throw <| IO.userError s!"Missing theorem {n}"
    let ctx : Core.Context := {fileName := "replay", fileMap := default}
    let (deps,_) ← Core.CoreM.toIO (collectAxioms n) ctx {env := checked}
    for dep in deps do
      if dep != `propext && dep != `Quot.sound && dep != `Classical.choice then
        throw <| IO.userError s!"Unapproved dependency {dep} in {n}"
      seen := seen.insert dep
    audited := audited+1
  if audited == 0 then throw <| IO.userError "Empty replay"
  IO.println s!"REPLAYED_THEOREM_CONSTANTS {audited}"
  IO.println s!"REPLAYED_SAFE_CONSTANTS {extra.size - skipped}"
  for n in seen do IO.println s!"FOUNDATION {n}"
  IO.println "NEW_LOGICAL_AXIOMS 0"
  IO.println "KERNEL_REPLAY PASSED"
