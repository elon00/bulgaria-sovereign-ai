import LeanVerify.Transitions
namespace LeanVerify
def bulgaria_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= bulgaria_sovereign_aiQuotaCap
end LeanVerify
