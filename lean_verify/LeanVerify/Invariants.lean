import LeanVerify.Transitions
namespace LeanVerify
def khelratna_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= khelratna_aiQuotaCap
end LeanVerify
