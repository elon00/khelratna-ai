import LeanVerify.Correctness
namespace LeanVerify
def khelratna_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (khelratna_aiExecute khelratna_aiInitNode 101 5 true).isSome = true := by decide
example : khelratna_aiExecute khelratna_aiInitNode 101 5 false = none := by decide
example : khelratna_aiExecute { khelratna_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
