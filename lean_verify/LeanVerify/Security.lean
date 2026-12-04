import LeanVerify.Invariants
namespace LeanVerify
theorem wattx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wattxMint st amt val = none := by
  simp [wattxMint, hLock]

theorem wattx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wattxUnitCostWei) : wattxMint st amt val = none := by
  unfold wattxMint
  simp [Nat.not_le_of_lt hUnder]

theorem wattx_zero_owner_rejected (st : ContractState) :
    wattxAcceptOwner st 0 = none := by
  simp [wattxAcceptOwner]
end LeanVerify
