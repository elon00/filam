import LeanVerify.Transitions
namespace LeanVerify
def filamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= filamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
