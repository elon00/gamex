import LeanVerify.Invariants
namespace LeanVerify
theorem gamex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gamexMint st amt val = none := by
  simp [gamexMint, hLock]

theorem gamex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gamexUnitCostWei) : gamexMint st amt val = none := by
  unfold gamexMint
  simp [Nat.not_le_of_lt hUnder]

theorem gamex_zero_owner_rejected (st : ContractState) :
    gamexAcceptOwner st 0 = none := by
  simp [gamexAcceptOwner]
end LeanVerify
