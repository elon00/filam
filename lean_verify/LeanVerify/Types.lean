-- Grounded in filam (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def filamUnitCostWei : Nat := 1
def filamMaxCap : Nat := 10000
def filamDecimals : Nat := 9
inductive FilamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
