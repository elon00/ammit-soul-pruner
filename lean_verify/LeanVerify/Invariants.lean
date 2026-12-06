import LeanVerify.Transitions
namespace LeanVerify
def ammit_soul_prunerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ammit_soul_prunerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
