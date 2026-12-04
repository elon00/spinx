import LeanVerify.Invariants
namespace LeanVerify
theorem spinx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spinxMint st amt val = none := by
  simp [spinxMint, hLock]

theorem spinx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spinxUnitCostWei) : spinxMint st amt val = none := by
  unfold spinxMint
  simp [Nat.not_le_of_lt hUnder]

theorem spinx_zero_owner_rejected (st : ContractState) :
    spinxAcceptOwner st 0 = none := by
  simp [spinxAcceptOwner]
end LeanVerify
