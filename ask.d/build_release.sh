#!/bin/sh

# id: 11
# section: BUILD
# desc: Build release (target/release/couchy)

. "$(dirname "$0")/lib.sh"

cargo build --release
