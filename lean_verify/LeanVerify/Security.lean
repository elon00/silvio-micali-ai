import LeanVerify.Invariants
namespace LeanVerify
theorem silvio_micali_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : silvio_micali_aiMint st amt val = none := by
  simp [silvio_micali_aiMint, hLock]

theorem silvio_micali_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * silvio_micali_aiUnitCostWei) : silvio_micali_aiMint st amt val = none := by
  unfold silvio_micali_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem silvio_micali_ai_zero_owner_rejected (st : ContractState) :
    silvio_micali_aiAcceptOwner st 0 = none := by
  simp [silvio_micali_aiAcceptOwner]
end LeanVerify
