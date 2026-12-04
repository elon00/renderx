import LeanVerify.Transitions
namespace LeanVerify
def renderxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= renderxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
