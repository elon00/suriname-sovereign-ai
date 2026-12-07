import LeanVerify.Invariants
namespace LeanVerify
theorem suriname_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : suriname_sovereign_aiExecute st n c sig = none := by
  simp [suriname_sovereign_aiExecute, hP]

theorem suriname_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    suriname_sovereign_aiExecute st n c false = none := by
  simp [suriname_sovereign_aiExecute]

theorem suriname_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : suriname_sovereign_aiExecute st n c sig = none := by
  unfold suriname_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
