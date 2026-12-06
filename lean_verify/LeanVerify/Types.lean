-- Grounded in sablierx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sablierx_lensUnitCostWei : Nat := 100000
def sablierx_lensMaxCap : Nat := 10000
def sablierx_lensDecimals : Nat := 18
inductive SablierxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
