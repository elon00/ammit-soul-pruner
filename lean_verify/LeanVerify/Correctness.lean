import LeanVerify.Security
namespace LeanVerify
theorem ammit_soul_pruner_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ammit_soul_prunerMint st amt val = some st') :
    st'.totalSupply <= ammit_soul_prunerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ammit_soul_prunerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ammit_soul_pruner_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ammit_soul_prunerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ammit_soul_prunerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
