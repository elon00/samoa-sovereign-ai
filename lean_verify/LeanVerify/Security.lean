import LeanVerify.Invariants
namespace LeanVerify
theorem samoa_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : samoa_sovereign_aiExecute st n c sig = none := by
  simp [samoa_sovereign_aiExecute, hP]

theorem samoa_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    samoa_sovereign_aiExecute st n c false = none := by
  simp [samoa_sovereign_aiExecute]

theorem samoa_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : samoa_sovereign_aiExecute st n c sig = none := by
  unfold samoa_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
