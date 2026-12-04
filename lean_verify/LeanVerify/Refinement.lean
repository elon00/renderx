import LeanVerify.Correctness
namespace LeanVerify
def renderxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (renderxMint renderxInit 2 (2 * renderxUnitCostWei)).isSome = true := by decide
example : renderxMint { renderxInit with locked := 2 } 1 renderxUnitCostWei = none := by decide
example : renderxAcceptOwner renderxInit 0 = none := by decide
end LeanVerify
