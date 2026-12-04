import LeanVerify.Correctness
namespace LeanVerify
def psycheInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (psycheMint psycheInit 2 (2 * psycheUnitCostWei)).isSome = true := by decide
example : psycheMint { psycheInit with locked := 2 } 1 psycheUnitCostWei = none := by decide
example : psycheAcceptOwner psycheInit 0 = none := by decide
end LeanVerify
