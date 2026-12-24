#!/bin/sh

# id: 2
# section: RUN
# desc: Run Couchy, restart on code changes

. "$(dirname "$0")/lib.sh"

if ! command -v cargo-watch >/dev/null 2>&1; then
  printf "  cargo-watch is missing, run task 21 first.\n"
  exit 1
fi

cargo watch -w src -w Cargo.toml -x run
