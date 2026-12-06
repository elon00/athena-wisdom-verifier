import LeanVerify.Transitions
namespace LeanVerify
def athena_wisdom_verifierSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= athena_wisdom_verifierMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
