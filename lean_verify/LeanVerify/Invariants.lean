import LeanVerify.Transitions
namespace LeanVerify
def molecxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= molecxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
