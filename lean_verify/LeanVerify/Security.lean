import LeanVerify.Invariants
namespace LeanVerify
theorem auditcert_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : auditcertMint st amt val = none := by
  simp [auditcertMint, hLock]

theorem auditcert_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * auditcertUnitCostWei) : auditcertMint st amt val = none := by
  unfold auditcertMint
  simp [Nat.not_le_of_lt hUnder]

theorem auditcert_zero_owner_rejected (st : ContractState) :
    auditcertAcceptOwner st 0 = none := by
  simp [auditcertAcceptOwner]
end LeanVerify
