import LeanVerify.Transitions
namespace LeanVerify
def northeastconnect_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= northeastconnect_aiQuotaCap
end LeanVerify
