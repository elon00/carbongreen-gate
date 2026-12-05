import LeanVerify.Invariants
namespace LeanVerify
theorem carbongreen_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : carbongreen_gateMint st amt val = none := by
  simp [carbongreen_gateMint, hLock]

theorem carbongreen_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * carbongreen_gateUnitCostWei) : carbongreen_gateMint st amt val = none := by
  unfold carbongreen_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem carbongreen_gate_zero_owner_rejected (st : ContractState) :
    carbongreen_gateAcceptOwner st 0 = none := by
  simp [carbongreen_gateAcceptOwner]
end LeanVerify
