import LeanVerify.Correctness
namespace LeanVerify
def lorentzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lorentzMint lorentzInit 2 (2 * lorentzUnitCostWei)).isSome = true := by decide
example : lorentzMint { lorentzInit with locked := 2 } 1 lorentzUnitCostWei = none := by decide
example : lorentzAcceptOwner lorentzInit 0 = none := by decide
end LeanVerify
