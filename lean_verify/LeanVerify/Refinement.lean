import LeanVerify.Correctness
namespace LeanVerify
def ammit_soul_prunerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ammit_soul_prunerMint ammit_soul_prunerInit 2 (2 * ammit_soul_prunerUnitCostWei)).isSome = true := by decide
example : ammit_soul_prunerMint { ammit_soul_prunerInit with locked := 2 } 1 ammit_soul_prunerUnitCostWei = none := by decide
example : ammit_soul_prunerAcceptOwner ammit_soul_prunerInit 0 = none := by decide
end LeanVerify
