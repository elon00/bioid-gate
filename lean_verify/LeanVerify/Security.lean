import LeanVerify.Invariants
namespace LeanVerify
theorem bioid_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bioid_gateMint st amt val = none := by
  simp [bioid_gateMint, hLock]

theorem bioid_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bioid_gateUnitCostWei) : bioid_gateMint st amt val = none := by
  unfold bioid_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem bioid_gate_zero_owner_rejected (st : ContractState) :
    bioid_gateAcceptOwner st 0 = none := by
  simp [bioid_gateAcceptOwner]
end LeanVerify
