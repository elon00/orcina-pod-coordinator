import LeanVerify.Invariants
namespace LeanVerify
theorem orcina_pod_coordinator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : orcina_pod_coordinatorMint st amt val = none := by
  simp [orcina_pod_coordinatorMint, hLock]

theorem orcina_pod_coordinator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * orcina_pod_coordinatorUnitCostWei) : orcina_pod_coordinatorMint st amt val = none := by
  unfold orcina_pod_coordinatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem orcina_pod_coordinator_zero_owner_rejected (st : ContractState) :
    orcina_pod_coordinatorAcceptOwner st 0 = none := by
  simp [orcina_pod_coordinatorAcceptOwner]
end LeanVerify
