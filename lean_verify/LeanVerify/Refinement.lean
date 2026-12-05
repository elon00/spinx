import LeanVerify.Correctness
namespace LeanVerify
def spinxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spinxMint spinxInit 2 (2 * spinxUnitCostWei)).isSome = true := by decide
example : spinxMint { spinxInit with locked := 2 } 1 spinxUnitCostWei = none := by decide
example : spinxAcceptOwner spinxInit 0 = none := by decide
end LeanVerify
