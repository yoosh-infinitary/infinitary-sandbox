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
[ "$(mod 7 3)" = 1 ] || { echo "mod of 7 by 3 failed"; exit 1; }
[ "$(mod 6 3)" = 0 ] || { echo "mod with no remainder failed"; exit 1; }
# mod is the remainder of integer division, so its sign follows the first operand.
[ "$(mod -7 3)" = -1 ] || { echo "mod with negative first operand failed"; exit 1; }
[ "$(mod 7 -3)" = 1 ] || { echo "mod with negative second operand failed"; exit 1; }
# A missing argument prints 0, as for add and mul.
[ "$(mod 5)" = 0 ] || { echo "mod with a missing second operand failed"; exit 1; }
[ "$(mod)" = 0 ] || { echo "mod with no operands failed"; exit 1; }
# A zero divisor must not abort the caller's shell: mod prints nothing, explains on stderr and returns 1.
[ "$(mod 5 0 2>/dev/null || echo "status $?")" = "status 1" ] || { echo "mod by zero did not return status 1 with no output"; exit 1; }
[ "$(mod 5 0 2>&1 >/dev/null)" = "mod: division by zero" ] || { echo "mod by zero did not explain the error"; exit 1; }
echo "all tests passed"
