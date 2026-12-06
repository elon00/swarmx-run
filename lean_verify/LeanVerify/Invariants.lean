import LeanVerify.Transitions
namespace LeanVerify
def swarmx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swarmx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
