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
# Only whole numbers are taken, so an argument such as a[$(cmd)] can no longer run cmd (see calc.sh).
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
# refused NAME BAD ARG...: NAME ARG... prints nothing, names BAD on standard error and returns 1.
refused() {
  local f=$1 bad=$2 out st=0; shift 2
  # Callers' shells run without set -u; under it bash stops at the unset a in a[$(cmd)] before running cmd.
  out=$(set +u; "$f" "$@" 2>"$dir/err") || st=$?
  [ "$st" = 1 ] && [ -z "$out" ] && [ "$(cat "$dir/err")" = "$f: not a whole number: $bad" ] ||
    { echo "$f with the argument '$bad' was not refused"; exit 1; }
}
cmd="a[\$(touch '$dir/ran')]"
for f in add mul quot; do
  refused "$f" "$cmd" "$cmd" 2
  refused "$f" "$cmd" 2 "$cmd"
done
[ ! -e "$dir/ran" ] || { echo "a command hidden in an argument ran"; exit 1; }
refused add abc abc 1
refused add 0x10 0x10 1
refused mul 1.5 1.5 2
refused quot '' 7 ''
refused add abc abc
refused mul abc 2 3 abc
[ "$(mul +3 4)" = 12 ] || { echo "mul with a plus sign failed"; exit 1; }
# A leading zero is still base ten: add 010 1 once printed 9, reading 010 as octal.
[ "$(add 010 1)" = 11 ] || { echo "add with a leading zero failed"; exit 1; }
[ "$(add -010 1)" = -9 ] || { echo "add with a sign and a leading zero failed"; exit 1; }
echo "all tests passed"
