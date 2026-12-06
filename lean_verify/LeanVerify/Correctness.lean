import LeanVerify.Security
namespace LeanVerify
theorem athena_wisdom_verifier_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : athena_wisdom_verifierMint st amt val = some st') :
    st'.totalSupply <= athena_wisdom_verifierMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold athena_wisdom_verifierMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem athena_wisdom_verifier_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : athena_wisdom_verifierMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold athena_wisdom_verifierMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
