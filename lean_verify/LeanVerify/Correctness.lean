import LeanVerify.Security
namespace LeanVerify
theorem orcina_pod_coordinator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : orcina_pod_coordinatorMint st amt val = some st') :
    st'.totalSupply <= orcina_pod_coordinatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold orcina_pod_coordinatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem orcina_pod_coordinator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : orcina_pod_coordinatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold orcina_pod_coordinatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
