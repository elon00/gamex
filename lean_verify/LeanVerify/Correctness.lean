import LeanVerify.Security
namespace LeanVerify
theorem gamex_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gamexMint st amt val = some st') :
    st'.totalSupply <= gamexMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gamexMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gamex_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gamexMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gamexMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
