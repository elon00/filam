import LeanVerify.Invariants
namespace LeanVerify
theorem filam_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : filamMint st amt val = none := by
  simp [filamMint, hLock]

theorem filam_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * filamUnitCostWei) : filamMint st amt val = none := by
  unfold filamMint
  simp [Nat.not_le_of_lt hUnder]

theorem filam_zero_owner_rejected (st : ContractState) :
    filamAcceptOwner st 0 = none := by
  simp [filamAcceptOwner]
end LeanVerify
