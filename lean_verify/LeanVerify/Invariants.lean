import LeanVerify.Transitions
namespace LeanVerify
def threshSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= threshMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
