import LeanVerify.Invariants
namespace LeanVerify
theorem meerkat_sentinel_swarm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meerkat_sentinel_swarmMint st amt val = none := by
  simp [meerkat_sentinel_swarmMint, hLock]

theorem meerkat_sentinel_swarm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meerkat_sentinel_swarmUnitCostWei) : meerkat_sentinel_swarmMint st amt val = none := by
  unfold meerkat_sentinel_swarmMint
  simp [Nat.not_le_of_lt hUnder]

theorem meerkat_sentinel_swarm_zero_owner_rejected (st : ContractState) :
    meerkat_sentinel_swarmAcceptOwner st 0 = none := by
  simp [meerkat_sentinel_swarmAcceptOwner]
end LeanVerify
