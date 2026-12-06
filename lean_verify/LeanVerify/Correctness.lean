import LeanVerify.Security
namespace LeanVerify
theorem lemur_ring_signature_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : lemur_ring_signatureMint st amt val = some st') :
    st'.totalSupply <= lemur_ring_signatureMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold lemur_ring_signatureMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem lemur_ring_signature_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : lemur_ring_signatureMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold lemur_ring_signatureMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
