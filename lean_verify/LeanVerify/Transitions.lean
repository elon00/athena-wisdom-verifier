import LeanVerify.State
namespace LeanVerify
def athena_wisdom_verifierMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * athena_wisdom_verifierUnitCostWei then none
  else if st.totalSupply + amount > athena_wisdom_verifierMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def athena_wisdom_verifierAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
