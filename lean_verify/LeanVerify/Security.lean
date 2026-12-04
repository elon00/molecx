import LeanVerify.Invariants
namespace LeanVerify
theorem molecx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : molecxMint st amt val = none := by
  simp [molecxMint, hLock]

theorem molecx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * molecxUnitCostWei) : molecxMint st amt val = none := by
  unfold molecxMint
  simp [Nat.not_le_of_lt hUnder]

theorem molecx_zero_owner_rejected (st : ContractState) :
    molecxAcceptOwner st 0 = none := by
  simp [molecxAcceptOwner]
end LeanVerify
