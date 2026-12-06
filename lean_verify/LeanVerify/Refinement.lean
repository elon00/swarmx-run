import LeanVerify.Correctness
namespace LeanVerify
def swarmx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swarmx_runMint swarmx_runInit 2 (2 * swarmx_runUnitCostWei)).isSome = true := by decide
example : swarmx_runMint { swarmx_runInit with locked := 2 } 1 swarmx_runUnitCostWei = none := by decide
example : swarmx_runAcceptOwner swarmx_runInit 0 = none := by decide
end LeanVerify
