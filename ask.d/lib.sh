#!/bin/sh

ROOT=$(cd "$(dirname "$0")/.." && pwd)
PATH="$HOME/.cargo/bin:$PATH"
export PATH

case "$(uname -s)" in
  Linux) OS=linux ;;
  Darwin) OS=mac ;;
  MINGW*|MSYS*|CYGWIN*) OS=windows ;;
  FreeBSD) OS=freebsd ;;
  *)
    printf "  Unsupported system: %s\n" "$(uname -s)"
    exit 1
    ;;
esac

cd "$ROOT" || exit 1
