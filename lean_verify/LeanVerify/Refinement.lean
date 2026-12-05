import LeanVerify.Correctness
namespace LeanVerify
def cybersecurity_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cybersecurity_aiMint cybersecurity_aiInit 2 (2 * cybersecurity_aiUnitCostWei)).isSome = true := by decide
example : cybersecurity_aiMint { cybersecurity_aiInit with locked := 2 } 1 cybersecurity_aiUnitCostWei = none := by decide
example : cybersecurity_aiAcceptOwner cybersecurity_aiInit 0 = none := by decide
end LeanVerify
