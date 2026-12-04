import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_nexus_platform_curve_price_nonzero (supply : Nat) :
    qmoosa_nexus_platformCurvePrice supply > 0 := by
  unfold qmoosa_nexus_platformCurvePrice qmoosa_nexus_platformInitialPrice
  omega

theorem qmoosa_nexus_platform_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : qmoosa_nexus_platformDisburse st caller amt = none := by
  simp [qmoosa_nexus_platformDisburse, hAuth]

theorem qmoosa_nexus_platform_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : qmoosa_nexus_platformDisburse st caller amt = none := by
  unfold qmoosa_nexus_platformDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
