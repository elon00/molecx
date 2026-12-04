import LeanVerify.Correctness
namespace LeanVerify
def molecxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (molecxMint molecxInit 2 (2 * molecxUnitCostWei)).isSome = true := by decide
example : molecxMint { molecxInit with locked := 2 } 1 molecxUnitCostWei = none := by decide
example : molecxAcceptOwner molecxInit 0 = none := by decide
end LeanVerify
