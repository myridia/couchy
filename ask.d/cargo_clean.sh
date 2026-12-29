#!/bin/sh

# id: 31
# section: CLEANUP
# desc: Remove build output (cargo clean)

. "$(dirname "$0")/lib.sh"

cargo clean
