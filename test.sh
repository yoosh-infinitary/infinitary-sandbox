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
[ "$(sub 5 3)" = 2 ] || { echo "sub of 3 from 5 failed"; exit 1; }
[ "$(sub 3 5)" = -2 ] || { echo "sub with a larger second operand failed"; exit 1; }
[ "$(sub -2 3)" = -5 ] || { echo "sub with negative first operand failed"; exit 1; }
[ "$(sub 2 -3)" = 5 ] || { echo "sub with negative second operand failed"; exit 1; }
# A missing argument prints 0, as asked for add and mul; sub follows them.
[ "$(add 5)" = 0 ] || { echo "add with a missing second operand failed"; exit 1; }
[ "$(add)" = 0 ] || { echo "add with no operands failed"; exit 1; }
[ "$(mul 5)" = 0 ] || { echo "mul with a missing second operand failed"; exit 1; }
[ "$(mul)" = 0 ] || { echo "mul with no operands failed"; exit 1; }
[ "$(sub 5)" = 0 ] || { echo "sub with a missing second operand failed"; exit 1; }
[ "$(sub)" = 0 ] || { echo "sub with no operands failed"; exit 1; }
echo "all tests passed"
