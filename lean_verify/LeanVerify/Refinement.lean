import LeanVerify.Correctness
namespace LeanVerify
def coinerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (coinerMint coinerInit 2 (2 * coinerUnitCostWei)).isSome = true := by decide
example : coinerMint { coinerInit with locked := 2 } 1 coinerUnitCostWei = none := by decide
example : coinerAcceptOwner coinerInit 0 = none := by decide
end LeanVerify
