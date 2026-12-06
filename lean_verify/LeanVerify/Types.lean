-- Grounded in titan-scale-datastore (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def titan_scale_datastoreUnitCostWei : Nat := 100000
def titan_scale_datastoreMaxCap : Nat := 10000
def titan_scale_datastoreDecimals : Nat := 18
inductive TitanScaleDatastoreErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
