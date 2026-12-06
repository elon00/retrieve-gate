-- Grounded in retrieve-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def retrieve_gateUnitCostWei : Nat := 100000
def retrieve_gateMaxCap : Nat := 10000
def retrieve_gateDecimals : Nat := 18
inductive RetrieveGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
