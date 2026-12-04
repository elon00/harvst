import LeanVerify.Transitions
namespace LeanVerify
def harvstSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= harvstMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
