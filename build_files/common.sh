#!/bin/bash
set -euo pipefail

sed -i \
  -e 's/^NAME=.*/NAME="CeeMeOS"/' \
  -e 's/^PRETTY_NAME=.*/PRETTY_NAME="CeeMeOS"/' \
  -e 's/^ID=.*/ID=ceemeos/' \
  -e 's|^HOME_URL=.*|HOME_URL="https://github.com/YOUR-USERNAME/ceemeos"|' \
  /usr/lib/os-release

rpm-ostree install htop fastfetch
systemctl enable ceemeos-firstboot.service
dconf update
