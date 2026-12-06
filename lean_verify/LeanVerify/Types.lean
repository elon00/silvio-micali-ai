-- Grounded in silvio-micali-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def silvio_micali_aiUnitCostWei : Nat := 1
def silvio_micali_aiMaxCap : Nat := 10000
def silvio_micali_aiDecimals : Nat := 9
inductive SilvioMicaliAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
