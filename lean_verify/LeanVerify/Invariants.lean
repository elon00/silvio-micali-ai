import LeanVerify.Transitions
namespace LeanVerify
def silvio_micali_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= silvio_micali_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
