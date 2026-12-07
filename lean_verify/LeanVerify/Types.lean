-- Grounded in weiner-cybernetic-feedback (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def weiner_cybernetic_feedbackUnitCostWei : Nat := 100000
def weiner_cybernetic_feedbackMaxCap : Nat := 10000
def weiner_cybernetic_feedbackDecimals : Nat := 18
inductive WeinerCyberneticFeedbackErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
