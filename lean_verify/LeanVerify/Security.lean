import LeanVerify.Invariants
namespace LeanVerify
theorem coiner_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : coinerMint st amt val = none := by
  simp [coinerMint, hLock]

theorem coiner_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * coinerUnitCostWei) : coinerMint st amt val = none := by
  unfold coinerMint
  simp [Nat.not_le_of_lt hUnder]

theorem coiner_zero_owner_rejected (st : ContractState) :
    coinerAcceptOwner st 0 = none := by
  simp [coinerAcceptOwner]
end LeanVerify
