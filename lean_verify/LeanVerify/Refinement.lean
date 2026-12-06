import LeanVerify.Correctness
namespace LeanVerify
def lemur_ring_signatureInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lemur_ring_signatureMint lemur_ring_signatureInit 2 (2 * lemur_ring_signatureUnitCostWei)).isSome = true := by decide
example : lemur_ring_signatureMint { lemur_ring_signatureInit with locked := 2 } 1 lemur_ring_signatureUnitCostWei = none := by decide
example : lemur_ring_signatureAcceptOwner lemur_ring_signatureInit 0 = none := by decide
end LeanVerify
