import LeanVerify.Correctness
namespace LeanVerify
def orcina_pod_coordinatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (orcina_pod_coordinatorMint orcina_pod_coordinatorInit 2 (2 * orcina_pod_coordinatorUnitCostWei)).isSome = true := by decide
example : orcina_pod_coordinatorMint { orcina_pod_coordinatorInit with locked := 2 } 1 orcina_pod_coordinatorUnitCostWei = none := by decide
example : orcina_pod_coordinatorAcceptOwner orcina_pod_coordinatorInit 0 = none := by decide
end LeanVerify
