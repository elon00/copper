import LeanVerify.Correctness
namespace LeanVerify
def copperInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (copperMint copperInit 2 (2 * copperUnitCostWei)).isSome = true := by decide
example : copperMint { copperInit with locked := 2 } 1 copperUnitCostWei = none := by decide
example : copperAcceptOwner copperInit 0 = none := by decide
end LeanVerify
