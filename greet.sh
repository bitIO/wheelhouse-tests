#!/usr/bin/env bash
# Prints a greeting. Usage: greet.sh NAME
set -eu
if [ $# -ne 1 ]; then
  echo "usage: greet.sh NAME" >&2
  exit 2
fi
printf 'Hello, %s!\n' "$1"
