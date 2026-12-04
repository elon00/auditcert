import LeanVerify.Correctness
namespace LeanVerify
def auditcertInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (auditcertMint auditcertInit 2 (2 * auditcertUnitCostWei)).isSome = true := by decide
example : auditcertMint { auditcertInit with locked := 2 } 1 auditcertUnitCostWei = none := by decide
example : auditcertAcceptOwner auditcertInit 0 = none := by decide
end LeanVerify
