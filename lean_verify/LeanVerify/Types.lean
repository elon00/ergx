-- Grounded in ergx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ergxUnitCostWei : Nat := 1
def ergxMaxCap : Nat := 10000
def ergxDecimals : Nat := 9
inductive ErgxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
