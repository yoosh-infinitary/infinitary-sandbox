#!/usr/bin/env bash
# Tiny calculator used only for the Infinitary test.
add() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 + $2 )); }
mul() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 * $2 )); }
# A zero divisor would abort the caller's whole script inside $(( )), so it is refused before dividing.
mod() { [ $# -ge 2 ] || { echo 0; return; }; (( $2 )) || { echo "mod: division by zero" >&2; return 1; }; echo $(( $1 % $2 )); }
