import LeanVerify.Correctness
namespace LeanVerify
def gasmaster_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gasmaster_gateMint gasmaster_gateInit 2 (2 * gasmaster_gateUnitCostWei)).isSome = true := by decide
example : gasmaster_gateMint { gasmaster_gateInit with locked := 2 } 1 gasmaster_gateUnitCostWei = none := by decide
example : gasmaster_gateAcceptOwner gasmaster_gateInit 0 = none := by decide
end LeanVerify
