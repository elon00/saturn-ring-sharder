import LeanVerify.Transitions
namespace LeanVerify
def saturn_ring_sharderSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= saturn_ring_sharderMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
