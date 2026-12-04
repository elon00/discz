import LeanVerify.Invariants
namespace LeanVerify
theorem discz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : disczMint st amt val = none := by
  simp [disczMint, hLock]

theorem discz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * disczUnitCostWei) : disczMint st amt val = none := by
  unfold disczMint
  simp [Nat.not_le_of_lt hUnder]

theorem discz_zero_owner_rejected (st : ContractState) :
    disczAcceptOwner st 0 = none := by
  simp [disczAcceptOwner]
end LeanVerify
