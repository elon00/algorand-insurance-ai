import LeanVerify.Invariants
namespace LeanVerify
theorem algorand_insurance_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : algorand_insurance_aiExecute st n c sig = none := by
  simp [algorand_insurance_aiExecute, hP]

theorem algorand_insurance_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    algorand_insurance_aiExecute st n c false = none := by
  simp [algorand_insurance_aiExecute]

theorem algorand_insurance_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : algorand_insurance_aiExecute st n c sig = none := by
  unfold algorand_insurance_aiExecute
  rw [hSeen]
  simp
end LeanVerify
