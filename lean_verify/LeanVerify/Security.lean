import LeanVerify.Invariants
namespace LeanVerify
theorem thresh_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : threshMint st amt val = none := by
  simp [threshMint, hLock]

theorem thresh_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * threshUnitCostWei) : threshMint st amt val = none := by
  unfold threshMint
  simp [Nat.not_le_of_lt hUnder]

theorem thresh_zero_owner_rejected (st : ContractState) :
    threshAcceptOwner st 0 = none := by
  simp [threshAcceptOwner]
end LeanVerify
