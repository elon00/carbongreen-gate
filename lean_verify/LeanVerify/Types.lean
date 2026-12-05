-- Grounded in carbongreen-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def carbongreen_gateUnitCostWei : Nat := 100000
def carbongreen_gateMaxCap : Nat := 10000
def carbongreen_gateDecimals : Nat := 18
inductive CarbongreenGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
