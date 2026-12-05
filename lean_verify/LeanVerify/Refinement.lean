import LeanVerify.Correctness
namespace LeanVerify
def fritz_zwicky_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (fritz_zwicky_aiDisburse fritz_zwicky_aiInitReserve 7 200).isSome = true := by decide
example : fritz_zwicky_aiDisburse fritz_zwicky_aiInitReserve 9 200 = none := by decide
example : fritz_zwicky_aiDisburse fritz_zwicky_aiInitReserve 7 600 = none := by decide
end LeanVerify
