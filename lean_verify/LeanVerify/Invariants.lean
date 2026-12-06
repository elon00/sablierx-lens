import LeanVerify.Transitions
namespace LeanVerify
def sablierx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sablierx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
