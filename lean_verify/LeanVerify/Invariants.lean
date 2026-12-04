import LeanVerify.Transitions
namespace LeanVerify
def copperSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= copperMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
