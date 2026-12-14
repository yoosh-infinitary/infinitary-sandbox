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
[ "$(mul 4 5)" = 20 ] || { echo "mul of 4 and 5 failed"; exit 1; }
# A missing argument prints 0, as asked for add and mul.
[ "$(add 5)" = 0 ] || { echo "add with a missing second operand failed"; exit 1; }
[ "$(add)" = 0 ] || { echo "add with no operands failed"; exit 1; }
[ "$(mul 5)" = 0 ] || { echo "mul with a missing second operand failed"; exit 1; }
[ "$(mul)" = 0 ] || { echo "mul with no operands failed"; exit 1; }
[ "$(quot 7 2)" = 3 ] || { echo "quot of 7 by 2 failed"; exit 1; }
[ "$(quot 6 3)" = 2 ] || { echo "quot of 6 by 3 failed"; exit 1; }
[ "$(quot 1 2)" = 0 ] || { echo "quot of 1 by 2 failed"; exit 1; }
[ "$(quot 0 5)" = 0 ] || { echo "quot with zero first operand failed"; exit 1; }
[ "$(quot -7 2)" = -3 ] || { echo "quot with negative first operand failed"; exit 1; }
[ "$(quot 7 -2)" = -3 ] || { echo "quot with negative second operand failed"; exit 1; }
# Division by zero prints 0 (see calc.sh).
[ "$(quot 7 0)" = 0 ] || { echo "quot by zero failed"; exit 1; }
[ "$(quot 5)" = 0 ] || { echo "quot with a missing second operand failed"; exit 1; }
[ "$(quot)" = 0 ] || { echo "quot with no operands failed"; exit 1; }
echo "all tests passed"
