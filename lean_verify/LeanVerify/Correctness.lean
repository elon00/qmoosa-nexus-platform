import LeanVerify.Security
namespace LeanVerify
theorem qmoosa_nexus_platform_disburse_conserves_reserve (st st' : ReserveState) (caller amt : Nat)
    (hOk : qmoosa_nexus_platformDisburse st caller amt = some st') :
    st'.reserveLamports + amt = st.reserveLamports := by
  unfold qmoosa_nexus_platformDisburse at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', bne_iff_ne, decide_eq_true_eq, not_or] at hCond
    have hLe : amt <= st.reserveLamports := Nat.le_of_not_lt hCond.2
    injection hOk with hEq
    subst hEq
    dsimp only
    omega
end LeanVerify
