import LeanVerify.Correctness
namespace LeanVerify
def sablierx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sablierx_lensMint sablierx_lensInit 2 (2 * sablierx_lensUnitCostWei)).isSome = true := by decide
example : sablierx_lensMint { sablierx_lensInit with locked := 2 } 1 sablierx_lensUnitCostWei = none := by decide
example : sablierx_lensAcceptOwner sablierx_lensInit 0 = none := by decide
end LeanVerify
