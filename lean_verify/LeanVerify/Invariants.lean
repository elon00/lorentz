import LeanVerify.Transitions
namespace LeanVerify
def lorentzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lorentzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
