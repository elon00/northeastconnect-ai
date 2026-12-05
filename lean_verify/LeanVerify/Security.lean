import LeanVerify.Invariants
namespace LeanVerify
theorem northeastconnect_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : northeastconnect_aiExecute st n c sig = none := by
  simp [northeastconnect_aiExecute, hP]

theorem northeastconnect_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    northeastconnect_aiExecute st n c false = none := by
  simp [northeastconnect_aiExecute]

theorem northeastconnect_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : northeastconnect_aiExecute st n c sig = none := by
  unfold northeastconnect_aiExecute
  rw [hSeen]
  simp
end LeanVerify
