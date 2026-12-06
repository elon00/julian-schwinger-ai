import LeanVerify.Transitions
namespace LeanVerify
def julian_schwinger_aiCurvePrice (supply : Nat) : Nat :=
  julian_schwinger_aiInitialPrice + julian_schwinger_aiSlope * supply
end LeanVerify
