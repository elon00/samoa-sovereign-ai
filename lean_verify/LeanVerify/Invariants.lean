import LeanVerify.Transitions
namespace LeanVerify
def samoa_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= samoa_sovereign_aiQuotaCap
end LeanVerify
