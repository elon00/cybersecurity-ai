-- Grounded in cybersecurity-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def cybersecurity_aiUnitCostWei : Nat := 1
def cybersecurity_aiMaxCap : Nat := 10000
def cybersecurity_aiDecimals : Nat := 9
inductive CybersecurityAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
