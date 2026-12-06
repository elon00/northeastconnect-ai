import LeanVerify.Correctness
namespace LeanVerify
def northeastconnect_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (northeastconnect_aiExecute northeastconnect_aiInitNode 101 5 true).isSome = true := by decide
example : northeastconnect_aiExecute northeastconnect_aiInitNode 101 5 false = none := by decide
example : northeastconnect_aiExecute { northeastconnect_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
