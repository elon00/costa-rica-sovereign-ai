import LeanVerify.Invariants
namespace LeanVerify
theorem costa_rica_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : costa_rica_sovereign_aiExecute st n c sig = none := by
  simp [costa_rica_sovereign_aiExecute, hP]

theorem costa_rica_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    costa_rica_sovereign_aiExecute st n c false = none := by
  simp [costa_rica_sovereign_aiExecute]

theorem costa_rica_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : costa_rica_sovereign_aiExecute st n c sig = none := by
  unfold costa_rica_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
