import LeanVerify.Invariants
namespace LeanVerify
theorem renderx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : renderxMint st amt val = none := by
  simp [renderxMint, hLock]

theorem renderx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * renderxUnitCostWei) : renderxMint st amt val = none := by
  unfold renderxMint
  simp [Nat.not_le_of_lt hUnder]

theorem renderx_zero_owner_rejected (st : ContractState) :
    renderxAcceptOwner st 0 = none := by
  simp [renderxAcceptOwner]
end LeanVerify
