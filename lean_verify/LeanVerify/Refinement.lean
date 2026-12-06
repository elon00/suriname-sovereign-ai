import LeanVerify.Correctness
namespace LeanVerify
def suriname_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (suriname_sovereign_aiExecute suriname_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : suriname_sovereign_aiExecute suriname_sovereign_aiInitNode 101 5 false = none := by decide
example : suriname_sovereign_aiExecute { suriname_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
