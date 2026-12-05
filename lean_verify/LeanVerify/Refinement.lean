import LeanVerify.Correctness
namespace LeanVerify
def zksyncxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zksyncxMint zksyncxInit 2 (2 * zksyncxUnitCostWei)).isSome = true := by decide
example : zksyncxMint { zksyncxInit with locked := 2 } 1 zksyncxUnitCostWei = none := by decide
example : zksyncxAcceptOwner zksyncxInit 0 = none := by decide
end LeanVerify
