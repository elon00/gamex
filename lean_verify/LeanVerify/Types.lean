-- Grounded in gamex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gamexUnitCostWei : Nat := 1
def gamexMaxCap : Nat := 10000
def gamexDecimals : Nat := 9
inductive GamexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
