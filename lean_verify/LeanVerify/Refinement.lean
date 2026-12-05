import LeanVerify.Correctness
namespace LeanVerify
def bioid_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bioid_gateMint bioid_gateInit 2 (2 * bioid_gateUnitCostWei)).isSome = true := by decide
example : bioid_gateMint { bioid_gateInit with locked := 2 } 1 bioid_gateUnitCostWei = none := by decide
example : bioid_gateAcceptOwner bioid_gateInit 0 = none := by decide
end LeanVerify
