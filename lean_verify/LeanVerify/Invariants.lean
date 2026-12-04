import LeanVerify.Transitions
namespace LeanVerify
def hyperionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
