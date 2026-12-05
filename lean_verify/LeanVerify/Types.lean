-- Grounded in northeastconnect-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def northeastconnect_aiQuotaCap : Nat := 10000
def northeastconnect_aiEpochUnit : Nat := 100000
inductive NortheastconnectAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
