import LeanVerify.Invariants
namespace LeanVerify
theorem weiner_cybernetic_feedback_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : weiner_cybernetic_feedbackMint st amt val = none := by
  simp [weiner_cybernetic_feedbackMint, hLock]

theorem weiner_cybernetic_feedback_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * weiner_cybernetic_feedbackUnitCostWei) : weiner_cybernetic_feedbackMint st amt val = none := by
  unfold weiner_cybernetic_feedbackMint
  simp [Nat.not_le_of_lt hUnder]

theorem weiner_cybernetic_feedback_zero_owner_rejected (st : ContractState) :
    weiner_cybernetic_feedbackAcceptOwner st 0 = none := by
  simp [weiner_cybernetic_feedbackAcceptOwner]
end LeanVerify
