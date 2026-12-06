-- Grounded in ammit-soul-pruner (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ammit_soul_prunerUnitCostWei : Nat := 100000
def ammit_soul_prunerMaxCap : Nat := 10000
def ammit_soul_prunerDecimals : Nat := 18
inductive AmmitSoulPrunerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
