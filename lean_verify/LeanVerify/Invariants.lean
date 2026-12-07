import LeanVerify.Transitions
namespace LeanVerify
def suriname_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= suriname_sovereign_aiQuotaCap
end LeanVerify
