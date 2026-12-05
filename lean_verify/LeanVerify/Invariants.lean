import LeanVerify.Transitions
namespace LeanVerify
def fritz_zwicky_aiCurvePrice (supply : Nat) : Nat :=
  fritz_zwicky_aiInitialPrice + fritz_zwicky_aiSlope * supply
end LeanVerify
