#!/usr/bin/env bash
# Tiny calculator used only for the Infinitary test.
add() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 + $2 )); }
mul() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 * $2 )); }
sub() { [ $# -ge 2 ] || { echo 0; return; }; echo $(( $1 - $2 )); }
