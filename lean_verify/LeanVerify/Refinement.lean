import LeanVerify.Correctness
namespace LeanVerify
def silvio_micali_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (silvio_micali_aiMint silvio_micali_aiInit 2 (2 * silvio_micali_aiUnitCostWei)).isSome = true := by decide
example : silvio_micali_aiMint { silvio_micali_aiInit with locked := 2 } 1 silvio_micali_aiUnitCostWei = none := by decide
example : silvio_micali_aiAcceptOwner silvio_micali_aiInit 0 = none := by decide
end LeanVerify
