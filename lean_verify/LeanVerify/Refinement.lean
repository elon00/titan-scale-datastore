import LeanVerify.Correctness
namespace LeanVerify
def titan_scale_datastoreInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (titan_scale_datastoreMint titan_scale_datastoreInit 2 (2 * titan_scale_datastoreUnitCostWei)).isSome = true := by decide
example : titan_scale_datastoreMint { titan_scale_datastoreInit with locked := 2 } 1 titan_scale_datastoreUnitCostWei = none := by decide
example : titan_scale_datastoreAcceptOwner titan_scale_datastoreInit 0 = none := by decide
end LeanVerify
