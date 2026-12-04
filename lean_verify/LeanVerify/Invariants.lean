import LeanVerify.Transitions
namespace LeanVerify
def perpexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= perpexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
