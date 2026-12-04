-- Grounded in harvst (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def harvstUnitCostWei : Nat := 1
def harvstMaxCap : Nat := 10000
def harvstDecimals : Nat := 9
inductive HarvstErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
