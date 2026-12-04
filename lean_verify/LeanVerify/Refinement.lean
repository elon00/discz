import LeanVerify.Correctness
namespace LeanVerify
def disczInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (disczMint disczInit 2 (2 * disczUnitCostWei)).isSome = true := by decide
example : disczMint { disczInit with locked := 2 } 1 disczUnitCostWei = none := by decide
example : disczAcceptOwner disczInit 0 = none := by decide
end LeanVerify
