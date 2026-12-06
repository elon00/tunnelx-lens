-- Grounded in tunnelx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tunnelx_lensUnitCostWei : Nat := 100000
def tunnelx_lensMaxCap : Nat := 10000
def tunnelx_lensDecimals : Nat := 18
inductive TunnelxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
