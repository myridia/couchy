#!/bin/sh

# id: 21
# section: SETUP
# desc: Install build requirements

. "$(dirname "$0")/lib.sh"

RUST_MIN=1.91
PACKAGES="build-essential debhelper dh-make fakeroot libclang-dev libgtk-3-dev pkg-config curl ca-certificates libssl-dev libwayland-dev libxkbcommon-dev libxkbcommon-x11-0 libx11-dev libx11-xcb1 libxcb1-dev libxcb-render0-dev libxcb-shape0-dev libxcb-xfixes0-dev libxcursor1 libxi6 libxrandr2 libgl1 libegl1"

case "$OS" in
  linux)
    if ! command -v apt-get >/dev/null 2>&1; then
      printf "  Only Debian and Ubuntu (apt) are supported. Needed there:\n  %s\n" "$PACKAGES"
      exit 1
    fi
    SUDO=""
    [ "$(id -u)" -eq 0 ] || SUDO="sudo"
    printf "  Installing system packages ...\n"
    $SUDO apt-get update || printf "  warn  apt-get update reported errors, continuing\n"
    $SUDO apt-get install -y $PACKAGES || exit 1
    ;;
  mac)
    if ! xcode-select -p >/dev/null 2>&1; then
      xcode-select --install
      printf "  Finish the Xcode command line tools setup, then run this task again.\n"
      exit 1
    fi
    ;;
  freebsd)
    printf "  Install Rust and a C compiler with pkg first if they are missing.\n"
    ;;
  windows)
    if ! command -v cargo >/dev/null 2>&1; then
      printf "  Install these two first, then open a new terminal and run this task again:\n"
      printf "    winget install Microsoft.VisualStudio.2022.BuildTools\n"
      printf "      (choose the workload: Desktop development with C++)\n"
      printf "    winget install Rustlang.Rustup\n"
      exit 1
    fi
    ;;
esac

if ! command -v cargo >/dev/null 2>&1; then
  printf "  Rust is missing. Install it with rustup from https://sh.rustup.rs? [y/N] "
  read a
  [ "$a" = "y" ] || { printf "  Rust not installed.\n"; exit 1; }
  installer=$(mktemp) || exit 1
  curl --proto '=https' --tlsv1.2 -sSfL https://sh.rustup.rs -o "$installer" && sh "$installer" -y --profile minimal
  rc=$?
  rm -f "$installer"
  [ "$rc" -eq 0 ] || exit "$rc"
fi

rust_version=$(rustc --version | cut -d' ' -f2)
oldest=$(printf '%s\n%s\n' "$RUST_MIN" "$rust_version" | sort -V | head -n 1)
if [ "$oldest" != "$RUST_MIN" ]; then
  printf "  Rust %s is too old, %s or newer is needed.\n" "$rust_version" "$RUST_MIN"
  if ! command -v rustup >/dev/null 2>&1; then
    printf "  It was not installed with rustup, update it the way it was installed.\n"
    exit 1
  fi
  rustup update stable && rustup default stable || exit 1
fi

if command -v cargo-watch >/dev/null 2>&1; then
  printf "  ok    cargo-watch\n"
else
  printf "  Installing cargo-watch (for task 2) ...\n"
  cargo install cargo-watch --locked || exit 1
fi

printf "  ok    %s\n" "$(rustc --version)"
printf "  Requirements installed. If cargo is not found, open a new terminal.\n"
