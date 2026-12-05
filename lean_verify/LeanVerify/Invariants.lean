import LeanVerify.Transitions
namespace LeanVerify
def anton_zeilinger_aiCurvePrice (supply : Nat) : Nat :=
  anton_zeilinger_aiInitialPrice + anton_zeilinger_aiSlope * supply
end LeanVerify
