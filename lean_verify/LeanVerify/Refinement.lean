import LeanVerify.Correctness
namespace LeanVerify
def carbongreen_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (carbongreen_gateMint carbongreen_gateInit 2 (2 * carbongreen_gateUnitCostWei)).isSome = true := by decide
example : carbongreen_gateMint { carbongreen_gateInit with locked := 2 } 1 carbongreen_gateUnitCostWei = none := by decide
example : carbongreen_gateAcceptOwner carbongreen_gateInit 0 = none := by decide
end LeanVerify
