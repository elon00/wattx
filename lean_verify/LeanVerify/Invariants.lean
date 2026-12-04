import LeanVerify.Transitions
namespace LeanVerify
def wattxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wattxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
