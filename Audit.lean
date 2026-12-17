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

-- Follow types and proof bodies, including private helpers defined in project modules.
-- This checks reuse of specific declarations. It cannot detect equivalent paraphrases.
private def projectDeps (env : Environment) (root : Name) : Elab.Command.CommandElabM NameSet := do
  let mut seen : NameSet := {}
  let mut todo := [root]
  while let n :: rest := todo do
    todo := rest
    if seen.contains n then continue
    let some idx := env.getModuleIdxFor? n | continue
    unless (`LeanPhi).isPrefixOf env.header.moduleNames[idx.toNat]! do continue
    seen := seen.insert n
    let some decl := env.find? n | throwError "Missing dependency {n}"
    todo := decl.type.getUsedConstants.toList ++ todo
    if let some body := decl.value? (allowOpaque := true) then
      todo := body.getUsedConstants.toList ++ todo
  return seen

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
    let part := if i ≤ 16 then "First" else if i ≤ 26 then "Middle" else "Last"
    let family := Name.str (Name.str `LeanPhi.Spinoza.Strong part) "Results"
    let field := if i < 10 then s!"j0{i}" else s!"j{i}"
    unless (getStructureFields env family).contains field.toName do
      logError m!"Missing strong model field: {family}.{field}"
      errors := errors + 1
  for result in [`LeanPhi.Spinoza.Strong.All.verified, `LeanPhi.Spinoza.EffectGap.countermodel] do
    unless (env.find? result).any (·.isTheorem) do
      logError m!"Missing Ethics I.36 check: {result}"
      errors := errors + 1
  unless (env.find? `LeanPhi.Spinoza.Joint.verified).any (·.isTheorem) do
    logError "Missing joint model theorem"
    errors := errors + 1
  let negative ← projectDeps env `LeanPhi.Spinoza.EffectGap.countermodel
  let positive ← projectDeps env `LeanPhi.Spinoza.Strong.All.verified
  for dep in [`LeanPhi.Spinoza.Joint.earlyResults, `LeanPhi.Spinoza.Joint.middleResults,
      `LeanPhi.Spinoza.EffectGap.through35, jointResult 35] do
    unless negative.contains dep do throwError "I.36 countermodel missing prior evidence {dep}"
  for dep in [ethicsResult 36, jointResult 36, `LeanPhi.Spinoza.Joint.lateResults,
      `LeanPhi.Spinoza.Joint.verified, `LeanPhi.Spinoza.Strong.Last.j36] do
    if negative.contains dep then throwError "I.36 countermodel depends on {dep}"
  for dep in [ethicsResult 36, `LeanPhi.Spinoza.Strong.Last.j36,
      `LeanPhi.Spinoza.Strong.Core.successor] do
    unless positive.contains dep do throwError "I.36 positive model missing dependency {dep}"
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
  logInfo "Ethics I: 36/36 Strong fields, Strong.All.verified and EffectGap.countermodel present."
  logInfo "Ethics I: countermodel uses the prefix through I.35 without the I.36 proofs. Strong model uses successor."
