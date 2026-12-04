-- Grounded in renderx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def renderxUnitCostWei : Nat := 1
def renderxMaxCap : Nat := 10000
def renderxDecimals : Nat := 9
inductive RenderxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
