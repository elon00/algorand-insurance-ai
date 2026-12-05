-- Grounded in algorand-insurance-ai (src/main.rs, contracts/algorand_micro_insurance.py, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algorand_insurance_aiQuotaCap : Nat := 10000
def algorand_insurance_aiEpochUnit : Nat := 100000
inductive AlgorandInsuranceAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
