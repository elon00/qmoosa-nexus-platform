import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_nexus_platformInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (qmoosa_nexus_platformDisburse qmoosa_nexus_platformInitReserve 7 200).isSome = true := by decide
example : qmoosa_nexus_platformDisburse qmoosa_nexus_platformInitReserve 9 200 = none := by decide
example : qmoosa_nexus_platformDisburse qmoosa_nexus_platformInitReserve 7 600 = none := by decide
end LeanVerify
