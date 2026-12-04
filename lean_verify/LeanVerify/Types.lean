-- Grounded in wattx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wattxUnitCostWei : Nat := 1
def wattxMaxCap : Nat := 10000
def wattxDecimals : Nat := 9
inductive WattxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
