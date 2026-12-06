import LeanVerify.Transitions
namespace LeanVerify
def meerkat_sentinel_swarmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meerkat_sentinel_swarmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
