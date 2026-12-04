import LeanVerify.Invariants
namespace LeanVerify
theorem hyperion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperionMint st amt val = none := by
  simp [hyperionMint, hLock]

theorem hyperion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperionUnitCostWei) : hyperionMint st amt val = none := by
  unfold hyperionMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperion_zero_owner_rejected (st : ContractState) :
    hyperionAcceptOwner st 0 = none := by
  simp [hyperionAcceptOwner]
end LeanVerify
