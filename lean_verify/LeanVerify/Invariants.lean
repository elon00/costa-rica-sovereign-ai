import LeanVerify.Transitions
namespace LeanVerify
def costa_rica_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= costa_rica_sovereign_aiQuotaCap
end LeanVerify
