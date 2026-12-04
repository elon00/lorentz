import LeanVerify.Invariants
namespace LeanVerify
theorem lorentz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lorentzMint st amt val = none := by
  simp [lorentzMint, hLock]

theorem lorentz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lorentzUnitCostWei) : lorentzMint st amt val = none := by
  unfold lorentzMint
  simp [Nat.not_le_of_lt hUnder]

theorem lorentz_zero_owner_rejected (st : ContractState) :
    lorentzAcceptOwner st 0 = none := by
  simp [lorentzAcceptOwner]
end LeanVerify
