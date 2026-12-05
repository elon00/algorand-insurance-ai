import LeanVerify.Correctness
namespace LeanVerify
def algorand_insurance_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (algorand_insurance_aiExecute algorand_insurance_aiInitNode 101 5 true).isSome = true := by decide
example : algorand_insurance_aiExecute algorand_insurance_aiInitNode 101 5 false = none := by decide
example : algorand_insurance_aiExecute { algorand_insurance_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
