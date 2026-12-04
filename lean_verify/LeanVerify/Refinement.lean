import LeanVerify.Correctness
namespace LeanVerify
def ergxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ergxMint ergxInit 2 (2 * ergxUnitCostWei)).isSome = true := by decide
example : ergxMint { ergxInit with locked := 2 } 1 ergxUnitCostWei = none := by decide
example : ergxAcceptOwner ergxInit 0 = none := by decide
end LeanVerify
