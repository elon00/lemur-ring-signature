import LeanVerify.Transitions
namespace LeanVerify
def lemur_ring_signatureSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lemur_ring_signatureMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
