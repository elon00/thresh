-- Grounded in thresh (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def threshUnitCostWei : Nat := 100000
def threshMaxCap : Nat := 10000
def threshDecimals : Nat := 18
inductive ThreshErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
