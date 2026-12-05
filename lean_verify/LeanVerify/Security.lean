import LeanVerify.Invariants
namespace LeanVerify
theorem anton_zeilinger_ai_curve_price_nonzero (supply : Nat) :
    anton_zeilinger_aiCurvePrice supply > 0 := by
  unfold anton_zeilinger_aiCurvePrice anton_zeilinger_aiInitialPrice
  omega

theorem anton_zeilinger_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : anton_zeilinger_aiDisburse st caller amt = none := by
  simp [anton_zeilinger_aiDisburse, hAuth]

theorem anton_zeilinger_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : anton_zeilinger_aiDisburse st caller amt = none := by
  unfold anton_zeilinger_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
