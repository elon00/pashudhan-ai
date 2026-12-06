-- Grounded in pashudhan-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def pashudhan_aiQuotaCap : Nat := 10000
def pashudhan_aiEpochUnit : Nat := 100000
inductive PashudhanAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
