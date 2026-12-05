import LeanVerify.Transitions
namespace LeanVerify
def pashudhan_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= pashudhan_aiQuotaCap
end LeanVerify
