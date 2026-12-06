import LeanVerify.Transitions
namespace LeanVerify
def titan_scale_datastoreSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= titan_scale_datastoreMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
