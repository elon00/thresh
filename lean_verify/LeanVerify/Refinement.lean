import LeanVerify.Correctness
namespace LeanVerify
def threshInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (threshMint threshInit 2 (2 * threshUnitCostWei)).isSome = true := by decide
example : threshMint { threshInit with locked := 2 } 1 threshUnitCostWei = none := by decide
example : threshAcceptOwner threshInit 0 = none := by decide
end LeanVerify
