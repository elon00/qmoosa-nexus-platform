import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_nexus_platformCurvePrice (supply : Nat) : Nat :=
  qmoosa_nexus_platformInitialPrice + qmoosa_nexus_platformSlope * supply
end LeanVerify
