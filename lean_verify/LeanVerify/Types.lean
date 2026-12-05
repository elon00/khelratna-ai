-- Grounded in khelratna-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def khelratna_aiQuotaCap : Nat := 10000
def khelratna_aiEpochUnit : Nat := 100000
inductive KhelratnaAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
