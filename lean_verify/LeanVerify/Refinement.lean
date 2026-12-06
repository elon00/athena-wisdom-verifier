import LeanVerify.Correctness
namespace LeanVerify
def athena_wisdom_verifierInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (athena_wisdom_verifierMint athena_wisdom_verifierInit 2 (2 * athena_wisdom_verifierUnitCostWei)).isSome = true := by decide
example : athena_wisdom_verifierMint { athena_wisdom_verifierInit with locked := 2 } 1 athena_wisdom_verifierUnitCostWei = none := by decide
example : athena_wisdom_verifierAcceptOwner athena_wisdom_verifierInit 0 = none := by decide
end LeanVerify
