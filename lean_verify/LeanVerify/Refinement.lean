import LeanVerify.Correctness
namespace LeanVerify
def julian_schwinger_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (julian_schwinger_aiDisburse julian_schwinger_aiInitReserve 7 200).isSome = true := by decide
example : julian_schwinger_aiDisburse julian_schwinger_aiInitReserve 9 200 = none := by decide
example : julian_schwinger_aiDisburse julian_schwinger_aiInitReserve 7 600 = none := by decide
end LeanVerify
