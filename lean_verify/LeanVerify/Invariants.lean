import LeanVerify.Transitions
namespace LeanVerify
def auditcertSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= auditcertMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
