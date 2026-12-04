import LeanVerify.Transitions
namespace LeanVerify
def coinerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= coinerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
