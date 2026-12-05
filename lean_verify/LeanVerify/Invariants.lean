import LeanVerify.Transitions
namespace LeanVerify
def gasmaster_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasmaster_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
