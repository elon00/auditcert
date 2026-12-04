-- Grounded in auditcert (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def auditcertUnitCostWei : Nat := 100000
def auditcertMaxCap : Nat := 10000
def auditcertDecimals : Nat := 18
inductive AuditcertErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
