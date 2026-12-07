import LeanVerify.Security
namespace LeanVerify
theorem weiner_cybernetic_feedback_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : weiner_cybernetic_feedbackMint st amt val = some st') :
    st'.totalSupply <= weiner_cybernetic_feedbackMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold weiner_cybernetic_feedbackMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem weiner_cybernetic_feedback_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : weiner_cybernetic_feedbackMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold weiner_cybernetic_feedbackMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
