import LeanVerify.Transitions
namespace LeanVerify
def cybersecurity_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cybersecurity_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
