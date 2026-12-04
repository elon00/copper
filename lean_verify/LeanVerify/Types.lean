-- Grounded in copper (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def copperUnitCostWei : Nat := 1
def copperMaxCap : Nat := 10000
def copperDecimals : Nat := 9
inductive CopperErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
