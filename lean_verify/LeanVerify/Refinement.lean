import LeanVerify.Correctness
namespace LeanVerify
def perpexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (perpexMint perpexInit 2 (2 * perpexUnitCostWei)).isSome = true := by decide
example : perpexMint { perpexInit with locked := 2 } 1 perpexUnitCostWei = none := by decide
example : perpexAcceptOwner perpexInit 0 = none := by decide
end LeanVerify
