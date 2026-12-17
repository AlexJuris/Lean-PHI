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

-- The proposition index is a coverage check. It says nothing about textual fidelity.
private def ethicsResult (n : Nat) : Name :=
  if n == 1 then `LeanPhi.Spinoza.E1P1.naturalPriority
  else
    let sectionName := if n ≤ 8 then "E1P02_08" else if n ≤ 16 then "E1P09_16"
      else if n ≤ 26 then "E1P17_26" else "E1P27_36"
    let label := if n < 10 then s!"p0{n}" else s!"p{n}"
    Name.str (Name.str `LeanPhi.Spinoza sectionName) label

private def jointResult (n : Nat) : Name :=
  let sectionName := if n ≤ 16 then "Early" else if n ≤ 26 then "Middle" else "Late"
  let label := if n < 10 then s!"j0{n}" else s!"j{n}"
  Name.str (Name.str `LeanPhi.Spinoza.Joint sectionName) label

run_cmd do
  let env ← getEnv
  let modules := env.header.moduleNames
  let mut errors : Nat := 0
  let mut total : Nat := 0
  for i in [1:37] do
    for result in [ethicsResult i, jointResult i] do
      unless (env.find? result).any (·.isTheorem) do
        logError m!"Missing Ethics I.{i} result: {result}"
        errors := errors + 1
  unless (env.find? `LeanPhi.Spinoza.Joint.verified).any (·.isTheorem) do
    logError "Missing joint model theorem"
    errors := errors + 1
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
  logInfo "Ethics I: 36/36 local results, 36/36 model instances and Joint.verified present. Interpretations require separate review."
