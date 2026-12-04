-- Grounded in hyperion (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperionUnitCostWei : Nat := 100000
def hyperionMaxCap : Nat := 10000
def hyperionDecimals : Nat := 18
inductive HyperionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
