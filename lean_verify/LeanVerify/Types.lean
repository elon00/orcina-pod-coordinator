-- Grounded in orcina-pod-coordinator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def orcina_pod_coordinatorUnitCostWei : Nat := 100000
def orcina_pod_coordinatorMaxCap : Nat := 10000
def orcina_pod_coordinatorDecimals : Nat := 18
inductive OrcinaPodCoordinatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
