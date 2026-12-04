import LeanVerify.Correctness
namespace LeanVerify
def filamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (filamMint filamInit 2 (2 * filamUnitCostWei)).isSome = true := by decide
example : filamMint { filamInit with locked := 2 } 1 filamUnitCostWei = none := by decide
example : filamAcceptOwner filamInit 0 = none := by decide
end LeanVerify
