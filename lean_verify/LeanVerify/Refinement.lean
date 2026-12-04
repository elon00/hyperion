import LeanVerify.Correctness
namespace LeanVerify
def hyperionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperionMint hyperionInit 2 (2 * hyperionUnitCostWei)).isSome = true := by decide
example : hyperionMint { hyperionInit with locked := 2 } 1 hyperionUnitCostWei = none := by decide
example : hyperionAcceptOwner hyperionInit 0 = none := by decide
end LeanVerify
