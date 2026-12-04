-- Grounded in psyche (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def psycheUnitCostWei : Nat := 1
def psycheMaxCap : Nat := 10000
def psycheDecimals : Nat := 9
inductive PsycheErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
