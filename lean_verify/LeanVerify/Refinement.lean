import LeanVerify.Correctness
namespace LeanVerify
def anton_zeilinger_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (anton_zeilinger_aiDisburse anton_zeilinger_aiInitReserve 7 200).isSome = true := by decide
example : anton_zeilinger_aiDisburse anton_zeilinger_aiInitReserve 9 200 = none := by decide
example : anton_zeilinger_aiDisburse anton_zeilinger_aiInitReserve 7 600 = none := by decide
end LeanVerify
