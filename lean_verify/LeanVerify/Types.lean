-- Grounded in lemur-ring-signature (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lemur_ring_signatureUnitCostWei : Nat := 100000
def lemur_ring_signatureMaxCap : Nat := 10000
def lemur_ring_signatureDecimals : Nat := 18
inductive LemurRingSignatureErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
