import LeanVerify.Correctness
namespace LeanVerify
def gamexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gamexMint gamexInit 2 (2 * gamexUnitCostWei)).isSome = true := by decide
example : gamexMint { gamexInit with locked := 2 } 1 gamexUnitCostWei = none := by decide
example : gamexAcceptOwner gamexInit 0 = none := by decide
end LeanVerify
