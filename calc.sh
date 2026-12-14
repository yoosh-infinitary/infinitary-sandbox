#!/usr/bin/env bash
# Tiny calculator used only for the Infinitary test.
add() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 + $2 )); }
mul() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 * $2 )); }
# Division by zero prints 0 rather than failing the calculator.
quot() { [ $# -ge 2 ] && [ "$2" -ne 0 ] || { echo 0; return; }; echo $(( $1 / $2 )); }
