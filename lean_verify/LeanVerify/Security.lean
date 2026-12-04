import LeanVerify.Invariants
namespace LeanVerify
theorem perpex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : perpexMint st amt val = none := by
  simp [perpexMint, hLock]

theorem perpex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * perpexUnitCostWei) : perpexMint st amt val = none := by
  unfold perpexMint
  simp [Nat.not_le_of_lt hUnder]

theorem perpex_zero_owner_rejected (st : ContractState) :
    perpexAcceptOwner st 0 = none := by
  simp [perpexAcceptOwner]
end LeanVerify
