#!/usr/bin/env bash
# Tests for greet.sh. Run: bash test.sh
set -u
cd "$(dirname "$0")" || exit 1
failed=0

# check NAME ACTUAL EXPECTED
check() {
  if [ "$2" = "$3" ]; then
    printf 'ok   %s\n' "$1"
  else
    printf 'FAIL %s: expected "%s", got "%s"\n' "$1" "$3" "$2"
    failed=1
  fi
}

check "greets by name" "$(bash greet.sh Ana)" "Hello, Ana!"
check "needs exactly one name" "$(bash greet.sh 2>/dev/null; echo $?)" "2"
check "shouts the greeting" "$(bash greet.sh --shout Ana)" "HELLO, ANA!"
check "shout needs a name" "$(bash greet.sh --shout 2>/dev/null; echo $?)" "2"

exit "$failed"
