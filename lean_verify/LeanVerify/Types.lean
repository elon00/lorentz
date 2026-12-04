-- Grounded in lorentz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lorentzUnitCostWei : Nat := 1
def lorentzMaxCap : Nat := 10000
def lorentzDecimals : Nat := 9
inductive LorentzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
