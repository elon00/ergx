import LeanVerify.Transitions
namespace LeanVerify
def ergxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ergxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
