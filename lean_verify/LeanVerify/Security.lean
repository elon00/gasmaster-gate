import LeanVerify.Invariants
namespace LeanVerify
theorem gasmaster_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasmaster_gateMint st amt val = none := by
  simp [gasmaster_gateMint, hLock]

theorem gasmaster_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasmaster_gateUnitCostWei) : gasmaster_gateMint st amt val = none := by
  unfold gasmaster_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasmaster_gate_zero_owner_rejected (st : ContractState) :
    gasmaster_gateAcceptOwner st 0 = none := by
  simp [gasmaster_gateAcceptOwner]
end LeanVerify
