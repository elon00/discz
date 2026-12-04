-- Grounded in discz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def disczUnitCostWei : Nat := 1
def disczMaxCap : Nat := 10000
def disczDecimals : Nat := 9
inductive DisczErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
