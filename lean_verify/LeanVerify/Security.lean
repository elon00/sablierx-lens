import LeanVerify.Invariants
namespace LeanVerify
theorem sablierx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sablierx_lensMint st amt val = none := by
  simp [sablierx_lensMint, hLock]

theorem sablierx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sablierx_lensUnitCostWei) : sablierx_lensMint st amt val = none := by
  unfold sablierx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem sablierx_lens_zero_owner_rejected (st : ContractState) :
    sablierx_lensAcceptOwner st 0 = none := by
  simp [sablierx_lensAcceptOwner]
end LeanVerify
