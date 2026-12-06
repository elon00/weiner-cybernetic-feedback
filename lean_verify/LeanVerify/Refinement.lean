import LeanVerify.Correctness
namespace LeanVerify
def weiner_cybernetic_feedbackInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (weiner_cybernetic_feedbackMint weiner_cybernetic_feedbackInit 2 (2 * weiner_cybernetic_feedbackUnitCostWei)).isSome = true := by decide
example : weiner_cybernetic_feedbackMint { weiner_cybernetic_feedbackInit with locked := 2 } 1 weiner_cybernetic_feedbackUnitCostWei = none := by decide
example : weiner_cybernetic_feedbackAcceptOwner weiner_cybernetic_feedbackInit 0 = none := by decide
end LeanVerify
