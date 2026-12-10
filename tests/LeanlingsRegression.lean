import Leanlings

open Leanlings

/-! Regression checks for course identity, state migration, and runner output. -/

#guard Config.intro.exercises.size == 65
#guard Config.nng.exercises.size == 78
#guard Config.algebra.exercises.size == 36
#guard Config.analysis.exercises.size == 35
#guard (Config.analysis.getExercise "add_laws").isNone
#guard (Config.analysis.getExercise "mul_laws").isNone
#guard (Config.analysis.getExercise "mul_inv_cancel").isNone
#guard (Config.analysis.getExercise "Rat/add_laws").map (·.dir) == some "Rat"
#guard (Config.analysis.getExercise "Real/add_laws").map (·.dir) == some "Real"
#guard (Config.analysis.getExercise "RealField/mul_inv_cancel").map (·.dir) ==
  some "RealField"
#guard (Config.analysis.getExercise "ofRat_hom").map (·.id) == some "Real/ofRat_hom"
#guard (Config.algebra.getExercise "mul_inv_cancel").map (·.id) == some "Field/mul_inv_cancel"

def migratedLegacy : Array String :=
  AppState.normalizeCompleted Config.courses
    #["analysis/add_laws", "analysis/add_laws", "intro/intro1", "unknown/key"]

#guard migratedLegacy ==
  #["analysis/Rat/add_laws", "intro/00_intro/intro1", "unknown/key"]

def oneDuplicateCompletion : AppState :=
  { currentCourse := "analysis"
    currentExercise := "Rat/add_laws"
    completed := #["analysis/Rat/add_laws"] }

#guard oneDuplicateCompletion.countDone Config.analysis == 1

def stateAfterCauchy : AppState :=
  { currentCourse := "analysis"
    currentExercise := "Cauchy/equiv_trans"
    completed := Config.analysis.exercises
      |>.filter (fun exercise =>
        #["Setoid", "WellDef", "Rat", "RatOrder", "Cauchy"].contains exercise.dir)
      |>.map (fun exercise => AppState.key Config.analysis.id exercise.id) }

#guard stateAfterCauchy.findNextPending Config.analysis == some "Real/add_laws"

def stateAfterMetric : AppState :=
  { currentCourse := "analysis"
    currentExercise := "Metric/converges_isCauchySeq"
    completed := Config.analysis.exercises
      |>.filter (fun exercise => exercise.dir != "RealField" && exercise.dir != "Complete")
      |>.map (fun exercise => AppState.key Config.analysis.id exercise.id) }

#guard stateAfterMetric.findNextPending Config.analysis ==
  some "RealField/mul_inv_cancel"

private def outputFixture (name expected : String) : Exercise :=
  { name
    dir := "Runner"
    course := "../tests/fixtures"
    expectedOutput := some expected }

def main : IO UInt32 := do
  let fixture := fun name => { name, dir := "Runner", course := "../tests/fixtures" : Exercise }
  match ← Runner.checkExercise (fixture "changed_statement") with
  | .compileError message =>
    unless message.toLower.contains "type mismatch" do
      throw <| IO.userError s!"Exercise check hid the type mismatch: {message}"
  | other => throw <| IO.userError s!"Changed theorem statement accepted: {repr other}"
  match ← Runner.checkExercise (fixture "quiet_sorry") with
  | .hasSorry => pure ()
  | other => throw <| IO.userError s!"Suppressed sorry warning bypassed the contract: {repr other}"
  match ← Runner.checkExercise (fixture "mixed_errors") with
  | .compileError message =>
    unless message.toLower.contains "type mismatch" do
      throw <| IO.userError s!"Missing type error: {message}"
  | other => throw <| IO.userError s!"Type error hidden behind sorry: {repr other}"
  let goodStatus ← Runner.checkExercise (outputFixture "good" "expected\n")
  let silentStatus ← Runner.checkExercise (outputFixture "silent" "expected\n")
  match goodStatus, silentStatus with
  | .success, .compileError message =>
    if message.contains "prints the wrong output" then
      return 0
    IO.eprintln s!"Unexpected output mismatch diagnostic: {message}"
    return 1
  | _, _ =>
    IO.eprintln s!"Unexpected runner statuses: {repr goodStatus}, {repr silentStatus}"
    return 1
