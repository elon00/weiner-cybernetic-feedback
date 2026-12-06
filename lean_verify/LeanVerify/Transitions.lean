import LeanVerify.State
namespace LeanVerify
def weiner_cybernetic_feedbackMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * weiner_cybernetic_feedbackUnitCostWei then none
  else if st.totalSupply + amount > weiner_cybernetic_feedbackMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def weiner_cybernetic_feedbackAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
