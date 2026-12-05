import LeanVerify.Invariants
namespace LeanVerify
theorem julian_schwinger_ai_curve_price_nonzero (supply : Nat) :
    julian_schwinger_aiCurvePrice supply > 0 := by
  unfold julian_schwinger_aiCurvePrice julian_schwinger_aiInitialPrice
  omega

theorem julian_schwinger_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : julian_schwinger_aiDisburse st caller amt = none := by
  simp [julian_schwinger_aiDisburse, hAuth]

theorem julian_schwinger_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : julian_schwinger_aiDisburse st caller amt = none := by
  unfold julian_schwinger_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
