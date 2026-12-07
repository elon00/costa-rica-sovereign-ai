import LeanVerify.Correctness
namespace LeanVerify
def costa_rica_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (costa_rica_sovereign_aiExecute costa_rica_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : costa_rica_sovereign_aiExecute costa_rica_sovereign_aiInitNode 101 5 false = none := by decide
example : costa_rica_sovereign_aiExecute { costa_rica_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
