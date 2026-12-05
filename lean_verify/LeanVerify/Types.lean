-- Grounded in zksyncx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zksyncxUnitCostWei : Nat := 1
def zksyncxMaxCap : Nat := 10000
def zksyncxDecimals : Nat := 9
inductive ZksyncxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
