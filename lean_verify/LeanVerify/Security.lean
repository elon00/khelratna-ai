import LeanVerify.Invariants
namespace LeanVerify
theorem khelratna_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : khelratna_aiExecute st n c sig = none := by
  simp [khelratna_aiExecute, hP]

theorem khelratna_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    khelratna_aiExecute st n c false = none := by
  simp [khelratna_aiExecute]

theorem khelratna_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : khelratna_aiExecute st n c sig = none := by
  unfold khelratna_aiExecute
  rw [hSeen]
  simp
end LeanVerify
