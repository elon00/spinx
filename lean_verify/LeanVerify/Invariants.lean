import LeanVerify.Transitions
namespace LeanVerify
def spinxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spinxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
