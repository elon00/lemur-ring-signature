import LeanVerify.Invariants
namespace LeanVerify
theorem lemur_ring_signature_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lemur_ring_signatureMint st amt val = none := by
  simp [lemur_ring_signatureMint, hLock]

theorem lemur_ring_signature_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lemur_ring_signatureUnitCostWei) : lemur_ring_signatureMint st amt val = none := by
  unfold lemur_ring_signatureMint
  simp [Nat.not_le_of_lt hUnder]

theorem lemur_ring_signature_zero_owner_rejected (st : ContractState) :
    lemur_ring_signatureAcceptOwner st 0 = none := by
  simp [lemur_ring_signatureAcceptOwner]
end LeanVerify
