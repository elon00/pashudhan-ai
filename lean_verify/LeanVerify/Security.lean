import LeanVerify.Invariants
namespace LeanVerify
theorem pashudhan_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : pashudhan_aiExecute st n c sig = none := by
  simp [pashudhan_aiExecute, hP]

theorem pashudhan_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    pashudhan_aiExecute st n c false = none := by
  simp [pashudhan_aiExecute]

theorem pashudhan_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : pashudhan_aiExecute st n c sig = none := by
  unfold pashudhan_aiExecute
  rw [hSeen]
  simp
end LeanVerify
