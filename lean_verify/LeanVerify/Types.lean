-- Grounded in coiner (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def coinerUnitCostWei : Nat := 1
def coinerMaxCap : Nat := 10000
def coinerDecimals : Nat := 9
inductive CoinerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
