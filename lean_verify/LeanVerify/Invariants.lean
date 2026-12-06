import LeanVerify.Transitions
namespace LeanVerify
def john_kendrew_aiCurvePrice (supply : Nat) : Nat :=
  john_kendrew_aiInitialPrice + john_kendrew_aiSlope * supply
end LeanVerify
