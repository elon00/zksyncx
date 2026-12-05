import LeanVerify.Transitions
namespace LeanVerify
def zksyncxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zksyncxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
