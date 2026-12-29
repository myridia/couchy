#!/bin/sh

# id: 12
# section: BUILD
# desc: Build Debian package

. "$(dirname "$0")/lib.sh"

if [ "$OS" != linux ] || ! command -v dpkg-buildpackage >/dev/null 2>&1; then
  printf "  Needs Debian or Ubuntu with the packages of task 21.\n"
  exit 1
fi

cd make_deb/src && dpkg-buildpackage -us -uc -b && ls -l ../*.deb
