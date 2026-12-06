import LeanVerify.Transitions
namespace LeanVerify
def weiner_cybernetic_feedbackSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= weiner_cybernetic_feedbackMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
