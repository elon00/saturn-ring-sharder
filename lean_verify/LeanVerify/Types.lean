-- Grounded in saturn-ring-sharder (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def saturn_ring_sharderUnitCostWei : Nat := 100000
def saturn_ring_sharderMaxCap : Nat := 10000
def saturn_ring_sharderDecimals : Nat := 18
inductive SaturnRingSharderErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
