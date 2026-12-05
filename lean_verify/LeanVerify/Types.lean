-- Grounded in gasmaster-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasmaster_gateUnitCostWei : Nat := 100000
def gasmaster_gateMaxCap : Nat := 10000
def gasmaster_gateDecimals : Nat := 18
inductive GasmasterGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
