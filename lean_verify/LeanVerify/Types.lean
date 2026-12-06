-- Grounded in meerkat-sentinel-swarm (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meerkat_sentinel_swarmUnitCostWei : Nat := 100000
def meerkat_sentinel_swarmMaxCap : Nat := 10000
def meerkat_sentinel_swarmDecimals : Nat := 18
inductive MeerkatSentinelSwarmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
