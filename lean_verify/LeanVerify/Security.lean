import LeanVerify.Invariants
namespace LeanVerify
theorem swarmx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swarmx_runMint st amt val = none := by
  simp [swarmx_runMint, hLock]

theorem swarmx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swarmx_runUnitCostWei) : swarmx_runMint st amt val = none := by
  unfold swarmx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem swarmx_run_zero_owner_rejected (st : ContractState) :
    swarmx_runAcceptOwner st 0 = none := by
  simp [swarmx_runAcceptOwner]
end LeanVerify
