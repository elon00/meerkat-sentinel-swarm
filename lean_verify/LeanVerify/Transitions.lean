import LeanVerify.State
namespace LeanVerify
def meerkat_sentinel_swarmMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * meerkat_sentinel_swarmUnitCostWei then none
  else if st.totalSupply + amount > meerkat_sentinel_swarmMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def meerkat_sentinel_swarmAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
