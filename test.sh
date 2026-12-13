#!/usr/bin/env bash
set -eu
. ./calc.sh
[ "$(add 2 3)" = 5 ] || { echo "add failed"; exit 1; }
[ "$(add 0 5)" = 5 ] || { echo "add with zero first operand failed"; exit 1; }
[ "$(add 5 0)" = 5 ] || { echo "add with zero second operand failed"; exit 1; }
[ "$(add 0 0)" = 0 ] || { echo "add of two zeros failed"; exit 1; }
[ "$(add -2 3)" = 1 ] || { echo "add with negative first operand failed"; exit 1; }
[ "$(add 2 -3)" = -1 ] || { echo "add with negative second operand failed"; exit 1; }
[ "$(add -2 -3)" = -5 ] || { echo "add of two negatives failed"; exit 1; }
[ "$(pow 2 3)" = 8 ] || { echo "pow of 2 to the 3 failed"; exit 1; }
[ "$(pow 5 0)" = 1 ] || { echo "pow with a zero exponent failed"; exit 1; }
[ "$(pow -2 3)" = -8 ] || { echo "pow with a negative base failed"; exit 1; }
# A missing argument prints 0, as it does for add and mul.
[ "$(pow 5)" = 0 ] || { echo "pow with a missing exponent failed"; exit 1; }
[ "$(pow)" = 0 ] || { echo "pow with no operands failed"; exit 1; }
# A negative exponent is refused: pow prints nothing, explains on stderr and returns 1.
[ "$(pow 2 -1 2>/dev/null || echo "status $?")" = "status 1" ] || { echo "pow with a negative exponent did not return status 1 with no output"; exit 1; }
[ "$(pow 2 -1 2>&1 >/dev/null)" = "pow: negative exponent" ] || { echo "pow with a negative exponent did not explain the error"; exit 1; }
[ "$(mul 4 5)" = 20 ] || { echo "mul of 4 and 5 failed"; exit 1; }
# A missing argument prints 0, as asked for add and mul.
[ "$(add 5)" = 0 ] || { echo "add with a missing second operand failed"; exit 1; }
[ "$(add)" = 0 ] || { echo "add with no operands failed"; exit 1; }
[ "$(mul 5)" = 0 ] || { echo "mul with a missing second operand failed"; exit 1; }
[ "$(mul)" = 0 ] || { echo "mul with no operands failed"; exit 1; }
echo "all tests passed"
