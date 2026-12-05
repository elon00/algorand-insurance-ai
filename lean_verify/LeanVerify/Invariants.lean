import LeanVerify.Transitions
namespace LeanVerify
def algorand_insurance_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= algorand_insurance_aiQuotaCap
end LeanVerify
