import LeanVerify.Invariants
namespace LeanVerify
theorem harvst_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : harvstMint st amt val = none := by
  simp [harvstMint, hLock]

theorem harvst_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * harvstUnitCostWei) : harvstMint st amt val = none := by
  unfold harvstMint
  simp [Nat.not_le_of_lt hUnder]

theorem harvst_zero_owner_rejected (st : ContractState) :
    harvstAcceptOwner st 0 = none := by
  simp [harvstAcceptOwner]
end LeanVerify
