-- Grounded in swarmx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def swarmx_runUnitCostWei : Nat := 100000
def swarmx_runMaxCap : Nat := 10000
def swarmx_runDecimals : Nat := 18
inductive SwarmxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
