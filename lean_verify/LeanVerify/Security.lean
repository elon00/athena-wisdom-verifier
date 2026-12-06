import LeanVerify.Invariants
namespace LeanVerify
theorem athena_wisdom_verifier_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : athena_wisdom_verifierMint st amt val = none := by
  simp [athena_wisdom_verifierMint, hLock]

theorem athena_wisdom_verifier_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * athena_wisdom_verifierUnitCostWei) : athena_wisdom_verifierMint st amt val = none := by
  unfold athena_wisdom_verifierMint
  simp [Nat.not_le_of_lt hUnder]

theorem athena_wisdom_verifier_zero_owner_rejected (st : ContractState) :
    athena_wisdom_verifierAcceptOwner st 0 = none := by
  simp [athena_wisdom_verifierAcceptOwner]
end LeanVerify
