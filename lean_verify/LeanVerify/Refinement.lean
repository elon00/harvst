import LeanVerify.Correctness
namespace LeanVerify
def harvstInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (harvstMint harvstInit 2 (2 * harvstUnitCostWei)).isSome = true := by decide
example : harvstMint { harvstInit with locked := 2 } 1 harvstUnitCostWei = none := by decide
example : harvstAcceptOwner harvstInit 0 = none := by decide
end LeanVerify
