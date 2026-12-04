-- Grounded in perpex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def perpexUnitCostWei : Nat := 100000
def perpexMaxCap : Nat := 10000
def perpexDecimals : Nat := 18
inductive PerpexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
