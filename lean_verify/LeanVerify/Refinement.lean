import LeanVerify.Correctness
namespace LeanVerify
def wattxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wattxMint wattxInit 2 (2 * wattxUnitCostWei)).isSome = true := by decide
example : wattxMint { wattxInit with locked := 2 } 1 wattxUnitCostWei = none := by decide
example : wattxAcceptOwner wattxInit 0 = none := by decide
end LeanVerify
