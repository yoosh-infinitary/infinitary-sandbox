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
[ "$(div 20 4)" = 5 ] || { echo "div of 20 by 4 failed"; exit 1; }
# div is integer arithmetic like add and mul, so a remainder is dropped.
[ "$(div 7 2)" = 3 ] || { echo "div of 7 by 2 failed"; exit 1; }
# A missing argument prints 0, as asked for add and mul; div follows them.
[ "$(add 5)" = 0 ] || { echo "add with a missing second operand failed"; exit 1; }
[ "$(add)" = 0 ] || { echo "add with no operands failed"; exit 1; }
[ "$(mul 5)" = 0 ] || { echo "mul with a missing second operand failed"; exit 1; }
[ "$(mul)" = 0 ] || { echo "mul with no operands failed"; exit 1; }
[ "$(div 5)" = 0 ] || { echo "div with a missing second operand failed"; exit 1; }
[ "$(div)" = 0 ] || { echo "div with no operands failed"; exit 1; }
# Dividing by zero must not abort the caller's shell: div prints nothing, explains on stderr and returns 1.
[ "$(div 5 0 2>/dev/null || echo "status $?")" = "status 1" ] || { echo "div by zero did not return status 1 with no output"; exit 1; }
[ "$(div 5 0 2>&1 >/dev/null)" = "div: division by zero" ] || { echo "div by zero did not explain the error"; exit 1; }
echo "all tests passed"
