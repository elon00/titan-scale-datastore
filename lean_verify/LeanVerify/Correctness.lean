import LeanVerify.Security
namespace LeanVerify
theorem titan_scale_datastore_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : titan_scale_datastoreMint st amt val = some st') :
    st'.totalSupply <= titan_scale_datastoreMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold titan_scale_datastoreMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem titan_scale_datastore_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : titan_scale_datastoreMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold titan_scale_datastoreMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
