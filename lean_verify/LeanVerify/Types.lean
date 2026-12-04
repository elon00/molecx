-- Grounded in molecx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def molecxUnitCostWei : Nat := 1
def molecxMaxCap : Nat := 10000
def molecxDecimals : Nat := 9
inductive MolecxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
