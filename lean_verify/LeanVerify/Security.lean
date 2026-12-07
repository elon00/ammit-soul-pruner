import LeanVerify.Invariants
namespace LeanVerify
theorem ammit_soul_pruner_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ammit_soul_prunerMint st amt val = none := by
  simp [ammit_soul_prunerMint, hLock]

theorem ammit_soul_pruner_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ammit_soul_prunerUnitCostWei) : ammit_soul_prunerMint st amt val = none := by
  unfold ammit_soul_prunerMint
  simp [Nat.not_le_of_lt hUnder]

theorem ammit_soul_pruner_zero_owner_rejected (st : ContractState) :
    ammit_soul_prunerAcceptOwner st 0 = none := by
  simp [ammit_soul_prunerAcceptOwner]
end LeanVerify
