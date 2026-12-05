import LeanVerify.Invariants
namespace LeanVerify
theorem fritz_zwicky_ai_curve_price_nonzero (supply : Nat) :
    fritz_zwicky_aiCurvePrice supply > 0 := by
  unfold fritz_zwicky_aiCurvePrice fritz_zwicky_aiInitialPrice
  omega

theorem fritz_zwicky_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : fritz_zwicky_aiDisburse st caller amt = none := by
  simp [fritz_zwicky_aiDisburse, hAuth]

theorem fritz_zwicky_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : fritz_zwicky_aiDisburse st caller amt = none := by
  unfold fritz_zwicky_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
