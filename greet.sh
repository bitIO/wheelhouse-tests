#!/usr/bin/env bash
# Prints a greeting. Usage: greet.sh [--shout] NAME
set -eu
shout=0
if [ "${1-}" = "--shout" ]; then
  shout=1
  shift
fi
if [ $# -ne 1 ]; then
  echo "usage: greet.sh [--shout] NAME" >&2
  exit 2
fi
greeting=$(printf 'Hello, %s!' "$1")
if [ "$shout" = 1 ]; then
  # tr, not ${var^^}: macOS ships bash 3.2
  greeting=$(printf '%s' "$greeting" | tr '[:lower:]' '[:upper:]')
fi
printf '%s\n' "$greeting"
