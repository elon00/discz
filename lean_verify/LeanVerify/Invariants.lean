import LeanVerify.Transitions
namespace LeanVerify
def disczSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= disczMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
