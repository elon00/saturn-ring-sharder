import LeanVerify.Invariants
namespace LeanVerify
theorem saturn_ring_sharder_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : saturn_ring_sharderMint st amt val = none := by
  simp [saturn_ring_sharderMint, hLock]

theorem saturn_ring_sharder_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * saturn_ring_sharderUnitCostWei) : saturn_ring_sharderMint st amt val = none := by
  unfold saturn_ring_sharderMint
  simp [Nat.not_le_of_lt hUnder]

theorem saturn_ring_sharder_zero_owner_rejected (st : ContractState) :
    saturn_ring_sharderAcceptOwner st 0 = none := by
  simp [saturn_ring_sharderAcceptOwner]
end LeanVerify
