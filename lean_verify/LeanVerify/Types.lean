-- Grounded in bioid-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bioid_gateUnitCostWei : Nat := 100000
def bioid_gateMaxCap : Nat := 10000
def bioid_gateDecimals : Nat := 18
inductive BioidGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
