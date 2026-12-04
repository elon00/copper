import LeanVerify.Security
namespace LeanVerify
theorem copper_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : copperMint st amt val = some st') :
    st'.totalSupply <= copperMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold copperMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem copper_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : copperMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold copperMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
