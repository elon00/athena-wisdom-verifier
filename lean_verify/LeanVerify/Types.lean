-- Grounded in athena-wisdom-verifier (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def athena_wisdom_verifierUnitCostWei : Nat := 100000
def athena_wisdom_verifierMaxCap : Nat := 10000
def athena_wisdom_verifierDecimals : Nat := 18
inductive AthenaWisdomVerifierErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
