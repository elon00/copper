import LeanVerify.Invariants
namespace LeanVerify
theorem copper_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : copperMint st amt val = none := by
  simp [copperMint, hLock]

theorem copper_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * copperUnitCostWei) : copperMint st amt val = none := by
  unfold copperMint
  simp [Nat.not_le_of_lt hUnder]

theorem copper_zero_owner_rejected (st : ContractState) :
    copperAcceptOwner st 0 = none := by
  simp [copperAcceptOwner]
end LeanVerify
