import LeanVerify.Invariants
namespace LeanVerify
theorem psyche_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : psycheMint st amt val = none := by
  simp [psycheMint, hLock]

theorem psyche_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * psycheUnitCostWei) : psycheMint st amt val = none := by
  unfold psycheMint
  simp [Nat.not_le_of_lt hUnder]

theorem psyche_zero_owner_rejected (st : ContractState) :
    psycheAcceptOwner st 0 = none := by
  simp [psycheAcceptOwner]
end LeanVerify
