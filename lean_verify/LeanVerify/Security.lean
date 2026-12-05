import LeanVerify.Invariants
namespace LeanVerify
theorem zksyncx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zksyncxMint st amt val = none := by
  simp [zksyncxMint, hLock]

theorem zksyncx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zksyncxUnitCostWei) : zksyncxMint st amt val = none := by
  unfold zksyncxMint
  simp [Nat.not_le_of_lt hUnder]

theorem zksyncx_zero_owner_rejected (st : ContractState) :
    zksyncxAcceptOwner st 0 = none := by
  simp [zksyncxAcceptOwner]
end LeanVerify
