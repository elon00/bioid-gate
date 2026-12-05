import LeanVerify.Transitions
namespace LeanVerify
def bioid_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bioid_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
