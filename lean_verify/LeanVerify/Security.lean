import LeanVerify.Invariants
namespace LeanVerify
theorem titan_scale_datastore_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : titan_scale_datastoreMint st amt val = none := by
  simp [titan_scale_datastoreMint, hLock]

theorem titan_scale_datastore_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * titan_scale_datastoreUnitCostWei) : titan_scale_datastoreMint st amt val = none := by
  unfold titan_scale_datastoreMint
  simp [Nat.not_le_of_lt hUnder]

theorem titan_scale_datastore_zero_owner_rejected (st : ContractState) :
    titan_scale_datastoreAcceptOwner st 0 = none := by
  simp [titan_scale_datastoreAcceptOwner]
end LeanVerify
