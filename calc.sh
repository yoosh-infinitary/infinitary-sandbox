#!/usr/bin/env bash
# Tiny calculator used only for the Infinitary test.
# $(( )) runs a command hidden in an argument such as a[$(cmd)], so _calc refuses any argument that is
# not a sign and decimal digits, listed because a range can match more in some locales. It reads each
# in base 10, so 010 is ten, with the sign outside 10#: bash 3.2 reads 10#-5 as 0 - 5 and bash 5 refuses it.
_calc() {
  local f=$1 op=$2 n d t=(); shift 2
  for n; do
    d=${n#[+-]}
    case $d in ''|*[!0123456789]*) echo "$f: not a whole number: $n" >&2; return 1;; esac
    t+=("${n%"$d"}10#$d")
  done
  # Fewer than two numbers, or division by zero, prints 0 rather than failing the calculator.
  [ $# -ge 2 ] && { [ "$op" != / ] || (( t[1] )); } || { echo 0; return; }
  echo $(( t[0] $op t[1] ))
}
add() { _calc add + "$@"; }
mul() { _calc mul '*' "$@"; }
quot() { _calc quot / "$@"; }
