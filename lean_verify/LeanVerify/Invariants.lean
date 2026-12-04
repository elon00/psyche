import LeanVerify.Transitions
namespace LeanVerify
def psycheSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= psycheMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
