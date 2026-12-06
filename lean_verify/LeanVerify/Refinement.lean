import LeanVerify.Correctness
namespace LeanVerify
def tunnelx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tunnelx_lensMint tunnelx_lensInit 2 (2 * tunnelx_lensUnitCostWei)).isSome = true := by decide
example : tunnelx_lensMint { tunnelx_lensInit with locked := 2 } 1 tunnelx_lensUnitCostWei = none := by decide
example : tunnelx_lensAcceptOwner tunnelx_lensInit 0 = none := by decide
end LeanVerify
