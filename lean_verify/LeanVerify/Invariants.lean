import LeanVerify.Transitions
namespace LeanVerify
def gamexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gamexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
