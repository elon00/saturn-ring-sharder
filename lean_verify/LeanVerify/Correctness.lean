import LeanVerify.Security
namespace LeanVerify
theorem saturn_ring_sharder_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : saturn_ring_sharderMint st amt val = some st') :
    st'.totalSupply <= saturn_ring_sharderMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold saturn_ring_sharderMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem saturn_ring_sharder_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : saturn_ring_sharderMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold saturn_ring_sharderMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
