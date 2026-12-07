import LeanVerify.Invariants
namespace LeanVerify
theorem bulgaria_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : bulgaria_sovereign_aiExecute st n c sig = none := by
  simp [bulgaria_sovereign_aiExecute, hP]

theorem bulgaria_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    bulgaria_sovereign_aiExecute st n c false = none := by
  simp [bulgaria_sovereign_aiExecute]

theorem bulgaria_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : bulgaria_sovereign_aiExecute st n c sig = none := by
  unfold bulgaria_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
