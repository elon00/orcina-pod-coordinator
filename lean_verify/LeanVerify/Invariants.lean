import LeanVerify.Transitions
namespace LeanVerify
def orcina_pod_coordinatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= orcina_pod_coordinatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
