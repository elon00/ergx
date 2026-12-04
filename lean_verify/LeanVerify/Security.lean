import LeanVerify.Invariants
namespace LeanVerify
theorem ergx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ergxMint st amt val = none := by
  simp [ergxMint, hLock]

theorem ergx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ergxUnitCostWei) : ergxMint st amt val = none := by
  unfold ergxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ergx_zero_owner_rejected (st : ContractState) :
    ergxAcceptOwner st 0 = none := by
  simp [ergxAcceptOwner]
end LeanVerify
