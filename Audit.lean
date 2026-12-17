import Lean.Elab.BuiltinEvalCommand
import Lean.Util.CollectAxioms
import Lean.Util.Sorry
import LeanPhi

/-!
Run from the repository root after `lake build` with `lake env lean Audit.lean`.
Inspect compiled declarations by their *defining module*, even outside its namespace.
This is a dependency check, not a sandbox or a check of textual fidelity.
-/

open Lean

run_cmd do
  let env ← getEnv
  let modules := env.header.moduleNames
  let mut errors : Nat := 0
  let mut total : Nat := 0
  for path in (← System.FilePath.walkDir "LeanPhi") do
    if path.extension != some "lean" then continue
    let modName := String.intercalate "." (path.withExtension "").components
    if !modules.contains modName.toName then
      logError m!"Missing from LeanPhi.lean import tree: {modName}"
      errors := errors + 1
  for i in [:modules.size] do
    let mod := modules[i]!
    if !(`LeanPhi).isPrefixOf mod then continue
    for decl in env.header.moduleData[i]!.constants do
      if decl.type.hasSorry || (decl.value? (allowOpaque := true)).any (·.hasSorry) then
        logError m!"Unfinished declaration: {decl.name} ({mod})"
        errors := errors + 1
      if decl.isAxiom then
        logError m!"Local axiom: {decl.name} ({mod})"
        errors := errors + 1
      if !decl.isTheorem then continue
      let deps ← collectAxioms decl.name
      if !deps.isEmpty then
        logError m!"Axiom dependencies: {decl.name} → {deps.toList}"
        errors := errors + 1
      total := total + 1
  if total == 0 then throwError "No theorem declarations found"
  if errors != 0 then throwError "Audit failed with {errors} error(s)"
  logInfo m!"PASS: {total} theorem declarations (including generated ones), no axiom dependencies. All case modules imported."
