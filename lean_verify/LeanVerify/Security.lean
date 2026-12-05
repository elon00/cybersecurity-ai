import LeanVerify.Invariants
namespace LeanVerify
theorem cybersecurity_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cybersecurity_aiMint st amt val = none := by
  simp [cybersecurity_aiMint, hLock]

theorem cybersecurity_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cybersecurity_aiUnitCostWei) : cybersecurity_aiMint st amt val = none := by
  unfold cybersecurity_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem cybersecurity_ai_zero_owner_rejected (st : ContractState) :
    cybersecurity_aiAcceptOwner st 0 = none := by
  simp [cybersecurity_aiAcceptOwner]
end LeanVerify
