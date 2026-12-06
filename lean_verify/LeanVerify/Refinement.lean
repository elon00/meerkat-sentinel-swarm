import LeanVerify.Correctness
namespace LeanVerify
def meerkat_sentinel_swarmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meerkat_sentinel_swarmMint meerkat_sentinel_swarmInit 2 (2 * meerkat_sentinel_swarmUnitCostWei)).isSome = true := by decide
example : meerkat_sentinel_swarmMint { meerkat_sentinel_swarmInit with locked := 2 } 1 meerkat_sentinel_swarmUnitCostWei = none := by decide
example : meerkat_sentinel_swarmAcceptOwner meerkat_sentinel_swarmInit 0 = none := by decide
end LeanVerify
