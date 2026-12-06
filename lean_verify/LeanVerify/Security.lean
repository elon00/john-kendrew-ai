import LeanVerify.Invariants
namespace LeanVerify
theorem john_kendrew_ai_curve_price_nonzero (supply : Nat) :
    john_kendrew_aiCurvePrice supply > 0 := by
  unfold john_kendrew_aiCurvePrice john_kendrew_aiInitialPrice
  omega

theorem john_kendrew_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : john_kendrew_aiDisburse st caller amt = none := by
  simp [john_kendrew_aiDisburse, hAuth]

theorem john_kendrew_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : john_kendrew_aiDisburse st caller amt = none := by
  unfold john_kendrew_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
