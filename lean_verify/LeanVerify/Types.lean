-- Grounded in spinx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spinxUnitCostWei : Nat := 1
def spinxMaxCap : Nat := 10000
def spinxDecimals : Nat := 9
inductive SpinxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
