import LeanVerify.Invariants
namespace LeanVerify
theorem tunnelx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tunnelx_lensMint st amt val = none := by
  simp [tunnelx_lensMint, hLock]

theorem tunnelx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tunnelx_lensUnitCostWei) : tunnelx_lensMint st amt val = none := by
  unfold tunnelx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem tunnelx_lens_zero_owner_rejected (st : ContractState) :
    tunnelx_lensAcceptOwner st 0 = none := by
  simp [tunnelx_lensAcceptOwner]
end LeanVerify
