import LeanVerify.Transitions
namespace LeanVerify
def carbongreen_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= carbongreen_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
