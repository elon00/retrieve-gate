import LeanVerify.Invariants
namespace LeanVerify
theorem retrieve_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : retrieve_gateMint st amt val = none := by
  simp [retrieve_gateMint, hLock]

theorem retrieve_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * retrieve_gateUnitCostWei) : retrieve_gateMint st amt val = none := by
  unfold retrieve_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem retrieve_gate_zero_owner_rejected (st : ContractState) :
    retrieve_gateAcceptOwner st 0 = none := by
  simp [retrieve_gateAcceptOwner]
end LeanVerify
