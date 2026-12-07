import LeanVerify.Security
namespace LeanVerify
theorem meerkat_sentinel_swarm_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : meerkat_sentinel_swarmMint st amt val = some st') :
    st'.totalSupply <= meerkat_sentinel_swarmMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold meerkat_sentinel_swarmMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem meerkat_sentinel_swarm_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : meerkat_sentinel_swarmMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold meerkat_sentinel_swarmMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
