import LeanVerify.Transitions
namespace LeanVerify
def retrieve_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= retrieve_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
