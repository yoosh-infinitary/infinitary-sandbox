#!/usr/bin/env bash
# Tiny calculator used only for the Infinitary test.
add() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 + $2 )); }
# $(( )) rejects a negative exponent with an internal error that aborts the caller in POSIX mode, so pow refuses it first.
pow() { [ $# -ge 2 ] || { echo 0; return; }; (( $2 >= 0 )) || { echo "pow: negative exponent" >&2; return 1; }; echo $(( $1 ** $2 )); }
mul() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 * $2 )); }
