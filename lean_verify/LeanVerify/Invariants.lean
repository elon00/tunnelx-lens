import LeanVerify.Transitions
namespace LeanVerify
def tunnelx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tunnelx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
