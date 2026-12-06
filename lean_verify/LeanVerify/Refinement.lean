import LeanVerify.Correctness
namespace LeanVerify
def saturn_ring_sharderInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (saturn_ring_sharderMint saturn_ring_sharderInit 2 (2 * saturn_ring_sharderUnitCostWei)).isSome = true := by decide
example : saturn_ring_sharderMint { saturn_ring_sharderInit with locked := 2 } 1 saturn_ring_sharderUnitCostWei = none := by decide
example : saturn_ring_sharderAcceptOwner saturn_ring_sharderInit 0 = none := by decide
end LeanVerify
